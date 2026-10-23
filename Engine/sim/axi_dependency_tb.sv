`timescale 1ns/1ps
module axi_dependency_tb;
    localparam READ_PORTS=3, LOAD_PROGRAM=0;
    reg clk=0, rst_n=0;
    always #5 clk=~clk;
    `include "axi_shared_bus.svh"
    integer writes=0, reads=0;
    always @(posedge clk) if(rst_n) begin
        if(bvalid[0] && bready[0]) writes<=writes+1;
        if(rvalid[2] && rready[2]) reads<=reads+1;
    end
    initial begin
        awvalid=0; wvalid=0; wlast=3; bready=3; awlock=0;
        arvalid=0; arlock=0; rready=4;
        for(integer p=0;p<2;p++) begin
            awaddr[p]=32'h2000; awid[p]=8'h41; awlen[p]=0;
            awsize[p]=4; awburst[p]=1; awcache[p]=0; awqos[p]=0; awprot[p]=0;
            wdata[p]=128'h1234; wstrb[p]=16'hffff;
        end
        for(integer p=0;p<3;p++) begin
            araddr[p]=32'h3000+p*16; arid[p]=8'h23; arlen[p]=0;
            arsize[p]=4; arburst[p]=1; arcache[p]=0; arqos[p]=0; arprot[p]=0;
        end
        repeat(4) @(negedge clk);
        rst_n=1; priority_enable=1; batch_enable=1; arvalid=1;
        @(posedge clk); while(!arready[0]) @(posedge clk);
        @(negedge clk); arvalid=0;
        wait(rvalid[0]);
        // A legal reader waits for a write to complete before accepting R.
        // Display demand must not prevent the write that releases this head.
        @(negedge clk); display_urgent=1; arvalid=4; awvalid=1; wvalid=1;
        fork
            begin
                @(posedge clk); while(!awready[0]) @(posedge clk);
                @(negedge clk); awvalid=0;
            end
            begin
                @(posedge clk); while(!arready[2]) @(posedge clk);
                @(negedge clk); arvalid=0;
            end
        join
        wait(writes==1);
        @(negedge clk); wvalid=0; rready=5;
        wait(reads==1);
        $display("DEPENDENCY_PASS write_unblocks_older_read_before_urgent_display");
        $finish;
    end
    initial begin #100000; $fatal(1,"urgent display prevented forward progress of an older read/write dependency"); end
endmodule
