`timescale 1ns/1ps
`default_nettype none
module ddr_async_tb #(parameter CORE_CLOCK_HZ=135000000);
    localparam COUNT=768;
    reg clk=0, ddr_clk=0, rst_n=0;
    reg traffic_enable=0;
    always #(500000000.0/CORE_CLOCK_HZ) clk=~clk;
    initial begin #1.37; forever #5 ddr_clk=~ddr_clk; end
    integer commands=0, writes=0, received=0, ddr_commands=0, ddr_writes=0, sent=0, ticks=0;
    integer command_stalls=0, write_stalls=0;
    wire cmd_ready, write_ready;
    wire cmd_valid=traffic_enable && commands<COUNT, write_valid=traffic_enable && writes<COUNT;
    wire lb_en, lb_wren, lb_end, rd_end, rd_valid;
    wire [2:0] lb_cmd;
    wire [27:0] lb_addr;
    wire [127:0] lb_data, rd_data;
    wire [15:0] lb_mask;
    // Fill the 16-command and 256-word payload input FIFOs, then wrap each
    // pointer repeatedly with three times the largest queue capacity.
    wire lb_ready=ticks>400 && ticks%4!=0, lb_write_ready=ticks>420 && ticks%5!=0;
    wire send_valid=traffic_enable && sent<COUNT && ticks>440 && ticks%3==0;
    function automatic [127:0] value(input integer i);
        for(integer lane=0;lane<4;lane++) value[lane*32+:32]=32'hcafe0000+i*13+lane;
    endfunction
    lb2_axi_clk #(.USER_DW(128),.USER_MW(16),.COL_WIDTH(10),.RANK_WIDTH(1),.ROW_WIDTH(14)) bridge (
        .axi_clk(clk),.core_clk(ddr_clk),.rstn(rst_n),.axi_rstn(rst_n),
        .axi_user_en(cmd_valid),.axi_user_cmd(3'(commands%2)),.axi_user_addr(28'(commands*16)),.axi_user_ready(cmd_ready),
        .axi_user_wren(write_valid),.axi_user_wdata(value(writes)),.axi_user_mask(16'(writes)^16'h9bdf),
        .axi_user_end(writes%8==7),.axi_user_wrdy(write_ready),
        .axi_user_rd_data(rd_data),.axi_user_rd_end(rd_end),.axi_user_rd_valid(rd_valid),
        .lb_user_en(lb_en),.lb_user_cmd(lb_cmd),.lb_user_addr(lb_addr),.lb_user_ready(lb_ready),
        .lb_user_wren(lb_wren),.lb_user_wdata(lb_data),.lb_user_mask(lb_mask),.lb_user_end(lb_end),.lb_user_wrdy(lb_write_ready),
        .lb_user_rd_data(value(sent)),.lb_user_rd_end(sent%8==7),.lb_user_rd_valid(send_valid));
    always @(posedge clk) begin
        if(!rst_n) begin commands<=0; writes<=0; received<=0; command_stalls<=0; write_stalls<=0; end
        else begin
            if(cmd_valid && cmd_ready) commands<=commands+1;
            if(write_valid && write_ready) writes<=writes+1;
            if(cmd_valid && !cmd_ready) command_stalls<=command_stalls+1;
            if(write_valid && !write_ready) write_stalls<=write_stalls+1;
            if(rd_valid) begin
                if(received>=COUNT || rd_data!==value(received) || rd_end!==(received%8==7))
                    $fatal(1,"asynchronous DDR read order/data/end failed at %0d",received);
                received<=received+1;
            end
        end
    end
    always @(posedge ddr_clk) begin
        if(!rst_n) begin ticks<=0; ddr_commands<=0; ddr_writes<=0; sent<=0; end
        else begin
            ticks<=ticks+1;
            if(lb_en && lb_ready) begin
                if(ddr_commands>=COUNT || lb_addr!==28'(ddr_commands*16) || lb_cmd!==3'(ddr_commands%2))
                    $fatal(1,"asynchronous DDR command order changed index=%0d addr=%x cmd=%x",ddr_commands,lb_addr,lb_cmd);
                ddr_commands<=ddr_commands+1;
            end
            if(lb_wren && lb_write_ready) begin
                if(ddr_writes>=COUNT || lb_data!==value(ddr_writes) || lb_mask!==(16'(ddr_writes)^16'h9bdf) || lb_end!==(ddr_writes%8==7))
                    $fatal(1,"asynchronous DDR write order/data/mask/end failed at %0d",ddr_writes);
                ddr_writes<=ddr_writes+1;
            end
            if(send_valid) sent<=sent+1;
        end
    end
    initial begin
        repeat(10) @(negedge clk); rst_n=1;
        repeat(16) @(negedge clk); traffic_enable=1;
        wait(command_stalls>10 && write_stalls>10); // Reset while both FIFOs are full.
        @(negedge clk); rst_n=0; traffic_enable=0;
        repeat(10) @(negedge clk); rst_n=1;
        repeat(16) @(negedge clk); traffic_enable=1;
        wait(ddr_commands==COUNT && ddr_writes==COUNT && received==COUNT);
        repeat(10) @(negedge clk);
        if(command_stalls==0 || write_stalls==0) $fatal(1,"DDR FIFO full backpressure not exercised");
        $display("DDR_ASYNC_PASS commands=%0d writes=%0d reads=%0d command_stalls=%0d write_stalls=%0d full/reset/wrap core_hz=%0d ddr_hz=100000000",ddr_commands,ddr_writes,received,command_stalls,write_stalls,CORE_CLOCK_HZ);
        $finish;
    end
    initial begin #1000000; $fatal(1,"asynchronous DDR bridge timeout"); end
endmodule
`default_nettype wire
