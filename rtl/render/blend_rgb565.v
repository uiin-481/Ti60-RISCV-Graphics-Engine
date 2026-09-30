`default_nettype none
// 在RGB565存储分量上混合；严格等于floor((s*a+d*(255-a)+127)/255)。
module blend_rgb565 (
    input wire [15:0] src, dst,
    input wire [7:0] alpha,
    output wire [15:0] pixel
);
    function [5:0] mix_component;
        input [5:0] s, d;
        input [7:0] a;
        reg [13:0] numerator;
        reg [14:0] quotient_scaled;
        begin
            numerator=s*a+d*(8'd255-a)+14'd127;
            // numerator不超过16192，以下移位形式在此范围与除255完全一致。
            quotient_scaled={1'b0,numerator}+15'd1+{9'b0,numerator[13:8]};
            mix_component=quotient_scaled[13:8];
        end
    endfunction
    wire [5:0] red=mix_component({1'b0,src[15:11]},{1'b0,dst[15:11]},alpha);
    wire [5:0] green=mix_component(src[10:5],dst[10:5],alpha);
    wire [5:0] blue=mix_component({1'b0,src[4:0]},{1'b0,dst[4:0]},alpha);
    assign pixel={red[4:0],green,blue[4:0]};
endmodule
`default_nettype wire
