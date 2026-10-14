`timescale 1ns/1ps
module blend_rgb565_tb;
    reg [15:0] src, dst;
    reg [7:0] alpha;
    wire [15:0] pixel;
    reg clk=0;
    always #0.5 clk=~clk;
    wire [15:0] pipeline_pixel;
    reg [15:0] expected;
    reg done=0;
    integer checks=0, r, g, b;
    blend_rgb565 dut(.src(src),.dst(dst),.alpha(alpha),.pixel(pixel));
    blend_rgb565_pipeline pipeline(.clk(clk),.enable(1'b1),.src(src),.dst(dst),.alpha(alpha),.pixel(pipeline_pixel));
    initial begin
        // 直接用数学定义作判据，验证优化后的除255；穷举所有6位分量组合。
        // 同时覆盖所有5位R/B组合及全部256个Alpha，不依赖随机碰中舍入边界。
        for (integer a=0;a<256;a++)
            for (integer s=0;s<64;s++)
                for (integer d=0;d<64;d++) begin
                    src={(s[4:0]),s[5:0],(5'd31-s[4:0])};
                    dst={(d[4:0]),d[5:0],(5'd31-d[4:0])};
                    alpha=a;
                    r=((s%32)*a+(d%32)*(255-a)+127)/255;
                    g=(s*a+d*(255-a)+127)/255;
                    b=((31-s%32)*a+(31-d%32)*(255-a)+127)/255;
                    expected={r[4:0],g[5:0],b[4:0]};
                    #1;
                    if (pixel!==expected) $fatal(1,"RGB565舍入错误 src=%x dst=%x alpha=%0d got=%x expected=%x",src,dst,a,pixel,expected);
                    if (pipeline_pixel!==expected) $fatal(1,"RGB565流水舍入错误 src=%x dst=%x alpha=%0d got=%x expected=%x",src,dst,a,pipeline_pixel,expected);
                    checks++;
                end
        $display("BLEND_MATH_PASS checks=%0d",checks);
        done=1; $finish;
    end
endmodule
