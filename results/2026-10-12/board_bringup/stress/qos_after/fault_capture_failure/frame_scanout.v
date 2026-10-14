`default_nettype none
// 两个固定RGB565图面，双行缓冲。所有端口均属于clk域，pixel_ce为同步使能。
module frame_scanout #(
    parameter H_ACTIVE=1280, H_FRONT=110, H_SYNC=40, H_BACK=220,
    parameter V_ACTIVE=720, V_FRONT=5, V_SYNC=5, V_BACK=20,
    parameter H_POLARITY=1, V_POLARITY=1
) (
    input wire clk, rst_n, pixel_ce,
    input wire configure,
    input wire [31:0] buffer0, buffer1, stride, initial_frame_id,
    output reg enabled, config_error,
    input wire publish_valid,
    input wire [31:0] publish_token, publish_frame_id,
    input wire render_busy,
    input wire [31:0] render_completed, render_result,
    output wire publish_ready, back_available,
    output wire [31:0] back_base,
    output reg front_buffer, release_event,
    output reg [31:0] front_frame_id, presented_frame_id,
    output reg presented_event,
    output reg [63:0] accepted_time, presented_time,
    output reg [31:0] repeat_frames, underflow_frames, read_errors,
    output reg [31:0] fault_scan, fault_fetch, fault_dma, fault_frame_id,
    output reg de, hsync, vsync,
    output wire [23:0] rgb,
    output wire urgent,
    output reg [11:0] pixel_x, pixel_y,
    output wire m_arvalid, input wire m_arready,
    output reg [27:0] m_araddr, output wire [3:0] m_arid,
    output wire [7:0] m_arlen, output wire [2:0] m_arsize,
    output wire [1:0] m_arburst,
    input wire m_rvalid, m_rlast, output wire m_rready,
    input wire [127:0] m_rdata, input wire [3:0] m_rid,
    input wire [1:0] m_rresp
);
    localparam LINE_WORDS=H_ACTIVE/8, RAM_BITS=$clog2(2*LINE_WORDS);
    localparam IDLE=0, ADDRESS=1, DATA=2;
    reg [1:0] dma_state;
    reg [31:0] bases [0:1];
    reg [31:0] row_stride, row_address;
    reg [11:0] fetch_row, word_offset;
    reg [4:0] burst_beats, received;
    reg burst_failed, frame_fault;
    reg [127:0] line_ram [0:2*LINE_WORDS-1];
    reg [1:0] line_valid;
    reg [11:0] line_tag [0:1];
    reg [127:0] video_word;
    reg [2:0] video_lane;
    reg video_good;
    reg pending, flushing, swap_requested, front_is_new;
    reg [31:0] pending_id, boundary_id, last_publish_token;
    reg [63:0] cycles;
    reg [15:0] dma_age;
    wire [11:0] x,y;
    wire active, hs, vs, vblank, blank_start, frame_start;
    video_timing #(
        .H_ACTIVE(H_ACTIVE),.H_FRONT(H_FRONT),.H_SYNC(H_SYNC),.H_BACK(H_BACK),
        .V_ACTIVE(V_ACTIVE),.V_FRONT(V_FRONT),.V_SYNC(V_SYNC),.V_BACK(V_BACK),
        .H_POLARITY(H_POLARITY),.V_POLARITY(V_POLARITY)
    ) timing (.clk(clk),.rst_n(rst_n),.enable(enabled),.pixel_ce(pixel_ce),
        .x(x),.y(y),.active(active),.hsync(hs),.vsync(vs),.vblank(vblank),
        .blank_start(blank_start),.frame_start(frame_start));

    wire [63:0] end0={32'b0,buffer0}+(V_ACTIVE-1)*{32'b0,stride}+H_ACTIVE*2;
    wire [63:0] end1={32'b0,buffer1}+(V_ACTIVE-1)*{32'b0,stride}+H_ACTIVE*2;
    wire config_valid=H_ACTIVE>0 && H_ACTIVE%8==0 && H_ACTIVE<=2048 && V_ACTIVE>0 &&
        buffer0[3:0]==0 && buffer1[3:0]==0 && stride[3:0]==0 && stride>=H_ACTIVE*2 &&
        end0<=64'h10000000 && end1<=64'h10000000 &&
        (end0<={32'b0,buffer1} || end1<={32'b0,buffer0});
    assign back_base=bases[!front_buffer];
    assign back_available=enabled && !pending && !flushing && !blank_start;
    // 一个令牌只发布一次。调用方仍须把Engine的写窗口设到当前后台。
    assign publish_ready=back_available && !render_busy && render_result==0 &&
        publish_token==render_completed && publish_token!=last_publish_token;
    wire current_line_ready=line_valid[y[0]] && line_tag[y[0]]==y && !frame_fault && !flushing;
    wire next_line_ready=line_valid[!y[0]] && line_tag[!y[0]]==y+12'd1;
    // Request deadline service as soon as the next scan line needs filling.
    // Waiting until half of the current line is gone discards prefetch time.
    assign urgent=enabled && !flushing && !frame_fault &&
        (fetch_row<2 || (active &&
        (!current_line_ready || (y<V_ACTIVE-1 && !next_line_ready))));
    // 只有有效像素/合法响应才访问RAM；显式截取已限定范围的索引。
    wire [31:0] video_index=(y[0] ? LINE_WORDS : 0)+({20'b0,x}>>3);
    wire [31:0] write_index=(fetch_row[0] ? LINE_WORDS : 0)+{20'b0,word_offset}+{27'b0,received};
    wire [RAM_BITS-1:0] video_address=video_index[RAM_BITS-1:0];
    wire [RAM_BITS-1:0] write_address=write_index[RAM_BITS-1:0];
    wire [15:0] pixel565=video_word[video_lane*16 +: 16];
    assign rgb=de && video_good ? {pixel565[15:11],pixel565[15:13],
        pixel565[10:5],pixel565[10:9],pixel565[4:0],pixel565[4:2]} : 24'b0;
    wire [31:0] next_address=row_address+({20'b0,word_offset}<<4);
    wire [31:0] line_left=LINE_WORDS-{20'b0,word_offset};
    wire [31:0] page_left=32'd256-{24'b0,next_address[11:4]};
    wire [31:0] part=line_left<16 ? line_left : 32'd16;
    wire [31:0] planned=part<page_left ? part : page_left;
    wire bad_beat=m_rresp!=0 || m_rid!=0 || m_rlast!=(received==burst_beats-1);
    assign m_arvalid=rst_n && dma_state==ADDRESS;
    assign m_arid=0;
    assign m_arlen={3'b0,burst_beats}-8'd1;
    assign m_arsize=4;
    assign m_arburst=1;
    assign m_rready=rst_n && dma_state==DATA;

    // 同步读RAM，像素坐标/同步信号延迟同一拍；使能之间保持输出。
    always @(posedge clk) begin
        if (pixel_ce && active) video_word<=line_ram[video_address];
        if (m_rvalid && m_rready && received<burst_beats && !flushing && !frame_fault && !bad_beat)
            line_ram[write_address]<=m_rdata;
    end
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            enabled<=0; config_error<=0; bases[0]<=0; bases[1]<=0; row_stride<=0;
            front_buffer<=0; front_frame_id<=0; presented_frame_id<=0;
            pending<=0; pending_id<=0; boundary_id<=0; last_publish_token<=0;
            flushing<=0; swap_requested<=0; release_event<=0; front_is_new<=1;
            presented_event<=0; accepted_time<=0; presented_time<=0; cycles<=0;
            repeat_frames<=0; underflow_frames<=0; read_errors<=0;
            fault_scan<=0; fault_fetch<=0; fault_dma<=0; fault_frame_id<=0; dma_age<=0;
            de<=0; hsync<=!H_POLARITY; vsync<=!V_POLARITY;
            pixel_x<=0; pixel_y<=0; video_lane<=0; video_good<=0;
            dma_state<=IDLE; row_address<=0; fetch_row<=0; word_offset<=0;
            burst_beats<=0; received<=0; burst_failed<=0; frame_fault<=0;
            m_araddr<=0; line_valid<=0; line_tag[0]<=0; line_tag[1]<=0;
        end else begin
            cycles<=cycles+1'b1;
            if(dma_state==IDLE) dma_age<=0;
            else if(dma_age!=16'hffff) dma_age<=dma_age+1'b1;
            config_error<=0; release_event<=0; presented_event<=0;
            if (configure) begin
                if (enabled || !config_valid) config_error<=1;
                else begin
                    bases[0]<=buffer0; bases[1]<=buffer1; row_stride<=stride;
                    row_address<=buffer0; front_frame_id<=initial_frame_id; enabled<=1;
                end
            end
            if (publish_valid && publish_ready) begin
                pending<=1; pending_id<=publish_frame_id; last_publish_token<=publish_token;
            end
            if (pixel_ce) begin
                de<=active; hsync<=hs; vsync<=vs; pixel_x<=x; pixel_y<=y;
                video_lane<=x[2:0]; video_good<=current_line_ready;
                if (active && !current_line_ready && !frame_fault) begin
                    underflow_frames<=underflow_frames+1'b1; frame_fault<=1;
                    if(underflow_frames==0) begin
                        fault_scan<={dma_state,flushing,current_line_ready,next_line_ready,line_valid,urgent,y,x};
                        fault_fetch<={8'b0,fetch_row,word_offset};
                        fault_dma<={6'b0,burst_beats,received,dma_age};
                        fault_frame_id<=front_frame_id;
                    end
                end
                if (active && x==H_ACTIVE-1) line_valid[y[0]]<=0;
                if (frame_start && current_line_ready) begin
                    presented_event<=1; presented_frame_id<=front_frame_id; presented_time<=cycles;
                    if (!front_is_new) repeat_frames<=repeat_frames+1'b1;
                    front_is_new<=0;
                end
            end
            // 消隐边界只锁定当时已发布的帧。迟到发布留到下次边界。
            if (blank_start && !flushing) begin
                flushing<=1; swap_requested<=pending; boundary_id<=pending_id;
            end
            // 在途AR/R必须完成；清空行有效标记后，旧前台才可交给写端。
            if (flushing && dma_state==IDLE && vblank) begin
                line_valid<=0; fetch_row<=0; word_offset<=0; frame_fault<=0; flushing<=0;
                row_address<=bases[swap_requested ? !front_buffer : front_buffer];
                if (swap_requested) begin
                    front_buffer<=!front_buffer; front_frame_id<=boundary_id;
                    pending<=0; release_event<=1; accepted_time<=cycles; front_is_new<=1;
                end
            end
            case (dma_state)
                IDLE: if (enabled && !flushing && !blank_start && !frame_fault &&
                          fetch_row<V_ACTIVE && !line_valid[fetch_row[0]]) begin
                    m_araddr<=next_address[27:0]; burst_beats<=planned[4:0];
                    received<=0; burst_failed<=0; dma_state<=ADDRESS;
                end
                ADDRESS: if (m_arready) dma_state<=DATA;
                DATA: if (m_rvalid) begin
                    if (bad_beat) burst_failed<=1;
                    if (m_rlast) begin
                        dma_state<=IDLE;
                        if (burst_failed || bad_beat) begin
                            read_errors<=read_errors+1'b1; frame_fault<=1;
                        end else if (!flushing && !blank_start && !frame_fault) begin
                            if ({20'b0,word_offset}+{27'b0,burst_beats}==LINE_WORDS) begin
                                line_valid[fetch_row[0]]<=1; line_tag[fetch_row[0]]<=fetch_row;
                                fetch_row<=fetch_row+1'b1; word_offset<=0; row_address<=row_address+row_stride;
                            end else word_offset<=word_offset+burst_beats;
                        end
                    end else if (received<burst_beats) received<=received+1'b1;
                end
                default: dma_state<=IDLE;
            endcase
        end
    end
endmodule
`default_nettype wire
