`default_nettype none
// Sapphire、Engine、显示和共享DDR互连的唯一系统连接。
// CPU/Engine/DDR的AXI端使用clk；显示寄存器、扫描和视频使用独立pixel_clk。
module graphics_soc #(
    parameter SOFTWARE_BOARD=0, FRAME_WIDTH=960, FRAME_HEIGHT=1080, VIEW_Y=0,
    parameter CORE_CLOCK_HZ=100000000,
    parameter H_ACTIVE=1920, H_FRONT=88, H_SYNC=44, H_BACK=148,
    parameter V_ACTIVE=1080, V_FRONT=4, V_SYNC=5, V_BACK=36,
    parameter H_POLARITY=1, V_POLARITY=1, PIXEL_CLOCK_HZ=148500000
) (
    input wire clk, cpu_clk, async_reset, fabric_reset_n,
    input wire rx_de, rx_hsync, rx_vsync,
    input wire [23:0] rx_rgb,
    input wire [8:0] buttons,
    output wire cpu_reset, memory_reset,
    input wire uart_rx, output wire uart_tx,
    input wire [3:0] gpio_in, output wire [3:0] gpio_out, gpio_oe,
    input wire spi_d0_in, spi_d1_in,
    output wire spi_clk, spi_cs, spi_d0_out, spi_d1_out, spi_d0_oe, spi_d1_oe,
    input wire jtag_tck, jtag_tdi, jtag_enable, jtag_capture,
    input wire jtag_shift, jtag_update, jtag_reset, output wire jtag_tdo,
    input wire pixel_clk, output wire pixel_rst_n,
    output wire de, hsync, vsync, output wire [23:0] rgb,
    output wire [11:0] px, py,
    output wire m_awvalid, input wire m_awready,
    output wire [27:0] m_awaddr, output wire [3:0] m_awid,
    output wire [7:0] m_awlen, output wire [2:0] m_awsize,
    output wire [1:0] m_awburst, output wire m_awlock,
    output wire [3:0] m_awcache, m_awqos, output wire [2:0] m_awprot,
    output wire m_wvalid, m_wlast, input wire m_wready,
    output wire [127:0] m_wdata, output wire [15:0] m_wstrb,
    input wire m_bvalid, output wire m_bready,
    input wire [3:0] m_bid, input wire [1:0] m_bresp,
    output wire m_arvalid, input wire m_arready,
    output wire [27:0] m_araddr, output wire [3:0] m_arid,
    output wire [7:0] m_arlen, output wire [2:0] m_arsize,
    output wire [1:0] m_arburst, output wire m_arlock,
    output wire [3:0] m_arcache, m_arqos, output wire [2:0] m_arprot,
    input wire m_rvalid, output wire m_rready,
    input wire [127:0] m_rdata, input wire [3:0] m_rid,
    input wire [1:0] m_rresp, input wire m_rlast
);
    localparam READ_PORTS=3;
    wire peripheral_reset;
    wire rst_n=fabric_reset_n && !peripheral_reset && !memory_reset;
    (* async_reg = "true" *) reg [1:0] pixel_reset_release;
    always @(posedge pixel_clk or negedge rst_n)
        if (!rst_n) pixel_reset_release<=0;
        else pixel_reset_release<={pixel_reset_release[0],1'b1};
    assign pixel_rst_n=pixel_reset_release[1];
    wire [15:0] paddr;
    wire psel, penable, pwrite, pready, pslverr;
    wire [31:0] pwdata, prdata;
    wire [1:0] awvalid, awready, wvalid, wready, wlast, bvalid, bready, awlock;
    wire [31:0] awaddr [0:1];
    wire [7:0] awid [0:1], awlen [0:1], bid [0:1];
    wire [2:0] awsize [0:1], awprot [0:1];
    wire [1:0] awburst [0:1], bresp [0:1];
    wire [3:0] awcache [0:1], awqos [0:1];
    wire [127:0] wdata [0:1];
    wire [15:0] wstrb [0:1];
    wire [READ_PORTS-1:0] arvalid, arready, arlock, rvalid, rready, rlast;
    wire [31:0] araddr [0:READ_PORTS-1];
    wire [7:0] arid [0:READ_PORTS-1], arlen [0:READ_PORTS-1], rid [0:READ_PORTS-1];
    wire [2:0] arsize [0:READ_PORTS-1], arprot [0:READ_PORTS-1];
    wire [1:0] arburst [0:READ_PORTS-1], rresp [0:READ_PORTS-1];
    wire [3:0] arcache [0:READ_PORTS-1], arqos [0:READ_PORTS-1];
    wire [127:0] rdata [0:READ_PORTS-1];
    wire [READ_PORTS*8-1:0] packed_rid, packed_arid, packed_arlen;
    wire [READ_PORTS*2-1:0] packed_rresp, packed_arburst;
    wire [READ_PORTS*128-1:0] packed_rdata;
    wire [READ_PORTS*32-1:0] packed_araddr;
    wire [READ_PORTS*3-1:0] packed_arsize, packed_arprot;
    wire [READ_PORTS*4-1:0] packed_arcache, packed_arqos;
    genvar port_index;
    generate
    for (port_index=0;port_index<READ_PORTS;port_index=port_index+1) begin : read_ports
        assign rid[port_index]=packed_rid[port_index*8 +: 8];
        assign rresp[port_index]=packed_rresp[port_index*2 +: 2];
        assign rdata[port_index]=packed_rdata[port_index*128 +: 128];
        assign packed_araddr[port_index*32 +: 32]=araddr[port_index];
        assign packed_arid[port_index*8 +: 8]=arid[port_index];
        assign packed_arlen[port_index*8 +: 8]=arlen[port_index];
        assign packed_arsize[port_index*3 +: 3]=arsize[port_index];
        assign packed_arburst[port_index*2 +: 2]=arburst[port_index];
        assign packed_arcache[port_index*4 +: 4]=arcache[port_index];
        assign packed_arqos[port_index*4 +: 4]=arqos[port_index];
        assign packed_arprot[port_index*3 +: 3]=arprot[port_index];
    end
    endgenerate
    wire [15:0] packed_bid;
    wire [3:0] packed_bresp;
    assign {bid[1], bid[0]} = packed_bid;
    assign {bresp[1], bresp[0]} = packed_bresp;
    wire [27:0] engine_read_addr;
    wire [3:0] engine_read_id;
    assign araddr[1]={4'b0,engine_read_addr};
    assign arid[1]={4'b0,engine_read_id};
    assign arlock[1]=0; assign arcache[1]=0; assign arqos[1]=0; assign arprot[1]=0;
    wire [27:0] engine_addr;
    wire [3:0] engine_id;
    assign awaddr[1] = {4'b0, engine_addr};
    assign awid[1] = {4'b0, engine_id};

    assign awlock[1] = 0;
    assign awcache[1] = 0;
    assign awqos[1] = 0;
    assign awprot[1] = 0;

    EfxSapphireSoc cpu (
        .io_systemClk(cpu_clk), .io_memoryClk(clk), .io_peripheralClk(clk),
        .io_peripheralReset(peripheral_reset), .io_asyncReset(async_reset),
        .io_systemReset(cpu_reset), .io_memoryReset(memory_reset),
        .system_uart_0_io_txd(uart_tx), .system_uart_0_io_rxd(uart_rx),
        .io_apbSlave_0_PADDR(paddr), .io_apbSlave_0_PSEL(psel),
        .io_apbSlave_0_PENABLE(penable), .io_apbSlave_0_PWRITE(pwrite),
        .io_apbSlave_0_PWDATA(pwdata), .io_apbSlave_0_PRDATA(prdata),
        .io_apbSlave_0_PREADY(pready), .io_apbSlave_0_PSLVERROR(pslverr),
        .io_ddrA_aw_valid(awvalid[0]), .io_ddrA_aw_ready(awready[0]),
        .io_ddrA_aw_payload_addr(awaddr[0]), .io_ddrA_aw_payload_id(awid[0]),
        .io_ddrA_aw_payload_len(awlen[0]), .io_ddrA_aw_payload_size(awsize[0]),
        .io_ddrA_aw_payload_burst(awburst[0]),
        .io_ddrA_w_valid(wvalid[0]), .io_ddrA_w_ready(wready[0]),
        .io_ddrA_w_payload_data(wdata[0]), .io_ddrA_w_payload_strb(wstrb[0]),
        .io_ddrA_w_payload_last(wlast[0]), .io_ddrA_b_valid(bvalid[0]),
        .io_ddrA_b_ready(bready[0]), .io_ddrA_b_payload_resp(bresp[0]),
        .io_ddrA_b_payload_id(bid[0]),
        .io_ddrA_ar_valid(arvalid[0]), .io_ddrA_ar_ready(arready[0]),
        .io_ddrA_ar_payload_addr(araddr[0]), .io_ddrA_ar_payload_id(arid[0]),
        .io_ddrA_ar_payload_len(arlen[0]), .io_ddrA_ar_payload_size(arsize[0]),
        .io_ddrA_ar_payload_burst(arburst[0]),
        .io_ddrA_r_valid(rvalid[0]), .io_ddrA_r_ready(rready[0]),
        .io_ddrA_r_payload_data(rdata[0]), .io_ddrA_r_payload_id(rid[0]),
        .io_ddrA_r_payload_resp(rresp[0]), .io_ddrA_r_payload_last(rlast[0]),
        // 未使用的外设输入全部明确赋值，禁止悬空输入进入CPU模型。
        .jtagCtrl_tck(jtag_tck), .jtagCtrl_tdi(jtag_tdi), .jtagCtrl_enable(jtag_enable),
        .jtagCtrl_capture(jtag_capture), .jtagCtrl_shift(jtag_shift),
        .jtagCtrl_update(jtag_update), .jtagCtrl_reset(jtag_reset),
        .system_gpio_0_io_read(gpio_in), .userInterruptA(1'b0),
        .system_i2c_0_io_scl_read(1'b1), .system_i2c_0_io_sda_read(1'b1),
        .system_spi_0_io_data_0_read(spi_d0_in), .system_spi_0_io_data_1_read(spi_d1_in),
        .system_spi_0_io_data_2_read(1'b1), .system_spi_0_io_data_3_read(1'b1),
        // 不使用的额外AXI主口和外设输出显式留空。
        .jtagCtrl_tdo(jtag_tdo), .io_ddrA_aw_payload_region(), .io_ddrA_aw_payload_lock(awlock[0]),
        .io_ddrA_aw_payload_cache(awcache[0]), .io_ddrA_aw_payload_qos(awqos[0]), .io_ddrA_aw_payload_prot(awprot[0]),
        .io_ddrA_ar_payload_region(), .io_ddrA_ar_payload_lock(arlock[0]), .io_ddrA_ar_payload_cache(arcache[0]),
        .io_ddrA_ar_payload_qos(arqos[0]), .io_ddrA_ar_payload_prot(arprot[0]),
        .system_i2c_0_io_sda_write(), .system_i2c_0_io_scl_write(),
        .system_gpio_0_io_write(gpio_out), .system_gpio_0_io_writeEnable(gpio_oe),
        .system_spi_0_io_sclk_write(spi_clk), .system_spi_0_io_data_0_writeEnable(spi_d0_oe),
        .system_spi_0_io_data_0_write(spi_d0_out), .system_spi_0_io_data_1_writeEnable(spi_d1_oe),
        .system_spi_0_io_data_1_write(spi_d1_out), .system_spi_0_io_data_2_writeEnable(),
        .system_spi_0_io_data_2_write(), .system_spi_0_io_data_3_writeEnable(),
        .system_spi_0_io_data_3_write(), .system_spi_0_io_ss(spi_cs)
    );

    wire engine_select, display_select, engine_ready, display_ready, engine_error, display_error;
    wire platform_select, platform_ready, platform_error, pixel_urgent;
    wire local_urgent,remote_urgent;
    assign pixel_urgent=local_urgent | remote_urgent;
    wire [31:0] platform_data;
    wire [2:0] read_level, write_level;
    wire [1:0] schedule_control;
    wire [7:0] batch_quota, display_quota;
    wire [15:0] max_wait;
    (* async_reg="true" *) reg [1:0] urgency_sync;
    always @(posedge clk or negedge rst_n)
        if(!rst_n) urgency_sync<=0;
        else urgency_sync<={urgency_sync[0],pixel_urgent};
    wire [31:0] engine_data, display_data, render_completed, render_result;
    wire render_busy;
    wire [15:0] control_paddr;
    wire control_psel,control_penable,control_pwrite,control_pready,control_pslverr;
    wire [31:0] control_pwdata,control_prdata;
    generate if (!SOFTWARE_BOARD) begin : hardware_dispatch
    frame_dispatch frames (
        .clk(clk),.rst_n(rst_n),
        .s_paddr(paddr),.s_psel(psel),.s_penable(penable),.s_pwrite(pwrite),.s_pwdata(pwdata),
        .s_prdata(prdata),.s_pready(pready),.s_pslverr(pslverr),
        .m_paddr(control_paddr),.m_psel(control_psel),.m_penable(control_penable),
        .m_pwrite(control_pwrite),.m_pwdata(control_pwdata),.m_prdata(control_prdata),
        .m_pready(control_pready),.m_pslverr(control_pslverr),
        .render_busy(render_busy),.render_completed(render_completed));
    end else begin : cpu_dispatch
        assign control_paddr=paddr;assign control_psel=psel;assign control_penable=penable;
        assign control_pwrite=pwrite;assign control_pwdata=pwdata;
        assign prdata=control_prdata;assign pready=control_pready;assign pslverr=control_pslverr;
    end endgenerate
    graphics_apb_decode decode (.paddr(control_paddr),.psel(control_psel),.penable(control_penable),
        .engine_select(engine_select),.display_select(display_select),
        .engine_data(engine_data),.display_data(display_data),.engine_ready(engine_ready),
        .display_ready(display_ready),.engine_error(engine_error),.display_error(display_error),
        .platform_select(platform_select),.platform_data(platform_data),.platform_ready(platform_ready),.platform_error(platform_error),
        .prdata(control_prdata),.pready(control_pready),.pslverr(control_pslverr));
    generate if (!SOFTWARE_BOARD) begin : accelerator
    Engine engine (
        .display_pressure(urgency_sync[1]),
        .clk(clk), .rst_n(rst_n), .paddr(control_paddr), .psel(engine_select),
        .penable(control_penable), .pwrite(control_pwrite), .pwdata(control_pwdata),
        .prdata(engine_data), .pready(engine_ready), .pslverr(engine_error),
        .m_axi_arid(engine_read_id), .m_axi_araddr(engine_read_addr), .m_axi_arlen(arlen[1]),
        .m_axi_arsize(arsize[1]), .m_axi_arburst(arburst[1]), .m_axi_arvalid(arvalid[1]),
        .m_axi_arready(arready[1]), .m_axi_rdata(rdata[1]), .m_axi_rid(rid[1][3:0]),
        .m_axi_rresp(rresp[1]), .m_axi_rvalid(rvalid[1]), .m_axi_rlast(rlast[1]), .m_axi_rready(rready[1]),
        .m_axi_awid(engine_id), .m_axi_awaddr(engine_addr),
        .m_axi_awlen(awlen[1]), .m_axi_awsize(awsize[1]),
        .m_axi_awburst(awburst[1]), .m_axi_awvalid(awvalid[1]),
        .m_axi_awready(awready[1]), .m_axi_wdata(wdata[1]),
        .m_axi_wstrb(wstrb[1]), .m_axi_wlast(wlast[1]),
        .m_axi_wvalid(wvalid[1]), .m_axi_wready(wready[1]),
        .m_axi_bid(bid[1][3:0]), .m_axi_bresp(bresp[1]),
        .m_axi_bvalid(bvalid[1]), .m_axi_bready(bready[1]),
        .render_busy(render_busy), .render_completed(render_completed), .render_result(render_result)
    );

    end else begin : cpu_rendering
        // No drawing engine or command dispatcher is instantiated on this board.
        assign render_busy=0;assign render_completed=0;assign render_result=0;
        assign engine_data=0;assign engine_ready=1;assign engine_error=engine_select && control_penable;
    end endgenerate

    wire [27:0] display_addr;
    wire [3:0] display_id;
    assign araddr[2]={4'b0,display_addr}; assign arid[2]={4'b0,display_id};
    assign arlock[2]=0; assign arcache[2]=0; assign arqos[2]=0; assign arprot[2]=0;
    wire [15:0] pixel_paddr;
    wire pixel_psel,pixel_penable,pixel_pwrite,pixel_pready,pixel_pslverr;
    wire [31:0] pixel_pwdata,pixel_prdata,pixel_completed,pixel_result;
    wire pixel_render_busy;
    display_apb_cdc display_control (
        .core_clk(clk),.core_rst_n(rst_n),.pixel_clk(pixel_clk),.pixel_rst_n(pixel_rst_n),
        .s_paddr({4'b0,control_paddr[11:0]}),.s_psel(display_select),.s_penable(control_penable),
        .s_pwrite(control_pwrite),.s_pwdata(control_pwdata),.s_prdata(display_data),
        .s_pready(display_ready),.s_pslverr(display_error),
        .render_busy(render_busy),.render_completed(render_completed),.render_result(render_result),
        .p_paddr(pixel_paddr),.p_psel(pixel_psel),.p_penable(pixel_penable),
        .p_pwrite(pixel_pwrite),.p_pwdata(pixel_pwdata),.p_prdata(pixel_prdata),
        .p_pready(pixel_pready),.p_pslverr(pixel_pslverr),
        .p_render_busy(pixel_render_busy),.p_render_completed(pixel_completed),.p_render_result(pixel_result));
    wire pixel_arvalid,pixel_arready,pixel_rvalid,pixel_rlast,pixel_rready;
    wire [27:0] pixel_araddr;
    wire [3:0] pixel_arid,pixel_rid;
    wire [7:0] pixel_arlen;
    wire [2:0] pixel_arsize;
    wire [1:0] pixel_arburst,pixel_rresp;
    wire [127:0] pixel_rdata;
    wire local_de,local_hsync,local_vsync,local_enabled;
    wire local_frame_commit,local_frame_mode;
    wire [23:0] local_rgb;
    wire [11:0] local_x,local_y;
    wire link_select=pixel_paddr>=16'h0100;
    wire [31:0] scan_prdata,link_prdata;
    wire scan_pready,scan_pslverr,link_pready,link_pslverr;
    assign pixel_prdata=link_select ? link_prdata : scan_prdata;
    assign pixel_pready=link_select ? link_pready : scan_pready;
    assign pixel_pslverr=link_select ? link_pslverr : scan_pslverr;
    display_apb #(.H_ACTIVE(H_ACTIVE),.H_FRONT(H_FRONT),.H_SYNC(H_SYNC),.H_BACK(H_BACK),
        .V_ACTIVE(V_ACTIVE),.V_FRONT(V_FRONT),.V_SYNC(V_SYNC),.V_BACK(V_BACK),
         .H_POLARITY(H_POLARITY),.V_POLARITY(V_POLARITY),.CLOCK_HZ(PIXEL_CLOCK_HZ),
        .FRAME_WIDTH(FRAME_WIDTH),.FRAME_HEIGHT(FRAME_HEIGHT),
        .VIEW_X(SOFTWARE_BOARD ? FRAME_WIDTH : 0),.VIEW_Y(SOFTWARE_BOARD ? 0 : VIEW_Y),
        .ALLOW_HALF_HEIGHT(!SOFTWARE_BOARD),.ZOOM2X(!SOFTWARE_BOARD)) display (
        .clk(pixel_clk),.rst_n(pixel_rst_n),.pixel_ce(1'b1),.paddr(pixel_paddr),
        .psel(pixel_psel && !link_select),.penable(pixel_penable),.pwrite(pixel_pwrite),.pwdata(pixel_pwdata),
        .prdata(scan_prdata),.pready(scan_pready),.pslverr(scan_pslverr),.scan_enabled(local_enabled),
        .frame_commit(local_frame_commit),.frame_mode(local_frame_mode),
        .render_busy(pixel_render_busy),.render_completed(pixel_completed),.render_result(pixel_result),
        .de(local_de),.hsync(local_hsync),.vsync(local_vsync),.rgb(local_rgb),.pixel_x(local_x),.pixel_y(local_y),
        .urgent(local_urgent),
        .m_arvalid(pixel_arvalid),.m_arready(pixel_arready),.m_araddr(pixel_araddr),.m_arid(pixel_arid),
        .m_arlen(pixel_arlen),.m_arsize(pixel_arsize),.m_arburst(pixel_arburst),
        .m_rvalid(pixel_rvalid),.m_rlast(pixel_rlast),.m_rready(pixel_rready),
        .m_rdata(pixel_rdata),.m_rid(pixel_rid),.m_rresp(pixel_rresp));
    display_read_cdc display_memory (
        .pixel_clk(pixel_clk),.pixel_rst_n(pixel_rst_n),.core_clk(clk),.core_rst_n(rst_n),
        .s_arvalid(pixel_arvalid),.s_arready(pixel_arready),.s_araddr(pixel_araddr),.s_arid(pixel_arid),
        .s_arlen(pixel_arlen),.s_arsize(pixel_arsize),.s_arburst(pixel_arburst),
        .s_rvalid(pixel_rvalid),.s_rlast(pixel_rlast),.s_rready(pixel_rready),
        .s_rdata(pixel_rdata),.s_rid(pixel_rid),.s_rresp(pixel_rresp),
        .m_arvalid(arvalid[2]),.m_arready(arready[2]),.m_araddr(display_addr),.m_arid(display_id),
        .m_arlen(arlen[2]),.m_arsize(arsize[2]),.m_arburst(arburst[2]),
        .m_rvalid(rvalid[2]),.m_rlast(rlast[2]),.m_rready(rready[2]),
        .m_rdata(rdata[2]),.m_rid(rid[2][3:0]),.m_rresp(rresp[2]));
    generate if (!SOFTWARE_BOARD) begin : transmitter
        assign remote_urgent=0;
        assign de=local_de;assign hsync=local_hsync;assign vsync=local_vsync;assign px=local_x;assign py=local_y;
        video_link_tx link (.clk(pixel_clk),.rst_n(pixel_rst_n),.de(local_de),.x(local_x),.y(local_y),
            .scan_enabled(local_enabled),.frame_commit(local_frame_commit),.frame_mode(local_frame_mode),
            .rgb_in(local_rgb),.rgb_out(rgb),.psel(pixel_psel && link_select),.penable(pixel_penable),
            .pwrite(pixel_pwrite),.paddr(pixel_paddr),.pwdata(pixel_pwdata),
            .prdata(link_prdata),.pready(link_pready),.pslverr(link_pslverr));
    end else begin : receiver
        software_video video (
            .pixel_clk(pixel_clk),.pixel_rst_n(pixel_rst_n),.core_clk(clk),.core_rst_n(rst_n),.local_enabled(local_enabled),
            .rx_de(rx_de),.rx_vsync(rx_vsync),.rx_rgb(rx_rgb),
            .local_de(local_de),.local_hsync(local_hsync),.local_vsync(local_vsync),
            .local_x(local_x),.local_y(local_y),.local_rgb(local_rgb),
            .de(de),.hsync(hsync),.vsync(vsync),.x(px),.y(py),.rgb(rgb),.urgent(remote_urgent),
            .paddr(pixel_paddr),.psel(pixel_psel && link_select),.penable(pixel_penable),.pwrite(pixel_pwrite),
            .prdata(link_prdata),.pready(link_pready),.pslverr(link_pslverr),
            .m_awvalid(awvalid[1]),.m_awready(awready[1]),.m_awaddr(engine_addr),.m_awid(engine_id),
            .m_awlen(awlen[1]),.m_awsize(awsize[1]),.m_awburst(awburst[1]),
            .m_wvalid(wvalid[1]),.m_wready(wready[1]),.m_wdata(wdata[1]),.m_wstrb(wstrb[1]),.m_wlast(wlast[1]),
            .m_bvalid(bvalid[1]),.m_bready(bready[1]),.m_bid(bid[1][3:0]),.m_bresp(bresp[1]),
            .m_arvalid(arvalid[1]),.m_arready(arready[1]),.m_araddr(engine_read_addr),.m_arid(engine_read_id),
            .m_arlen(arlen[1]),.m_arsize(arsize[1]),.m_arburst(arburst[1]),
            .m_rvalid(rvalid[1]),.m_rlast(rlast[1]),.m_rready(rready[1]),.m_rdata(rdata[1]),.m_rid(rid[1][3:0]),.m_rresp(rresp[1]));
    end endgenerate
    axi_ddr_shared #(.READ_PORTS(READ_PORTS)) shared_ddr (
        .clk(clk), .rst_n(rst_n),
        .display_urgent(urgency_sync[1]),.priority_enable(SOFTWARE_BOARD ? 1'b0 : schedule_control[0]),.batch_enable(SOFTWARE_BOARD ? 1'b0 : schedule_control[1]),
        .batch_quota(batch_quota),.display_quota(display_quota),.max_wait(max_wait),
        .read_level(read_level),.write_level(write_level),
        .s_awvalid(awvalid), .s_awready(awready), .s_awaddr({awaddr[1], awaddr[0]}),
        .s_awid({awid[1], awid[0]}), .s_awlen({awlen[1], awlen[0]}),
        .s_awsize({awsize[1], awsize[0]}), .s_awburst({awburst[1], awburst[0]}),
        .s_awlock(awlock), .s_awcache({awcache[1], awcache[0]}),
        .s_awqos({awqos[1], awqos[0]}), .s_awprot({awprot[1], awprot[0]}),
        .s_wvalid(wvalid), .s_wready(wready), .s_wlast(wlast),
        .s_wdata({wdata[1], wdata[0]}), .s_wstrb({wstrb[1], wstrb[0]}),
        .s_bvalid(bvalid), .s_bready(bready), .s_bid(packed_bid), .s_bresp(packed_bresp),
        .s_arvalid(arvalid), .s_arready(arready), .s_araddr(packed_araddr), .s_arid(packed_arid),
        .s_arlen(packed_arlen), .s_arsize(packed_arsize), .s_arburst(packed_arburst), .s_arlock(arlock),
        .s_arcache(packed_arcache), .s_arqos(packed_arqos), .s_arprot(packed_arprot),
        .s_rvalid(rvalid), .s_rready(rready), .s_rdata(packed_rdata), .s_rid(packed_rid),
        .s_rresp(packed_rresp), .s_rlast(rlast),
        .m_awvalid(m_awvalid), .m_awready(m_awready), .m_awaddr(m_awaddr),
        .m_awid(m_awid), .m_awlen(m_awlen), .m_awsize(m_awsize), .m_awburst(m_awburst),
        .m_awlock(m_awlock), .m_awcache(m_awcache), .m_awqos(m_awqos), .m_awprot(m_awprot),
        .m_wvalid(m_wvalid), .m_wready(m_wready), .m_wlast(m_wlast),
        .m_wdata(m_wdata), .m_wstrb(m_wstrb), .m_bvalid(m_bvalid), .m_bready(m_bready),
        .m_bid(m_bid), .m_bresp(m_bresp),
        .m_arvalid(m_arvalid), .m_arready(m_arready), .m_araddr(m_araddr),
        .m_arid(m_arid), .m_arlen(m_arlen), .m_arsize(m_arsize), .m_arburst(m_arburst),
        .m_arlock(m_arlock), .m_arcache(m_arcache), .m_arqos(m_arqos), .m_arprot(m_arprot),
        .m_rvalid(m_rvalid), .m_rready(m_rready), .m_rlast(m_rlast),
        .m_rdata(m_rdata), .m_rid(m_rid), .m_rresp(m_rresp)
    );
    reg [31:0] previous_completed;
    always @(posedge clk or negedge rst_n)
        if(!rst_n) previous_completed<=0;
        else previous_completed<=render_completed;
    wire [31:0] perf_events;
    assign perf_events={
        render_completed!=previous_completed,
        engine_select && control_penable && engine_ready && control_pwrite && control_paddr==16'h0030 && !engine_error,
        m_awvalid && !m_awready, m_arvalid && !m_arready,
        bvalid[1] && bready[1] && bresp[1]!=0,
        rvalid[1] && rready[1] && rresp[1]!=0,
        wvalid[0] && wready[0], rvalid[0] && rready[0],
        write_level!=0, read_level!=0, write_level==4, read_level==4,
        urgency_sync[1], rvalid[2] && rready[2], arvalid[2] && !arready[2],
        awvalid[0] && !awready[0], arvalid[0] && !arready[0],
        m_wvalid && !m_wready, m_rvalid && !m_rready,
        m_wvalid && m_wready, m_rvalid && m_rready,
        m_awvalid && m_awready, m_arvalid && m_arready,
        wvalid[1] && wready[1], rvalid[1] && rready[1],
        bready[1] && !bvalid[1], rready[1] && !rvalid[1],
        wvalid[1] && !wready[1], awvalid[1] && !awready[1], arvalid[1] && !arready[1],
        render_busy, 1'b1};
    platform_apb #(.CLOCK_HZ(CORE_CLOCK_HZ)) platform (
        .clk(clk),.rst_n(rst_n),.buttons(buttons),.paddr(control_paddr[15] ? control_paddr : {4'b0,control_paddr[11:0]}),
        .psel(platform_select),.penable(control_penable),.pwrite(control_pwrite),.pwdata(control_pwdata),
        .prdata(platform_data),.pready(platform_ready),.pslverr(platform_error),
        .events(perf_events),.read_level(read_level),.write_level(write_level),
        .schedule_control(schedule_control),.batch_quota(batch_quota),.display_quota(display_quota),.max_wait(max_wait));
endmodule
`default_nettype wire
