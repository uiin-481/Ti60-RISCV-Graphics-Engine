`default_nettype none
// 复用板卡DVI编码器，经HDMI连接器输出视频（不含音频/数据岛）。
// 10位并行字交给Efinity高速IO串行器；该板P/N对调，沿用示例的四通道反相。
module hdmi_tx (
    input wire pixel_clk, rst_n, de, hsync, vsync,
    input wire [23:0] rgb,
    output wire [9:0] tmds_data0_o, tmds_data1_o, tmds_data2_o, tmds_clk_o,
    output wire tx_oe, tx_reset
);
    wire [9:0] blue, green, red, clock_word;
    dvi_encoder encoder (.pixelclk(pixel_clk),.rstin(!rst_n),
        .blue_din(rgb[7:0]),.green_din(rgb[15:8]),.red_din(rgb[23:16]),
        .hsync(hsync),.vsync(vsync),.de(de && rst_n),
        .tmds_data0(blue),.tmds_data1(green),.tmds_data2(red),.tmds_clk(clock_word));
    // 编码器内部有未复位的流水寄存器，复位解除后等三拍再开放串行器。
    reg [2:0] warmup;
    always @(posedge pixel_clk or negedge rst_n)
        if (!rst_n) warmup<=0;
        else warmup<={warmup[1:0],1'b1};
    assign tx_oe=rst_n && warmup[2];
    assign tx_reset=!tx_oe;
    assign tmds_data0_o=~blue;
    assign tmds_data1_o=~green;
    assign tmds_data2_o=~red;
    assign tmds_clk_o=~clock_word;
endmodule
`default_nettype wire
