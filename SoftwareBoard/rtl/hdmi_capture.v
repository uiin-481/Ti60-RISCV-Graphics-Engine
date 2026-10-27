`default_nettype none
// Demo: native 960x1080. Game: sample the 1920x1080 2x image to 960x540.
// 32 complete eight-beat bursts cross the clock
// boundary through dual-clock RAM. A surface is published only after its
// final AXI B response. A FIFO overrun or AXI error latches a visible fault.
module hdmi_capture #(
    parameter WIDTH=960,HEIGHT=1080,TOP=0
) (
    input wire pixel_clk,pixel_rst_n,core_clk,core_rst_n,
    input wire de,link_valid,link_mode,
    input wire [11:0] x,y,
    input wire [23:0] rgb,
    input wire back_available,
    input wire [31:0] back_base,
    output reg publish_valid,
    input wire publish_ready,
    output reg [31:0] publish_token,publish_frame_id,
    output wire [31:0] errors,
    output reg [31:0] skipped,
    // 诊断：{abandoned[15:0],12'b0,overflow,frame_valid,capturing,busy}（像素域寄存器，跨时钟只读）
    output wire [31:0] debug,
    output wire m_awvalid,input wire m_awready,
    output reg [27:0] m_awaddr,
    output wire [3:0] m_awid,
    output wire [7:0] m_awlen,
    output wire [2:0] m_awsize,
    output wire [1:0] m_awburst,
    output wire m_wvalid,input wire m_wready,
    output wire [127:0] m_wdata,
    output wire [15:0] m_wstrb,
    output wire m_wlast,
    input wire m_bvalid,output wire m_bready,
    input wire [3:0] m_bid,input wire [1:0] m_bresp
);
    reg [127:0] burst_ram[0:255];
    reg [28:0] descriptor_ram[0:31];
    reg [5:0] write_binary,write_gray,read_binary,read_gray;
    (* async_reg="true" *) reg [5:0] read_gray_meta,read_gray_sync,write_gray_meta,write_gray_sync;
    wire [5:0] write_next=write_binary+1'b1;
    wire [5:0] write_gray_next=(write_next>>1)^write_next;
    wire full=write_gray=={~read_gray_sync[5:4],read_gray_sync[3:0]};
    wire empty=read_gray==write_gray_sync;
    reg capturing,busy,overflow,frame_valid,capture_mode;
    reg [15:0] abandoned;
    reg [111:0] packed_pixels;
    reg [2:0] word_index;
    reg [27:0] write_address;
    reg [31:0] token_counter;
    reg completion_toggle,completion_seen,bus_error;
    (* async_reg="true" *) reg [1:0] completion_sync,error_sync;
    wire origin=de && x==0 && y==TOP;
    wire start=origin && link_valid && back_available && !busy && !publish_valid && errors==0;
    // The header arrives partway through line 0. Capture that line natively
    // while it is being checked. For a game, restart the DDR address on line 1
    // and replace it with samples from odd rows/even columns. FIFO order keeps
    // these writes ordered, without adding another line or frame buffer.
    wire body_start=de && x==0 && y==TOP+1;
    wire game_sample=y!=TOP && (body_start ? link_mode : capture_mode);
    wire [11:0] sample_x=game_sample ? x>>1 : x;
    wire in_image=de && sample_x<WIDTH && y>=TOP && y<TOP+HEIGHT &&
        (!game_sample || (!x[0] && y[0]!=TOP%2));
    wire taking=(capturing || start) && in_image && !overflow;
    wire final_pixel=x==(game_sample ? WIDTH*2-2 : WIDTH-1) && y==TOP+HEIGHT-1;
    wire [15:0] rgb565={rgb[23:19],rgb[15:10],rgb[7:3]};
    wire [127:0] packed_word={rgb565,packed_pixels};
    wire [27:0] burst_address=start ? back_base[27:0] : write_address;
    assign errors={30'b0,error_sync[1],overflow};
    always @(posedge pixel_clk) begin
        if(taking && sample_x[2:0]==7 && !full) begin
            burst_ram[{write_binary[4:0],word_index}]<=packed_word;
            if(word_index==7) descriptor_ram[write_binary[4:0]]<={final_pixel,burst_address};
        end
    end
    always @(posedge pixel_clk or negedge pixel_rst_n) begin
        if(!pixel_rst_n) begin
            write_binary<=0;write_gray<=0;read_gray_meta<=0;read_gray_sync<=0;
            capturing<=0;busy<=0;overflow<=0;frame_valid<=0;capture_mode<=0;packed_pixels<=0;word_index<=0;write_address<=0;
            token_counter<=0;publish_valid<=0;publish_token<=0;publish_frame_id<=0;
            completion_sync<=0;completion_seen<=0;error_sync<=0;skipped<=0;abandoned<=0;
        end else begin
            read_gray_meta<=read_gray;read_gray_sync<=read_gray_meta;
            completion_sync<={completion_sync[0],completion_toggle};error_sync<={error_sync[0],bus_error};
            if(origin && !start) skipped<=skipped+1'b1;
            // 新一帧起点仍在采集，说明上一帧中途失步、未到末像素：放弃该帧并释放 busy，
            // 否则 busy 永不清零，此后所有帧都被跳过。未发布的后台图不影响显示。
            if(origin && capturing && !start) begin
                capturing<=0;busy<=0;frame_valid<=0;abandoned<=abandoned+1'b1;
            end
            if(start) begin
                capturing<=1;busy<=1;frame_valid<=0;capture_mode<=0;write_address<=back_base[27:0];word_index<=0;
                token_counter<=token_counter==32'h7fffffff ? 32'd1 : token_counter+1'b1;
                publish_token<=token_counter==32'h7fffffff ? 32'd1 : token_counter+1'b1;
                publish_frame_id<={1'b0,(token_counter==32'h7fffffff ? 31'd1 : token_counter[30:0]+1'b1)};
            end
            if(capturing && body_start) begin
                capture_mode<=link_mode;
                if(link_mode) write_address<=write_address-WIDTH*2;
            end
            if(taking) begin
                packed_pixels<={rgb565,packed_pixels[111:16]};
                if(full) begin overflow<=1;capturing<=0;end
                else if(sample_x[2:0]==7) begin
                    word_index<=word_index+1'b1;
                    if(word_index==7) begin
                        write_binary<=write_next;write_gray<=write_gray_next;write_address<=write_address+128;
                    end
                    if(final_pixel) begin
                        capturing<=0;frame_valid<=link_valid && link_mode==capture_mode;publish_frame_id[31]<=capture_mode;
                    end
                end
            end
            if(completion_sync[1]!=completion_seen) begin
                completion_seen<=completion_sync[1];busy<=0;
                if(errors==0 && frame_valid) publish_valid<=1;
            end
            if(publish_valid && publish_ready) publish_valid<=0;
        end
    end
    localparam IDLE=0,LOAD=1,ADDRESS=2,DATA=3,RESPONSE=4;
    reg [2:0] state,read_word_index;
    assign debug={abandoned,12'b0,overflow,frame_valid,capturing,busy};
    reg [127:0] read_word;
    reg [28:0] descriptor;
    reg final_burst;
    wire [5:0] read_next=read_binary+1'b1;
    wire [2:0] ram_index=state==IDLE ? 3'd0 : read_word_index+1'b1;
    always @(posedge core_clk) begin
        if((state==IDLE && !empty) || (state==DATA && m_wready && !m_wlast))
            read_word<=burst_ram[{read_binary[4:0],ram_index}];
        if(state==IDLE && !empty) descriptor<=descriptor_ram[read_binary[4:0]];
    end
    assign m_awvalid=core_rst_n && state==ADDRESS;
    assign m_awid=0;assign m_awlen=7;assign m_awsize=4;assign m_awburst=1;
    assign m_wvalid=core_rst_n && state==DATA;assign m_wdata=read_word;
    assign m_wstrb=16'hffff;assign m_wlast=read_word_index==7;
    assign m_bready=core_rst_n && state==RESPONSE;
    always @(posedge core_clk or negedge core_rst_n) begin
        if(!core_rst_n) begin
            read_binary<=0;read_gray<=0;write_gray_meta<=0;write_gray_sync<=0;
            state<=IDLE;read_word_index<=0;m_awaddr<=0;final_burst<=0;completion_toggle<=0;bus_error<=0;
        end else begin
            write_gray_meta<=write_gray;write_gray_sync<=write_gray_meta;
            case(state)
                IDLE: if(!empty) begin state<=LOAD;read_word_index<=0;end
                LOAD: begin m_awaddr<=descriptor[27:0];final_burst<=descriptor[28];state<=ADDRESS;end
                ADDRESS: if(m_awready) state<=DATA;
                DATA: if(m_wready) begin
                    read_word_index<=read_word_index+1'b1;
                    if(m_wlast) state<=RESPONSE;
                end
                RESPONSE: if(m_bvalid) begin
                    if(m_bresp!=0 || m_bid!=0) bus_error<=1;
                    read_binary<=read_next;read_gray<=(read_next>>1)^read_next;state<=IDLE;
                    if(final_burst) completion_toggle<=!completion_toggle;
                end
            endcase
        end
    end
endmodule
`default_nettype wire
