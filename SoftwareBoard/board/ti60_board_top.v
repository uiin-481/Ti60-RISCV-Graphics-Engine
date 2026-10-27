`default_nettype none
// Physical-interface wrapper. The peripheral XML supplies the PLLs, DDR IO
// registers and four 10:1 TMDS serializers; none are implemented in fabric.
module ti60_board_top (
    input wire clk_25m, core_clk, cpu_clk, ddr_core_clk, hdmi_ref_clk, clk_100m,
    input wire sdram_clk, rx_cal_clk, tx_cal_clk, tx_cal_clk_90edge,
    input wire pixel_clk, reset_n, pll_locked, user_pll_locked, pixel_pll_locked,
    output wire clock_pll_reset_n, ddr_pll_reset_n, pixel_pll_reset_n,
    input wire [9:0] hdmi_rx_d0_RX_DATA,hdmi_rx_d1_RX_DATA,hdmi_rx_d2_RX_DATA,
    input wire hdmi_rx_clk_RX_DATA,HDMI_5V_N,
    output wire HPD_N,hdmi_rx_clk_RX_ENA,hdmi_rx_clk_RX_DLY_INC,hdmi_rx_clk_RX_DLY_ENA,hdmi_rx_clk_RX_DLY_RST,
    output wire hdmi_rx_d0_RX_RST,hdmi_rx_d1_RX_RST,hdmi_rx_d2_RX_RST,
    output wire hdmi_rx_d0_RX_ENA,hdmi_rx_d1_RX_ENA,hdmi_rx_d2_RX_ENA,
    input wire [8:0] buttons_raw,
    input wire uart_rx, output wire uart_tx,
    input wire spi_d0_in, spi_d1_in,
    output wire spi_clk, spi_cs, spi_d0_out, spi_d1_out, spi_d0_oe, spi_d1_oe,
    input wire jtag_tck, jtag_tdi, jtag_enable, jtag_capture,
    input wire jtag_shift, jtag_update, jtag_reset, output wire jtag_tdo,
    output wire [9:0] tmds_data0_o, tmds_data1_o, tmds_data2_o, tmds_clk_o,
    output wire tmds_data0_oe, tmds_data1_oe, tmds_data2_oe, tmds_clk_oe,
    output wire tmds_data0_reset, tmds_data1_reset, tmds_data2_reset, tmds_clk_reset,
    output wire [2:0] pll_shift, output wire [4:0] pll_shift_sel,
    output wire pll_shift_ena, ddr_ck_hi, ddr_ck_lo, ddr_reset_n,
    output wire [0:0] ddr_cke, output wire [13:0] ddr_addr,
    output wire [2:0] ddr_ba, output wire ddr_cas_n,
    output wire [0:0] ddr_cs_n, output wire ddr_ras_n, ddr_we_n,
    input wire [1:0] ddr_dqs_in_hi, ddr_dqs_in_lo,
    input wire [15:0] ddr_dq_in_hi, ddr_dq_in_lo,
    output wire [1:0] ddr_dqs_oe, ddr_dqs_oe_n,
    output wire [15:0] ddr_dq_oe,
    output wire [1:0] ddr_dqs_out_hi, ddr_dqs_out_lo,
    output wire [15:0] ddr_dq_out_hi, ddr_dq_out_lo,
    output wire [1:0] ddr_dm_hi, ddr_dm_lo, output wire [0:0] ddr_odt
);
    `include "board_config.vh"
    wire decoder_de,decoder_hsync,decoder_vsync,decoder_pll_reset_n;
    wire [23:0] decoder_rgb;
    // 原厂解码器按 HDMI 视频保护带处理首个有效字符：加速板发送的 DVI 流没有保护带，
    // 首像素的 DE 被吞掉，DE 比数据晚一拍（实测首行 DE 1919、状态区整体错一像素）。
    // 数据与同步延迟两拍、DE 取本拍或上一拍再延迟一拍：DE 向行首扩展一拍，
    // 补回被当作保护带的首像素，恢复 1920 像素且与数据对齐。
    reg rx_de,rx_hsync,rx_vsync,decoder_de_old,decoder_hsync_old,decoder_vsync_old;
    reg [23:0] rx_rgb,decoder_rgb_old;
    always @(posedge pixel_clk) begin
        decoder_de_old<=decoder_de;decoder_hsync_old<=decoder_hsync;
        decoder_vsync_old<=decoder_vsync;decoder_rgb_old<=decoder_rgb;
        rx_de<=decoder_de || decoder_de_old;
        rx_hsync<=decoder_hsync_old;rx_vsync<=decoder_vsync_old;rx_rgb<=decoder_rgb_old;
    end
    assign HPD_N=0;
    assign hdmi_rx_clk_RX_ENA=1;
    assign {hdmi_rx_d0_RX_ENA,hdmi_rx_d1_RX_ENA,hdmi_rx_d2_RX_ENA}=3'b111;
    assign {hdmi_rx_d0_RX_RST,hdmi_rx_d1_RX_RST,hdmi_rx_d2_RX_RST}=3'b000;
    dvi_decoder receiver (.pclk(pixel_clk),.bdata(~hdmi_rx_d0_RX_DATA),.gdata(~hdmi_rx_d1_RX_DATA),.rdata(~hdmi_rx_d2_RX_DATA),
        .pll_lock(pixel_pll_locked),.pll_rst_n(decoder_pll_reset_n),.de(decoder_de),.hsync(decoder_hsync),.vsync(decoder_vsync),
        .red(decoder_rgb[23:16]),.green(decoder_rgb[15:8]),.blue(decoder_rgb[7:0]),
        .DLY_INC(hdmi_rx_clk_RX_DLY_INC),.DLY_ENA(hdmi_rx_clk_RX_DLY_ENA),.DLY_RST(hdmi_rx_clk_RX_DLY_RST));
    wire [8:0] buttons=buttons_raw ^ BUTTON_ACTIVE_LOW;
    wire tmds_oe, tmds_reset;
    wire cpu_jtag_tdo;
    wire [9:0] startup_status;
    reg [15:0] core_heartbeat, ddr_heartbeat, pixel_heartbeat;
    always @(posedge core_clk or negedge reset_n)
        if (!reset_n) core_heartbeat<=0; else core_heartbeat<=core_heartbeat+1'b1;
    always @(posedge ddr_core_clk or negedge reset_n)
        if (!reset_n) ddr_heartbeat<=0; else ddr_heartbeat<=ddr_heartbeat+1'b1;
    always @(posedge pixel_clk or negedge reset_n)
        if (!reset_n) pixel_heartbeat<=0; else pixel_heartbeat<=pixel_heartbeat+1'b1;
    startup_jtag_status startup_monitor (
        .tck(jtag_tck),.tdi(jtag_tdi),.enable(jtag_enable),.capture(jtag_capture),.shift(jtag_shift),
        .cpu_tdo(cpu_jtag_tdo),.tdo(jtag_tdo),
        .status({pixel_heartbeat[15],ddr_heartbeat[15],core_heartbeat[15],startup_status}));
    // Source PLLs follow the external reset. The cascaded PLL remains in reset
    // until its reference PLL is locked; its lock never resets that source PLL.
    assign clock_pll_reset_n=reset_n;
    assign ddr_pll_reset_n=reset_n;
    assign pixel_pll_reset_n=reset_n && !HDMI_5V_N && decoder_pll_reset_n;
    assign {tmds_data0_oe,tmds_data1_oe,tmds_data2_oe,tmds_clk_oe}={4{tmds_oe}};
    assign {tmds_data0_reset,tmds_data1_reset,tmds_data2_reset,tmds_clk_reset}={4{tmds_reset}};
    ti60_graphics_top #(.SOFTWARE_BOARD(1),.CORE_CLOCK_HZ(CORE_CLOCK_HZ)) graphics (
        .rx_de(rx_de),.rx_hsync(rx_hsync),.rx_vsync(rx_vsync),.rx_rgb(rx_rgb),
        .core_clk(core_clk),.cpu_clk(cpu_clk),.ddr_clk(ddr_core_clk),.sdram_clk(sdram_clk),.rx_cal_clk(rx_cal_clk),
        .tx_cal_clk(tx_cal_clk),.tx_cal_clk_90edge(tx_cal_clk_90edge),
        .buttons(buttons),.reset_n(reset_n),.pll_locked(pll_locked),
        .user_pll_locked(user_pll_locked),.pixel_clk(pixel_clk),.pixel_pll_locked(pixel_pll_locked),
        .uart_rx(uart_rx),.uart_tx(uart_tx),.gpio_in(4'b0),.gpio_out(),.gpio_oe(),
        .spi_d0_in(spi_d0_in),.spi_d1_in(spi_d1_in),.spi_clk(spi_clk),.spi_cs(spi_cs),
        .spi_d0_out(spi_d0_out),.spi_d1_out(spi_d1_out),.spi_d0_oe(spi_d0_oe),.spi_d1_oe(spi_d1_oe),
        .jtag_tck(jtag_tck),.jtag_tdi(jtag_tdi),.jtag_enable(jtag_enable),.jtag_capture(jtag_capture),
        .jtag_shift(jtag_shift),.jtag_update(jtag_update),.jtag_reset(jtag_reset),.jtag_tdo(cpu_jtag_tdo),
        .tmds_data0_o(tmds_data0_o),.tmds_data1_o(tmds_data1_o),.tmds_data2_o(tmds_data2_o),
        .tmds_clk_o(tmds_clk_o),.tmds_tx_oe(tmds_oe),.tmds_tx_reset(tmds_reset),
        .pll_shift(pll_shift),.pll_shift_sel(pll_shift_sel),.pll_shift_ena(pll_shift_ena),
        .ddr_ck_hi(ddr_ck_hi),.ddr_ck_lo(ddr_ck_lo),.ddr_reset_n(ddr_reset_n),
        .ddr_cke(ddr_cke),.ddr_addr(ddr_addr),.ddr_ba(ddr_ba),.ddr_cas_n(ddr_cas_n),
        .ddr_cs_n(ddr_cs_n),.ddr_ras_n(ddr_ras_n),.ddr_we_n(ddr_we_n),
        .ddr_dqs_in_hi(ddr_dqs_in_hi),.ddr_dqs_in_lo(ddr_dqs_in_lo),
        .ddr_dq_in_hi(ddr_dq_in_hi),.ddr_dq_in_lo(ddr_dq_in_lo),
        .ddr_dqs_oe(ddr_dqs_oe),.ddr_dqs_oe_n(ddr_dqs_oe_n),.ddr_dq_oe(ddr_dq_oe),
        .ddr_dqs_out_hi(ddr_dqs_out_hi),.ddr_dqs_out_lo(ddr_dqs_out_lo),
        .ddr_dq_out_hi(ddr_dq_out_hi),.ddr_dq_out_lo(ddr_dq_out_lo),
        .ddr_dm_hi(ddr_dm_hi),.ddr_dm_lo(ddr_dm_lo),.ddr_odt(ddr_odt),
        .ddr_cal_done(),.system_ready(),.ddr_controller_reset_n(),.startup_status(startup_status),
        .de(),.hsync(),.vsync(),.rgb(),.px(),.py()
    );
endmodule
`default_nettype wire
