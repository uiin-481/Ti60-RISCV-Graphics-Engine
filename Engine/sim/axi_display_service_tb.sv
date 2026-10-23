`timescale 1ns/1ps
module axi_display_service_tb #(parameter EXPECT_STARVATION=0,OLDER_CPU=0);
    localparam READ_PORTS=3,LOAD_PROGRAM=0;
    reg clk=0,rst_n=0;
    always #5 clk=~clk;
    `define AXI_CUSTOM_MEMORY
    `include "axi_shared_bus.svh"
    `undef AXI_CUSTOM_MEMORY
    integer quiet=0,writes=0,reads=0,cpu_reads=0,cycles=0;
    reg hold_initial=OLDER_CPU,restart_quiet=0;
    reg write_active=0,response_pending=0;
    reg [1:0] read_head=0,read_tail=0;
    reg [2:0] read_count=0;
    reg [8:0] read_left[0:3];
    // DDR can accept later ARs while the oldest R response is delayed.
    assign m_awready=rst_n&&!write_active&&!response_pending;
    assign m_wready=rst_n&&write_active;
    assign m_bvalid=rst_n&&response_pending;
    assign m_bid=0;assign m_bresp=0;
    assign m_arready=rst_n&&read_count<4;
    assign m_rvalid=rst_n&&read_count!=0&&!pause_r;
    assign m_rid=0;assign m_rresp=0;assign m_rdata=0;
    assign m_rlast=read_left[read_head]==1;
    wire accept_ar=m_arvalid&&m_arready;
    wire finish_r=m_rvalid&&m_rready&&m_rlast;
    always @(posedge clk) begin
        if(!rst_n) begin write_active<=0;response_pending<=0;read_head<=0;read_tail<=0;read_count<=0;end
        else begin
            if(m_awvalid&&m_awready) write_active<=1;
            if(m_bvalid&&m_bready) response_pending<=0;
            if(m_wvalid&&m_wready&&m_wlast) begin write_active<=0;response_pending<=1;end
            case({accept_ar,finish_r})
                2'b10:read_count<=read_count+1;
                2'b01:read_count<=read_count-1;
                default:;
            endcase
            if(accept_ar) begin read_left[read_tail]<={1'b0,m_arlen}+9'd1;read_tail<=read_tail+1'b1;end
            if(m_rvalid&&m_rready) read_left[read_head]<=read_left[read_head]-1'b1;
            if(finish_r) read_head<=read_head+1'b1;
        end
    end
    // A legal write-draining memory: continuous accepted writes defer R.
    // The interconnect must reserve service, not merely submit AR sooner.
    always @* pause_r=quiet<32 || hold_initial;
    always @(posedge clk) if(rst_n) begin
        if(restart_quiet || (m_awvalid&&m_awready)) quiet<=0;
        else if(quiet<255) quiet<=quiet+1;
        if(bvalid[0]&&bready[0]) writes<=writes+1;
        if(rvalid[0]&&rready[0]) cpu_reads<=cpu_reads+1;
        if(rvalid[2]&&rready[2]) begin
            if(rresp[2]!=0 || rid[2]!=8'h52 || rlast[2]!=(reads==119)) $fatal(1,"Display response corruption");
            reads<=reads+1;
        end
    end
    initial begin
        awvalid=0;wvalid=0;wlast=3;bready=3;awlock=0;
        arvalid=0;arlock=0;rready=7;
        for(integer p=0;p<2;p++) begin
            awaddr[p]=32'h2000;awid[p]=8'h41;awlen[p]=0;awsize[p]=4;
            awburst[p]=1;awcache[p]=0;awqos[p]=0;awprot[p]=0;
            wdata[p]=128'h1234;wstrb[p]=16'hffff;
        end
        for(integer p=0;p<3;p++) begin
            araddr[p]=32'h4000;arid[p]=8'h52;arlen[p]=p==2 ? 119 : 0;arsize[p]=4;
            arburst[p]=1;arcache[p]=0;arqos[p]=0;arprot[p]=0;
        end
        repeat(4) @(negedge clk);
        rst_n=1;priority_enable=1;batch_enable=1;awvalid=1;wvalid=1;
        wait(writes>=8);
        if(OLDER_CPU) begin
            @(negedge clk);arvalid=1;
            @(posedge clk);while(!arready[0]) @(posedge clk);
            @(negedge clk);arvalid=0;
            wait(m_arvalid&&m_arready);@(posedge clk);
        end
        @(negedge clk);display_urgent=1;arvalid=4;hold_initial=0;restart_quiet=1;
        @(posedge clk);while(!arready[2]) @(posedge clk);
        @(negedge clk);arvalid=0;restart_quiet=0;
        repeat(512) @(negedge clk);
        if(EXPECT_STARVATION) begin
            if(reads!=0 || writes<20) $fatal(1,"Old address-only priority did not reproduce starvation");
            $display("DISPLAY_STARVATION_REPRODUCED older_cpu=%0d writes=%0d read_beats=%0d",OLDER_CPU,writes,reads);
            awvalid=0;
            wait(reads==120);
        end else begin
            if(reads!=120 || writes<20 || cpu_reads!=OLDER_CPU) $fatal(1,"Display service or resumed writes failed older=%0d writes=%0d reads=%0d cpu_reads=%0d",OLDER_CPU,writes,reads,cpu_reads);
            $display("DISPLAY_SERVICE_PASS older_cpu=%0d writes=%0d read_beats=%0d",OLDER_CPU,writes,reads);
        end
        $finish;
    end
    initial begin #200000;$fatal(1,"Display service regression timeout");end
endmodule
