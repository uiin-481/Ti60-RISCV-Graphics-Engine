`timescale 1ns/1ps
module timing_check #(
    parameter HA=1280, HF=110, HS=40, HB=220, VA=720, VF=5, VS=5, VB=20, POL=1
) (output reg done=0);
    reg clk=0, rst_n=0;
    always #5 clk=~clk;
    wire [11:0] x,y;
    wire active,hs,vs,vblank,blank_start,frame_start;
    video_timing #(.H_ACTIVE(HA),.H_FRONT(HF),.H_SYNC(HS),.H_BACK(HB),
        .V_ACTIVE(VA),.V_FRONT(VF),.V_SYNC(VS),.V_BACK(VB),.H_POLARITY(POL),.V_POLARITY(POL))
    dut(.clk(clk),.rst_n(rst_n),.enable(1'b1),.pixel_ce(1'b1),.x(x),.y(y),
        .active(active),.hsync(hs),.vsync(vs),.vblank(vblank),.blank_start(blank_start),.frame_start(frame_start));
    integer pixels=0, clocks=0, sync_pixels=0, sync_rows=0, frames=0;
    initial begin #17; rst_n=1; end
    always @(negedge clk) if (rst_n && !done) begin
        if (frame_start) begin
            if (frames==1) begin
                if (clocks!=(HA+HF+HS+HB)*(VA+VF+VS+VB) || pixels!=HA*VA ||
                    sync_pixels!=HS*(VA+VF+VS+VB) || sync_rows!=VS)
                    $fatal(1,"视频模式计数错误 %0dx%0d",HA,VA);
                $display("TIMING_PASS mode=%0dx%0d pixels=%0d total=%0d",HA,VA,pixels,clocks);
                done=1;
            end
            frames++; clocks=0; pixels=0; sync_pixels=0; sync_rows=0;
        end
        if (frames && !done) begin
            clocks++;
            if (active) pixels++;
            if (hs==POL) sync_pixels++;
            if (x==0 && vs==POL) sync_rows++;
        end
    end
endmodule
module video_modes_tb;
    wire hd_done,vga_done;
    wire done=hd_done && vga_done;
    timing_check hd(.done(hd_done));
    timing_check #(.HA(640),.HF(16),.HS(96),.HB(48),.VA(480),.VF(10),.VS(2),.VB(33),.POL(0)) vga(.done(vga_done));
    initial begin wait(done); $finish; end
    initial begin #20000000; $fatal(1,"时序测试超时"); end
endmodule
