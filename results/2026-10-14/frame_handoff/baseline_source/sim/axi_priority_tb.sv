`timescale 1ns/1ps
module axi_priority_tb;
    localparam READ_PORTS=3, LOAD_PROGRAM=0;
    reg clk=0, rst_n=0, done=0;
    always #5 clk=~clk;
    `include "axi_shared_bus.svh"
    integer grants[0:2], replies[0:2], age[0:2];
    integer total=0;
    always @(posedge clk) if(rst_n) begin
        for(integer p=0;p<3;p=p+1) begin
            if(arvalid[p] && arready[p]) begin
                grants[p]=grants[p]+1; total=total+1;
                for(integer q=0;q<3;q=q+1) age[q]=age[q]+1;
                age[p]=0;
            end
            // Bound in accepted grants, independent of memory backpressure.
            if(arvalid[p] && age[p]>8) $fatal(1,"reader %0d starved",p);
            if(rvalid[p] && rready[p]) begin
                if(!rlast[p] || rresp[p]!=0 || rid[p]!=p+1)
                    $fatal(1,"response routing failed on reader %0d",p);
                replies[p]=replies[p]+1;
            end
        end
    end
    initial begin
        awvalid=0; wvalid=0; wlast=0; bready=3; awlock=0;
        arvalid=0; arlock=0; rready=7;
        for(integer p=0;p<3;p=p+1) begin
            araddr[p]=32'h1000+p*16; arid[p]=p+1; arlen[p]=0;
            arsize[p]=4; arburst[p]=1; arcache[p]=0; arqos[p]=0; arprot[p]=0;
            grants[p]=0; replies[p]=0; age[p]=0;
        end
        repeat(4) @(negedge clk);
        rst_n=1; display_urgent=1; priority_enable=1; batch_enable=1; arvalid=7;
        wait(total>=120);
        @(negedge clk); arvalid=0;
        wait(replies[0]+replies[1]+replies[2]==total);
        if(grants[0]<15 || grants[1]<15 || grants[2]<60)
            $fatal(1,"fairness/priority not satisfied");
        $display("PRIORITY_PASS grants=%0d,%0d,%0d",grants[0],grants[1],grants[2]);
        done=1; $finish;
    end
    initial begin #2000000; $fatal(1,"priority timeout"); end
endmodule
