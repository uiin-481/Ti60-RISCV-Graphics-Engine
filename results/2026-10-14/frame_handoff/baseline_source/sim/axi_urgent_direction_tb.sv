`timescale 1ns/1ps
module axi_urgent_direction_tb;
    localparam READ_PORTS=3, LOAD_PROGRAM=0;
    reg clk=0, rst_n=0;
    always #5 clk=~clk;
    `include "axi_shared_bus.svh"
    integer writes=0, reads=0, cycles;
    always @(posedge clk) if(rst_n) begin
        if(bvalid[0] && bready[0]) begin
            if(bresp[0]!=0 || bid[0]!=8'h41) $fatal(1,"write response changed");
            writes=writes+1;
        end
        if(rvalid[2] && rready[2]) begin
            if(rresp[2]!=0 || rid[2]!=8'h23 || !rlast[2])
                $fatal(1,"display response changed");
            reads=reads+1;
        end
    end
    initial begin
        awvalid=0; wvalid=0; wlast=3; bready=3; awlock=0;
        arvalid=0; arlock=0; rready=7;
        for(integer p=0;p<2;p=p+1) begin
            awaddr[p]=32'h2000; awid[p]=8'h41; awlen[p]=0;
            awsize[p]=4; awburst[p]=1; awcache[p]=0; awqos[p]=0; awprot[p]=0;
            wdata[p]=128'h1234; wstrb[p]=16'hffff;
        end
        for(integer p=0;p<3;p=p+1) begin
            araddr[p]=32'h3000; arid[p]=8'h23; arlen[p]=0;
            arsize[p]=4; arburst[p]=1; arcache[p]=0; arqos[p]=0; arprot[p]=0;
        end
        pause_aw=1; pause_r=1;
        repeat(4) @(negedge clk);
        rst_n=1; priority_enable=1; batch_enable=1; awvalid=1; wvalid=1;
        @(posedge clk); while(!awready[0]) @(posedge clk);
        @(negedge clk); awvalid=0;
        wait(m_awvalid);
        @(negedge clk);
        // The write turn has an AW already held by DDR backpressure. An urgent
        // display read must bypass that turn without withdrawing the held AW.
        display_urgent=1; arvalid=4;
        @(posedge clk); while(!arready[2]) @(posedge clk);
        @(negedge clk); arvalid=0;
        cycles=0;
        while(!(m_arvalid && m_arready)) begin
            if(!m_awvalid || m_awaddr!=28'h2000) $fatal(1,"held AW withdrawn");
            if(cycles>=4) $fatal(1,"urgent read blocked by write direction");
            cycles=cycles+1;
            @(negedge clk);
        end
        @(posedge clk);
        @(negedge clk); pause_aw=0;
        wait(writes==1);
        @(negedge clk); awvalid=1; awaddr[0]=32'h2010;
        @(posedge clk); while(!awready[0]) @(posedge clk);
        @(negedge clk); awvalid=0;
        // AR has handshaken but display data has not returned. New writes
        // must remain paused while the already accepted write has drained.
        repeat(4) begin
            @(negedge clk);
            if(m_awvalid) $fatal(1,"new write issued before urgent read completed");
        end
        pause_r=0;
        wait(reads==1);
        // The scan line may still need another burst after this response.
        // Keep the urgent turn through the CDC handoff gap between bursts.
        repeat(4) begin
            @(negedge clk);
            if(m_awvalid) $fatal(1,"new write issued in urgent prefetch gap");
        end
        display_urgent=0;
        wait(writes==2);
        @(negedge clk); wvalid=0; display_urgent=0;
        $display("URGENT_DIRECTION_PASS read_delay=%0d writes=%0d reads=%0d",cycles,writes,reads);
        $finish;
    end
    initial begin #200000; $fatal(1,"urgent direction timeout"); end
endmodule
