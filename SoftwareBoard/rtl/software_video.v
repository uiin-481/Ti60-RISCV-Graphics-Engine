`default_nettype none
// Software-board-only receive/capture/scanout and compositor. The CPU raster
// is the master output timing. The remote scanout delays that timing one cycle.
module software_video (
    input wire pixel_clk,pixel_rst_n,core_clk,core_rst_n,local_enabled,
    input wire rx_de,rx_vsync,input wire [23:0] rx_rgb,
    input wire local_de,local_hsync,local_vsync,
    input wire [11:0] local_x,local_y,input wire [23:0] local_rgb,
    output wire de,hsync,vsync,output wire [11:0] x,y,output wire [23:0] rgb,
    input wire [15:0] paddr,input wire psel,penable,pwrite,
    output reg [31:0] prdata,output wire pready,pslverr,
    output wire urgent,
    output wire m_awvalid,input wire m_awready,output wire [27:0] m_awaddr,
    output wire [3:0] m_awid,output wire [7:0] m_awlen,output wire [2:0] m_awsize,output wire [1:0] m_awburst,
    output wire m_wvalid,input wire m_wready,output wire [127:0] m_wdata,
    output wire [15:0] m_wstrb,output wire m_wlast,
    input wire m_bvalid,output wire m_bready,input wire [3:0] m_bid,input wire [1:0] m_bresp,
    output wire m_arvalid,input wire m_arready,output wire [27:0] m_araddr,
    output wire [3:0] m_arid,output wire [7:0] m_arlen,output wire [2:0] m_arsize,output wire [1:0] m_arburst,
    input wire m_rvalid,m_rlast,output wire m_rready,input wire [127:0] m_rdata,
    input wire [3:0] m_rid,input wire [1:0] m_rresp
);
    wire [11:0] rx_x,rx_y;
    wire link_valid,link_mode;
    wire [22:0] link_config;
    wire [23:0] link_epoch,link_sequence;
    wire [23:0] link_details,link_style;
    wire [6:0] link_phase;
    wire [239:0] raw_packet;wire [11:0] first_line_length;
    wire [31:0] packet_errors,capture_errors,skipped,underflows,read_errors;
    video_link_rx receiver (.clk(pixel_clk),.rst_n(pixel_rst_n),.de(rx_de),.vsync(rx_vsync),.rgb(rx_rgb),
        .x(rx_x),.y(rx_y),.valid(link_valid),.mode(link_mode),.config_word(link_config),
        .details(link_details),.style(link_style),
        .epoch(link_epoch),.frame_sequence(link_sequence),.phase(link_phase),.errors(packet_errors),
        .raw_packet(raw_packet),.first_line_length(first_line_length));
    assign pready=1;
    assign pslverr=psel && penable && (pwrite || paddr[1:0]!=0 || paddr<16'h0100 || paddr>16'h0174);
    always @* begin
        prdata=0;
        case(paddr)
            16'h0100: prdata=32'h53425705;
            16'h0104: prdata={31'b0,link_mode};
            16'h0108: prdata={9'b0,link_config};
            16'h010c: prdata={8'b0,link_epoch};
            16'h0110: prdata={25'b0,link_phase};
            16'h0114: prdata={8'b0,link_sequence};
            16'h0118: prdata=capture_errors;
            16'h011c: prdata={31'b0,link_valid};
            16'h0120: prdata=packet_errors;
            16'h0124: prdata=skipped;
            16'h0128: prdata=underflows;
            16'h012c: prdata=read_errors;
            16'h0130: prdata={8'b0,link_details};
            16'h0134: prdata={8'b0,link_style};
            // 诊断：0x140..0x15c 原始状态区，0x160 首行 DE 长度
            16'h0140: prdata=raw_packet[31:0];
            16'h0144: prdata=raw_packet[63:32];
            16'h0148: prdata=raw_packet[95:64];
            16'h014c: prdata=raw_packet[127:96];
            16'h0150: prdata=raw_packet[159:128];
            16'h0154: prdata=raw_packet[191:160];
            16'h0158: prdata=raw_packet[223:192];
            16'h015c: prdata={16'b0,raw_packet[239:224]};
            16'h0160: prdata={20'b0,first_line_length};
            // 诊断：采集/发布握手状态（跨时钟只读）
            16'h0164: prdata={27'b0,local_enabled,enabled,back_available,publish_valid,publish_ready};
            16'h0168: prdata=capture_debug;
            16'h016c: prdata=front_id;
            16'h0170: prdata=publish_count;
            16'h0174: prdata=presented_id;
        endcase
    end
    wire enabled,back_available,publish_valid,publish_ready;
    wire [31:0] capture_debug,presented_id;
    // 诊断：像素域发布握手计数（跨时钟只读）
    reg [31:0] publish_count;
    always @(posedge pixel_clk or negedge pixel_rst_n)
        if(!pixel_rst_n) publish_count<=0;
        else if(publish_valid && publish_ready) publish_count<=publish_count+1'b1;
    wire [31:0] back_base,publish_token,publish_id,front_id;
    wire [23:0] remote_rgb;
    hdmi_capture capture (
        .pixel_clk(pixel_clk),.pixel_rst_n(pixel_rst_n),.core_clk(core_clk),.core_rst_n(core_rst_n),
        .de(rx_de),.x(rx_x),.y(rx_y),.rgb(rx_rgb),.link_valid(link_valid),.link_mode(link_mode),
        .back_available(back_available),.back_base(back_base),.publish_valid(publish_valid),
        .publish_ready(publish_ready),.publish_token(publish_token),.publish_frame_id(publish_id),
        .errors(capture_errors),.skipped(skipped),.debug(capture_debug),
        .m_awvalid(m_awvalid),.m_awready(m_awready),.m_awaddr(m_awaddr),.m_awid(m_awid),
        .m_awlen(m_awlen),.m_awsize(m_awsize),.m_awburst(m_awburst),
        .m_wvalid(m_wvalid),.m_wready(m_wready),.m_wdata(m_wdata),.m_wstrb(m_wstrb),.m_wlast(m_wlast),
        .m_bvalid(m_bvalid),.m_bready(m_bready),.m_bid(m_bid),.m_bresp(m_bresp));
    wire parvalid,parready,prvalid,prlast,prready;
    wire [27:0] paraddr;wire [3:0] parid,prid;wire [7:0] parlen;wire [2:0] parsize;
    wire [1:0] parburst,prresp;wire [127:0] prdata128;
    frame_scanout #(.H_ACTIVE(1920),.H_FRONT(88),.H_SYNC(44),.H_BACK(148),
        .V_ACTIVE(1080),.V_FRONT(4),.V_SYNC(5),.V_BACK(36),
        .FRAME_WIDTH(960),.FRAME_HEIGHT(1080),.VIEW_X(0),.VIEW_Y(0),.EXTERNAL_TIMING(1),.ALLOW_ZOOM(1),.ALLOW_HALF_HEIGHT(1)) remote (
        .clk(pixel_clk),.rst_n(pixel_rst_n),.pixel_ce(1'b1),.zoom2x(front_id[31]),.half_height(front_id[31]),
        .ext_de(local_de),.ext_hsync(local_hsync),.ext_vsync(local_vsync),.ext_x(local_x),.ext_y(local_y),
        .configure(local_enabled && !enabled),.buffer0(32'h04000000),.buffer1(32'h04200000),.buffer2(32'h04400000),
        .stride(32'd1920),.initial_frame_id(32'b0),.enabled(enabled),.config_error(),
        .publish_valid(publish_valid),.publish_token(publish_token),.publish_frame_id(publish_id),
        .render_busy(1'b0),.render_completed(publish_token),.render_result(32'b0),.publish_ready(publish_ready),
        .back_available(back_available),.back_base(back_base),.front_buffer(),.release_event(),
        .front_frame_id(front_id),.presented_frame_id(presented_id),.presented_token(),.presented_event(),.accepted_time(),.presented_time(),
        .repeat_frames(),.underflow_frames(underflows),.read_errors(read_errors),
        .fault_scan(),.fault_fetch(),.fault_dma(),.fault_frame_id(),
        .de(de),.hsync(hsync),.vsync(vsync),.rgb(remote_rgb),.urgent(urgent),.pixel_x(x),.pixel_y(y),
        .m_arvalid(parvalid),.m_arready(parready),.m_araddr(paraddr),.m_arid(parid),
        .m_arlen(parlen),.m_arsize(parsize),.m_arburst(parburst),
        .m_rvalid(prvalid),.m_rlast(prlast),.m_rready(prready),.m_rdata(prdata128),.m_rid(prid),.m_rresp(prresp));
    display_read_cdc remote_memory (
        .pixel_clk(pixel_clk),.pixel_rst_n(pixel_rst_n),.core_clk(core_clk),.core_rst_n(core_rst_n),
        .s_arvalid(parvalid),.s_arready(parready),.s_araddr(paraddr),.s_arid(parid),.s_arlen(parlen),.s_arsize(parsize),.s_arburst(parburst),
        .s_rvalid(prvalid),.s_rlast(prlast),.s_rready(prready),.s_rdata(prdata128),.s_rid(prid),.s_rresp(prresp),
        .m_arvalid(m_arvalid),.m_arready(m_arready),.m_araddr(m_araddr),.m_arid(m_arid),
        .m_arlen(m_arlen),.m_arsize(m_arsize),.m_arburst(m_arburst),
        .m_rvalid(m_rvalid),.m_rlast(m_rlast),.m_rready(m_rready),.m_rdata(m_rdata),.m_rid(m_rid),.m_rresp(m_rresp));
    reg [23:0] cpu_rgb;
    always @(posedge pixel_clk) cpu_rgb<=local_rgb;
    wire remote_area=front_id[31] || x<960;
    assign rgb=!de ? 24'b0 : capture_errors!=0 ? 24'h800000 :
        remote_area ? (front_id[30:0]!=0 ? remote_rgb : 24'b0) : cpu_rgb;
endmodule
`default_nettype wire
