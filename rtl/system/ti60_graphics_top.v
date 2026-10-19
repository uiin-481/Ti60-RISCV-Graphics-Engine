`default_nettype none
// CPU独立时钟；图形/AXI共享核心域，DDR控制器固定100MHz，像素域固定74.25MHz。
module ti60_graphics_top #(
    parameter SOFTWARE_BOARD=0, FRAME_WIDTH=960, FRAME_HEIGHT=1080, VIEW_Y=0,
    parameter CORE_CLOCK_HZ=100000000, RESET_HOLD_CYCLES=CORE_CLOCK_HZ*3/1000,
    parameter H_ACTIVE=1920, H_FRONT=88, H_SYNC=44, H_BACK=148,
    parameter V_ACTIVE=1080, V_FRONT=4, V_SYNC=5, V_BACK=36,
    parameter H_POLARITY=1, V_POLARITY=1, PIXEL_CLOCK_HZ=148500000
) (
    input wire core_clk, cpu_clk, ddr_clk, sdram_clk, rx_cal_clk, tx_cal_clk, tx_cal_clk_90edge,
    input wire rx_de, rx_hsync, rx_vsync,
    input wire [23:0] rx_rgb,
    input wire [8:0] buttons,
    input wire reset_n, pll_locked, user_pll_locked,
    output wire ddr_cal_done, system_ready,
    output wire [9:0] startup_status,
    input wire uart_rx, output wire uart_tx,
    input wire [3:0] gpio_in, output wire [3:0] gpio_out, gpio_oe,
    input wire spi_d0_in, spi_d1_in,
    output wire spi_clk, spi_cs, spi_d0_out, spi_d1_out, spi_d0_oe, spi_d1_oe,
    input wire jtag_tck, jtag_tdi, jtag_enable, jtag_capture,
    input wire jtag_shift, jtag_update, jtag_reset, output wire jtag_tdo,
    input wire pixel_clk, pixel_pll_locked,
    output wire [9:0] tmds_data0_o, tmds_data1_o, tmds_data2_o, tmds_clk_o,
    output wire tmds_tx_oe, tmds_tx_reset,
    output wire de, hsync, vsync, output wire [23:0] rgb,
    output wire [11:0] px, py,
    output wire [2:0] pll_shift,
    output wire [4:0] pll_shift_sel,
    output wire pll_shift_ena,
    output wire ddr_ck_hi,
    output wire ddr_ck_lo,
    output wire ddr_reset_n,
    output wire [0:0] ddr_cke,
    output wire [13:0] ddr_addr,
    output wire [2:0] ddr_ba,
    output wire ddr_cas_n,
    output wire [0:0] ddr_cs_n,
    output wire ddr_ras_n,
    output wire ddr_we_n,
    input wire [1:0] ddr_dqs_in_hi,
    input wire [1:0] ddr_dqs_in_lo,
    input wire [15:0] ddr_dq_in_hi,
    input wire [15:0] ddr_dq_in_lo,
    output wire [1:0] ddr_dqs_oe,
    output wire [1:0] ddr_dqs_oe_n,
    output wire [15:0] ddr_dq_oe,
    output wire [1:0] ddr_dqs_out_hi,
    output wire [1:0] ddr_dqs_out_lo,
    output wire [15:0] ddr_dq_out_hi,
    output wire [15:0] ddr_dq_out_lo,
    output wire [1:0] ddr_dm_hi,
    output wire [1:0] ddr_dm_lo,
    output wire [0:0] ddr_odt,
    output wire ddr_controller_reset_n
);
    wire m_awvalid;
    wire m_awready;
    wire [27:0] m_awaddr;
    wire [3:0] m_awid;
    wire [7:0] m_awlen;
    wire [2:0] m_awsize;
    wire [1:0] m_awburst;
    wire m_awlock;
    wire [3:0] m_awcache, m_awqos;
    wire [2:0] m_awprot;
    wire m_wvalid, m_wlast;
    wire m_wready;
    wire [127:0] m_wdata;
    wire [15:0] m_wstrb;
    wire m_bvalid;
    wire m_bready;
    wire [3:0] m_bid;
    wire [1:0] m_bresp;
    wire m_arvalid;
    wire m_arready;
    wire [27:0] m_araddr;
    wire [3:0] m_arid;
    wire [7:0] m_arlen;
    wire [2:0] m_arsize;
    wire [1:0] m_arburst;
    wire m_arlock;
    wire [3:0] m_arcache, m_arqos;
    wire [2:0] m_arprot;
    wire m_rvalid;
    wire m_rready;
    wire [127:0] m_rdata;
    wire [3:0] m_rid;
    wire [1:0] m_rresp;
    wire m_rlast;

    wire cpu_reset, memory_reset, soc_async_reset, pixel_rst_n;
    assign startup_status={memory_reset,cpu_reset,soc_async_reset,system_ready,
        ddr_cal_done,ddr_controller_reset_n,pixel_pll_locked,user_pll_locked,pll_locked,reset_n};
    system_reset #(.HOLD_CYCLES(RESET_HOLD_CYCLES)) startup (
        .clk(core_clk),.async_reset(!reset_n || !pll_locked || !user_pll_locked || !pixel_pll_locked),
        .cal_done(ddr_cal_done),.cpu_reset(cpu_reset),.memory_reset(memory_reset),
        .ddr_reset_n(ddr_controller_reset_n),.soc_async_reset(soc_async_reset),
        .fabric_reset_n(system_ready));
    graphics_soc #(.SOFTWARE_BOARD(SOFTWARE_BOARD),.FRAME_WIDTH(FRAME_WIDTH),.FRAME_HEIGHT(FRAME_HEIGHT),.VIEW_Y(VIEW_Y),
        .CORE_CLOCK_HZ(CORE_CLOCK_HZ),.H_ACTIVE(H_ACTIVE),.H_FRONT(H_FRONT),.H_SYNC(H_SYNC),.H_BACK(H_BACK),
        .V_ACTIVE(V_ACTIVE),.V_FRONT(V_FRONT),.V_SYNC(V_SYNC),.V_BACK(V_BACK),
        .H_POLARITY(H_POLARITY),.V_POLARITY(V_POLARITY),.PIXEL_CLOCK_HZ(PIXEL_CLOCK_HZ)) system_core (
        .clk(core_clk),.cpu_clk(cpu_clk),
        .rx_de(rx_de),.rx_hsync(rx_hsync),.rx_vsync(rx_vsync),.rx_rgb(rx_rgb),
        .buttons(buttons),
        .async_reset(soc_async_reset),
        .fabric_reset_n(system_ready),
        .cpu_reset(cpu_reset),
        .memory_reset(memory_reset),
        .uart_rx(uart_rx),
        .uart_tx(uart_tx),
        .gpio_in(gpio_in),
        .gpio_out(gpio_out),
        .gpio_oe(gpio_oe),
        .spi_d0_in(spi_d0_in),
        .spi_d1_in(spi_d1_in),
        .spi_clk(spi_clk),
        .spi_cs(spi_cs),
        .spi_d0_out(spi_d0_out),
        .spi_d1_out(spi_d1_out),
        .spi_d0_oe(spi_d0_oe),
        .spi_d1_oe(spi_d1_oe),
        .jtag_tck(jtag_tck),
        .jtag_tdi(jtag_tdi),
        .jtag_enable(jtag_enable),
        .jtag_capture(jtag_capture),
        .jtag_shift(jtag_shift),
        .jtag_update(jtag_update),
        .jtag_reset(jtag_reset),
        .jtag_tdo(jtag_tdo),
        .pixel_clk(pixel_clk),.pixel_rst_n(pixel_rst_n),
        .de(de),
        .hsync(hsync),
        .vsync(vsync),
        .rgb(rgb),
        .px(px),
        .py(py),
        .m_awvalid(m_awvalid),
        .m_awready(m_awready),
        .m_awaddr(m_awaddr),
        .m_awid(m_awid),
        .m_awlen(m_awlen),
        .m_awsize(m_awsize),
        .m_awburst(m_awburst),
        .m_awlock(m_awlock),
        .m_awcache(m_awcache),
        .m_awqos(m_awqos),
        .m_awprot(m_awprot),
        .m_wvalid(m_wvalid),
        .m_wlast(m_wlast),
        .m_wready(m_wready),
        .m_wdata(m_wdata),
        .m_wstrb(m_wstrb),
        .m_bvalid(m_bvalid),
        .m_bready(m_bready),
        .m_bid(m_bid),
        .m_bresp(m_bresp),
        .m_arvalid(m_arvalid),
        .m_arready(m_arready),
        .m_araddr(m_araddr),
        .m_arid(m_arid),
        .m_arlen(m_arlen),
        .m_arsize(m_arsize),
        .m_arburst(m_arburst),
        .m_arlock(m_arlock),
        .m_arcache(m_arcache),
        .m_arqos(m_arqos),
        .m_arprot(m_arprot),
        .m_rvalid(m_rvalid),
        .m_rready(m_rready),
        .m_rdata(m_rdata),
        .m_rid(m_rid),
        .m_rresp(m_rresp),
        .m_rlast(m_rlast));
    hdmi_tx video_output (.pixel_clk(pixel_clk),.rst_n(pixel_rst_n),
        .de(de),.hsync(hsync),.vsync(vsync),.rgb(rgb),
        .tmds_data0_o(tmds_data0_o),.tmds_data1_o(tmds_data1_o),
        .tmds_data2_o(tmds_data2_o),.tmds_clk_o(tmds_clk_o),
        .tx_oe(tmds_tx_oe),.tx_reset(tmds_tx_reset));
    reg [1:0] ddr_reset_release;
    always @(posedge ddr_clk or negedge ddr_controller_reset_n)
        if(!ddr_controller_reset_n) ddr_reset_release<=0;
        else ddr_reset_release<={ddr_reset_release[0],1'b1};
    ddr3_top #(.ASYN_AXI_CLK(1)) ddr (
        .axi_clk(core_clk),
        .core_clk(ddr_clk),
        .sdram_clk(sdram_clk),
        .rx_cal_clk(rx_cal_clk),
        .tx_cal_clk(tx_cal_clk),
        .tx_cal_clk_90edge(tx_cal_clk_90edge),
        .rstn(ddr_reset_release[1]),
        .pll_shift(pll_shift),
        .pll_shift_sel(pll_shift_sel),
        .pll_shift_ena(pll_shift_ena),
        .ddr_ck_hi(ddr_ck_hi),
        .ddr_ck_lo(ddr_ck_lo),
        .ddr_reset_n(ddr_reset_n),
        .ddr_cke(ddr_cke),
        .ddr_addr(ddr_addr),
        .ddr_ba(ddr_ba),
        .ddr_cas_n(ddr_cas_n),
        .ddr_cs_n(ddr_cs_n),
        .ddr_ras_n(ddr_ras_n),
        .ddr_we_n(ddr_we_n),
        .ddr_dqs_in_hi(ddr_dqs_in_hi),
        .ddr_dqs_in_lo(ddr_dqs_in_lo),
        .ddr_dq_in_hi(ddr_dq_in_hi),
        .ddr_dq_in_lo(ddr_dq_in_lo),
        .ddr_dqs_oe(ddr_dqs_oe),
        .ddr_dqs_oe_n(ddr_dqs_oe_n),
        .ddr_dq_oe(ddr_dq_oe),
        .ddr_dqs_out_hi(ddr_dqs_out_hi),
        .ddr_dqs_out_lo(ddr_dqs_out_lo),
        .ddr_dq_out_hi(ddr_dq_out_hi),
        .ddr_dq_out_lo(ddr_dq_out_lo),
        .ddr_dm_hi(ddr_dm_hi),
        .ddr_dm_lo(ddr_dm_lo),
        .ddr_odt(ddr_odt),
        .app_sr_req(1'b0),
        .app_sr_active(),
        .app_ref_req(1'b0),
        .app_ref_ack(),
        .app_zq_req(1'b0),
        .app_zq_ack(),
        .s_axi_awid(m_awid),
        .s_axi_awaddr(m_awaddr),
        .s_axi_awlen(m_awlen),
        .s_axi_awsize(m_awsize),
        .s_axi_awburst(m_awburst),
        .s_axi_awlock(m_awlock),
        .s_axi_awcache(m_awcache),
        .s_axi_awprot(m_awprot),
        .s_axi_awqos(m_awqos),
        .s_axi_awvalid(m_awvalid),
        .s_axi_awready(m_awready),
        .s_axi_wdata(m_wdata),
        .s_axi_wstrb(m_wstrb),
        .s_axi_wlast(m_wlast),
        .s_axi_wvalid(m_wvalid),
        .s_axi_wready(m_wready),
        .s_axi_bready(m_bready),
        .s_axi_bid(m_bid),
        .s_axi_bresp(m_bresp),
        .s_axi_bvalid(m_bvalid),
        .s_axi_arid(m_arid),
        .s_axi_araddr(m_araddr),
        .s_axi_arlen(m_arlen),
        .s_axi_arsize(m_arsize),
        .s_axi_arburst(m_arburst),
        .s_axi_arlock(m_arlock),
        .s_axi_arcache(m_arcache),
        .s_axi_arprot(m_arprot),
        .s_axi_arqos(m_arqos),
        .s_axi_arvalid(m_arvalid),
        .s_axi_arready(m_arready),
        .s_axi_rready(m_rready),
        .s_axi_rid(m_rid),
        .s_axi_rdata(m_rdata),
        .s_axi_rresp(m_rresp),
        .s_axi_rlast(m_rlast),
        .s_axi_rvalid(m_rvalid),
        .wrlvl_dq_check(),
        .rd_level_dqs_check(),
        .rdlvl_shift(),
        .wrlvl_shift(),
        .init_cur_state(),
        .idelay_ld(),
        .mpr_rdlvl_dly(),
        .ddr_debug_port(),
        .cal_done(ddr_cal_done));
endmodule
`default_nettype wire
