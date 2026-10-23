`default_nettype none
// 三个固定RGB565图面，完成图面按FIFO显示，双行缓冲。所有端口均属于clk域，pixel_ce为同步使能。
module frame_scanout #(
    parameter H_ACTIVE=1280, H_FRONT=110, H_SYNC=40, H_BACK=220,
    parameter V_ACTIVE=720, V_FRONT=5, V_SYNC=5, V_BACK=20,
    parameter H_POLARITY=1, V_POLARITY=1,
    parameter FRAME_WIDTH=H_ACTIVE, FRAME_HEIGHT=V_ACTIVE, VIEW_X=0, VIEW_Y=0,
    parameter EXTERNAL_TIMING=0, ALLOW_ZOOM=0, ALLOW_HALF_HEIGHT=0
) (
    input wire clk, rst_n, pixel_ce,
    input wire zoom2x, half_height, ext_de, ext_hsync, ext_vsync,
    input wire [11:0] ext_x, ext_y,
    input wire configure,
    input wire [31:0] buffer0, buffer1, buffer2, stride, initial_frame_id,
    output reg enabled, config_error,
    input wire publish_valid,
    input wire [31:0] publish_token, publish_frame_id,
    input wire render_busy,
    input wire [31:0] render_completed, render_result,
    output wire publish_ready, back_available,
    output wire [31:0] back_base,
    output reg [1:0] front_buffer,
    output reg release_event,
    output reg [31:0] front_frame_id, presented_frame_id, presented_token,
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
    localparam LINE_WORDS=FRAME_WIDTH/8, RAM_BITS=$clog2(2*LINE_WORDS);
    localparam IDLE=0, ADDRESS=1, DATA=2;
    reg [1:0] dma_state;
    reg [31:0] bases [0:2];
    reg [1:0] back_buffer, ready_count;
    reg back_free;
    reg [1:0] ready_buffer0, ready_buffer1;
    reg [31:0] ready_id0, ready_id1, ready_token0, ready_token1, front_token;
    reg [31:0] row_stride, row_address;
    reg [11:0] fetch_row, word_offset;
    reg [8:0] burst_beats, received;
    reg burst_failed, frame_fault;
    reg [127:0] line_ram [0:2*LINE_WORDS-1];
    reg [1:0] line_valid;
    reg [11:0] line_tag [0:1];
    reg [127:0] video_word;
    reg [2:0] video_lane;
    reg video_good;
    reg flushing, swap_requested, front_is_new;
    reg [31:0] last_publish_token;
    reg [63:0] cycles;
    reg [15:0] dma_age;
    wire [11:0] x,y;
    wire active, hs, vs, vblank, blank_start, frame_start;
    generate if (!EXTERNAL_TIMING) begin : internal_raster
    video_timing #(
        .H_ACTIVE(H_ACTIVE),.H_FRONT(H_FRONT),.H_SYNC(H_SYNC),.H_BACK(H_BACK),
        .V_ACTIVE(V_ACTIVE),.V_FRONT(V_FRONT),.V_SYNC(V_SYNC),.V_BACK(V_BACK),
        .H_POLARITY(H_POLARITY),.V_POLARITY(V_POLARITY)
    ) timing (.clk(clk),.rst_n(rst_n),.enable(enabled),.pixel_ce(pixel_ce),
        .x(x),.y(y),.active(active),.hsync(hs),.vsync(vs),.vblank(vblank),
        .blank_start(blank_start),.frame_start(frame_start));
    end else begin : external_raster
        assign x=ext_x; assign y=ext_y; assign active=ext_de && enabled;
        assign hs=ext_hsync; assign vs=ext_vsync;
        assign vblank=y>=V_ACTIVE;
        assign blank_start=enabled && pixel_ce && x==0 && y==V_ACTIVE;
        assign frame_start=enabled && pixel_ce && x==0 && y==0;
    end endgenerate
    // The transport raster and DDR surface have independent dimensions.
    wire zoom=ALLOW_ZOOM && zoom2x;
    wire [11:0] surface_width=FRAME_WIDTH;
    wire [11:0] surface_height=(ALLOW_HALF_HEIGHT && half_height) ? FRAME_HEIGHT/2 : FRAME_HEIGHT;
    wire [11:0] line_words=LINE_WORDS;
    wire [11:0] origin_x=VIEW_X;
    wire [11:0] origin_y=zoom ? 12'd0 : VIEW_Y;
    wire [11:0] local_x=x-origin_x, local_y=y-origin_y;
    wire [11:0] sx=zoom ? local_x>>1 : local_x;
    wire [11:0] sy=zoom ? local_y>>1 : local_y;
    wire image_active=active && x>=origin_x && y>=origin_y && sx<surface_width && sy<surface_height;
    wire image_first=image_active && local_x==0 && local_y==0;
    wire image_last_x={1'b0,local_x}==((zoom ? {surface_width,1'b0} : {1'b0,surface_width})-13'd1);
    wire release_line=image_active && image_last_x && (!zoom || local_y[0]);

    // Buffers must hold the full surface, including when booting in half-height
    // mode. Capture CONFIGURE as one transaction, calculate its extent, then
    // validate it. No input settling time after reset or CONFIGURE is required.
    // The registered extent keeps multiplication off the overlap-check path.
    reg [63:0] span;
    reg [1:0] config_state;
    wire [63:0] end0={32'b0,bases[0]}+span;
    wire [63:0] end1={32'b0,bases[1]}+span;
    wire [63:0] end2={32'b0,bases[2]}+span;
    wire config_valid=FRAME_WIDTH>0 && FRAME_WIDTH%8==0 && FRAME_WIDTH<=2048 && FRAME_HEIGHT>0 &&
        bases[0][3:0]==0 && bases[1][3:0]==0 && bases[2][3:0]==0 &&
        row_stride[3:0]==0 && row_stride>=surface_width*2 &&
        end0<=64'h10000000 && end1<=64'h10000000 && end2<=64'h10000000 &&
        (end0<={32'b0,bases[1]} || end1<={32'b0,bases[0]}) &&
        (end0<={32'b0,bases[2]} || end2<={32'b0,bases[0]}) &&
        (end1<={32'b0,bases[2]} || end2<={32'b0,bases[1]});
    assign back_base=bases[back_buffer];
    // Draining reads of the front surface never revokes a producer's free
    // back surface. Only the publication handshake waits for that drain.
    assign back_available=enabled && back_free;
    // 一个令牌只发布一次。调用方仍须把Engine的写窗口设到当前后台。
    assign publish_ready=back_available && !flushing && !blank_start && !render_busy && render_result==0 &&
        publish_token==render_completed && publish_token!=last_publish_token;
    wire current_line_ready=line_valid[sy[0]] && line_tag[sy[0]]==sy && !frame_fault && !flushing;
    wire next_line_ready=line_valid[!sy[0]] && line_tag[!sy[0]]==sy+12'd1;
    // A free line slot starts prefetch immediately, including horizontal blank.
    // Keep deadline service until that complete line is buffered, across CDC gaps.
    assign urgent=enabled && !flushing && !frame_fault &&
        fetch_row<surface_height && !line_valid[fetch_row[0]];
    // 只有有效像素/合法响应才访问RAM；显式截取已限定范围的索引。
    wire [31:0] video_index=(sy[0] ? LINE_WORDS : 0)+({20'b0,sx}>>3);
    wire [31:0] write_index=(fetch_row[0] ? LINE_WORDS : 0)+{20'b0,word_offset}+{23'b0,received};
    wire [RAM_BITS-1:0] video_address=video_index[RAM_BITS-1:0];
    wire [RAM_BITS-1:0] write_address=write_index[RAM_BITS-1:0];
    wire [15:0] pixel565=video_word[video_lane*16 +: 16];
    assign rgb=de && video_good ? {pixel565[15:11],pixel565[15:13],
        pixel565[10:5],pixel565[10:9],pixel565[4:0],pixel565[4:2]} : 24'b0;
    wire [31:0] next_address=row_address+({20'b0,word_offset}<<4);
    wire [31:0] line_left={20'b0,line_words}-{20'b0,word_offset};
    wire [31:0] page_left=32'd256-{24'b0,next_address[11:4]};
    // One line per AXI transaction, split only at the required 4 KiB boundary.
    // Repeating a CDC round trip every 16 beats consumes the scanline deadline.
    wire [31:0] planned=line_left<page_left ? line_left : page_left;
    wire bad_beat=m_rresp!=0 || m_rid!=0 || m_rlast!=(received==burst_beats-1);
    assign m_arvalid=rst_n && dma_state==ADDRESS;
    assign m_arid=0;
    assign m_arlen=burst_beats[7:0]-8'd1;
    assign m_arsize=4;
    assign m_arburst=1;
    assign m_rready=rst_n && dma_state==DATA;

    // 同步读RAM，像素坐标/同步信号延迟同一拍；使能之间保持输出。
    always @(posedge clk) begin
        if (pixel_ce && image_active) video_word<=line_ram[video_address];
        if (m_rvalid && m_rready && received<burst_beats && !flushing && !frame_fault && !bad_beat)
            line_ram[write_address]<=m_rdata;
    end
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            enabled<=0; config_error<=0; config_state<=0;
            bases[0]<=0; bases[1]<=0; bases[2]<=0; row_stride<=0;span<=0;
            front_buffer<=0; front_frame_id<=0; presented_frame_id<=0;
            back_buffer<=1; back_free<=1; ready_count<=0; ready_buffer0<=0; ready_buffer1<=0;
            ready_id0<=0; ready_id1<=0; ready_token0<=0; ready_token1<=0; front_token<=0;
            presented_token<=0; last_publish_token<=0;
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
            if (configure && enabled) config_error<=1;
            case(config_state)
                0: if(configure && !enabled) begin
                    bases[0]<=buffer0; bases[1]<=buffer1; bases[2]<=buffer2; row_stride<=stride;
                    front_frame_id<=initial_frame_id; config_state<=1;
                end
                1: begin
                    span<=(FRAME_HEIGHT-1)*{32'b0,row_stride}+FRAME_WIDTH*2;
                    config_state<=2;
                end
                2: begin
                    if(!config_valid) config_error<=1;
                    else begin row_address<=bases[0]; enabled<=1; end
                    config_state<=0;
                end
                default: config_state<=0;
            endcase
            if (publish_valid && publish_ready) begin
                last_publish_token<=publish_token; ready_count<=ready_count+1'b1;
                if(ready_count==0) begin
                    ready_buffer0<=back_buffer; ready_id0<=publish_frame_id; ready_token0<=publish_token;
                    // With no queued image, exactly one of the three surfaces is free.
                    back_buffer<=2'd3-front_buffer-back_buffer;
                end else begin
                    ready_buffer1<=back_buffer; ready_id1<=publish_frame_id; ready_token1<=publish_token;
                    back_free<=0;
                end
            end
            if (pixel_ce) begin
                de<=active; hsync<=hs; vsync<=vs; pixel_x<=x; pixel_y<=y;
                video_lane<=sx[2:0]; video_good<=image_active && current_line_ready;
                if (image_active && !current_line_ready && !frame_fault) begin
                    underflow_frames<=underflow_frames+1'b1; frame_fault<=1;
                    if(underflow_frames==0) begin
                        fault_scan<={dma_state,flushing,current_line_ready,next_line_ready,line_valid,urgent,y,x};
                        fault_fetch<={8'b0,fetch_row,word_offset};
                        fault_dma<={burst_beats[7:0],received[7:0],dma_age};
                        fault_frame_id<=front_frame_id;
                    end
                end
                if (release_line) line_valid[sy[0]]<=0;
                if (image_first && current_line_ready) begin
                    presented_event<=1; presented_frame_id<=front_frame_id;
                    presented_token<=front_token; presented_time<=cycles;
                    if (!front_is_new) repeat_frames<=repeat_frames+1'b1;
                    front_is_new<=0;
                end
            end
            // 消隐边界只锁定当时已发布的帧。迟到发布留到下次边界。
            if (blank_start && !flushing) begin
                // Do not skip an accepted image whose first pixel has not yet
                // been produced. Otherwise an underflow could lose its token
                // forever while a later queued image advances past it.
                flushing<=1; swap_requested<=ready_count!=0 && !front_is_new;
            end
            // 在途AR/R必须完成；清空行有效标记后，旧前台才可交给写端。
            if (flushing && dma_state==IDLE && vblank) begin
                line_valid<=0; fetch_row<=0; word_offset<=0; frame_fault<=0; flushing<=0;
                row_address<=bases[swap_requested ? ready_buffer0 : front_buffer];
                if (swap_requested) begin
                    front_buffer<=ready_buffer0; front_frame_id<=ready_id0; front_token<=ready_token0;
                    ready_buffer0<=ready_buffer1; ready_id0<=ready_id1; ready_token0<=ready_token1;
                    ready_count<=ready_count-1'b1;
                    if(!back_free) begin back_buffer<=front_buffer; back_free<=1; end
                    release_event<=1; accepted_time<=cycles; front_is_new<=1;
                end
            end
            case (dma_state)
                IDLE: if (enabled && !flushing && !blank_start && !frame_fault &&
                          fetch_row<surface_height && !line_valid[fetch_row[0]]) begin
                    m_araddr<=next_address[27:0]; burst_beats<=planned[8:0];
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
                            if ({20'b0,word_offset}+{23'b0,burst_beats}=={20'b0,line_words}) begin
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
