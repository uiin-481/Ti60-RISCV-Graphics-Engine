`default_nettype none
// 单时钟域扫描器。pixel_ce必须与clk同步；每个使能周期代表一个像素。
module video_timing #(
    parameter H_ACTIVE=1280, H_FRONT=110, H_SYNC=40, H_BACK=220,
    parameter V_ACTIVE=720, V_FRONT=5, V_SYNC=5, V_BACK=20,
    parameter H_POLARITY=1, V_POLARITY=1
) (
    input wire clk, rst_n, enable, pixel_ce,
    output reg [11:0] x, y,
    output wire active, hsync, vsync, vblank, blank_start, frame_start
);
    localparam H_TOTAL=H_ACTIVE+H_FRONT+H_SYNC+H_BACK;
    localparam V_TOTAL=V_ACTIVE+V_FRONT+V_SYNC+V_BACK;
    assign active=enable && x<H_ACTIVE && y<V_ACTIVE;
    assign vblank=y>=V_ACTIVE;
    assign blank_start=enable && pixel_ce && x==0 && y==V_ACTIVE;
    assign frame_start=enable && pixel_ce && x==0 && y==0;
    assign hsync=(x>=H_ACTIVE+H_FRONT && x<H_ACTIVE+H_FRONT+H_SYNC) ? H_POLARITY : !H_POLARITY;
    assign vsync=(y>=V_ACTIVE+V_FRONT && y<V_ACTIVE+V_FRONT+V_SYNC) ? V_POLARITY : !V_POLARITY;
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin x<=0; y<=V_ACTIVE; end
        else if (!enable) begin x<=0; y<=V_ACTIVE; end
        else if (pixel_ce) begin
            if (x==H_TOTAL-1) begin
                x<=0;
                y<=y==V_TOTAL-1 ? 12'd0 : y+1'b1;
            end else x<=x+1'b1;
        end
    end
endmodule
`default_nettype wire
