`timescale 1ns/1ps
module ddr_clock_bridge_tb;
    reg axi_clk=0,core_clk=0,axi_rstn=0,rstn=0;
    always #2.5 axi_clk=~axi_clk;
    always #5.137 core_clk=~core_clk;
    wire reset=!axi_rstn || !rstn;
    integer sent_cmd=0,sent_write=0,sent_read=0;
    integer got_cmd=0,got_write=0,got_read=0,axi_cycles=0,core_cycles=0,accepted_reads=0;
    integer command_stalls=0,write_stalls=0;
    wire ardy,wrdy,rv,ren,wen;
    wire [2:0] cmd;
    wire [27:0] addr;
    wire [127:0] wd,rd;
    wire [15:0] wm;
    wire wl,rl;
    wire command_valid=!reset && sent_cmd<2048;
    wire write_valid=!reset && sent_write<1024;
    wire read_valid=!reset && sent_read<accepted_reads;
    wire backend_ready=(core_cycles%257)>=80;
    wire backend_wrdy=(core_cycles%389)>=160;
    function automatic [127:0] value(input integer seq,input [31:0] kind);
        value={kind,32'(seq^32'h12345678),32'(~seq),32'(seq)};
    endfunction
    lb2_axi_clk #(.USER_DW(128),.USER_MW(16),.BANK_WIDTH(3),.COL_WIDTH(10),.RANK_WIDTH(1),.ROW_WIDTH(14)) dut (
        .axi_clk(axi_clk),.core_clk(core_clk),.axi_rstn(axi_rstn),.rstn(rstn),
        .axi_user_en(command_valid),.axi_user_cmd(3'(sent_cmd%2)),.axi_user_addr(28'(sent_cmd*16)),.axi_user_ready(ardy),
        .axi_user_wren(write_valid),.axi_user_wdata(value(sent_write,32'hfeed1234)),
        .axi_user_mask(16'(sent_write^16'h5a5a)),.axi_user_end(sent_write%16==15),.axi_user_wrdy(wrdy),
        .axi_user_rd_data(rd),.axi_user_rd_end(rl),.axi_user_rd_valid(rv),
        .lb_user_en(ren),.lb_user_cmd(cmd),.lb_user_addr(addr),.lb_user_ready(backend_ready),
        .lb_user_wren(wen),.lb_user_wdata(wd),.lb_user_mask(wm),.lb_user_end(wl),.lb_user_wrdy(backend_wrdy),
        .lb_user_rd_data(value(sent_read,32'hb00b1234)),.lb_user_rd_end(sent_read%16==15),.lb_user_rd_valid(read_valid));
    always @(posedge axi_clk or posedge reset) begin
        if(reset) begin sent_cmd<=0;sent_write<=0;got_read<=0;axi_cycles<=0;command_stalls<=0;write_stalls<=0;end
        else begin
            axi_cycles<=axi_cycles+1;
            if(command_valid && ardy) sent_cmd<=sent_cmd+1;
            if(write_valid && wrdy) sent_write<=sent_write+1;
            if(command_valid && !ardy) command_stalls<=command_stalls+1;
            if(write_valid && !wrdy) write_stalls<=write_stalls+1;
            if(rv) begin
                if(rd!==value(got_read,32'hb00b1234) || rl!==(got_read%16==15))
                    $fatal(1,"Return data lost or reordered at %0d",got_read);
                got_read<=got_read+1;
            end
        end
    end
    always @(posedge core_clk or posedge reset) begin
        if(reset) begin got_cmd<=0;got_write<=0;sent_read<=0;core_cycles<=0;accepted_reads<=0;end
        else begin
            core_cycles<=core_cycles+1;
            if(ren) begin
                if(!backend_ready || addr!==28'(got_cmd*16) || cmd!==3'(got_cmd%2))
                    $fatal(1,"Command lost/reordered at %0d",got_cmd);
                got_cmd<=got_cmd+1;
                if(cmd==1) accepted_reads<=accepted_reads+1;
            end
            if(wen) begin
                if(!backend_wrdy || wd!==value(got_write,32'hfeed1234) ||
                    wm!==16'(got_write^16'h5a5a) || wl!==(got_write%16==15))
                    $fatal(1,"Write payload lost/reordered at %0d",got_write);
                got_write<=got_write+1;
            end
            if(read_valid) sent_read<=sent_read+1;
        end
    end
    initial begin
        #47;rstn=1;#18;axi_rstn=1;
        #2000;axi_rstn=0;#37;axi_rstn=1; // Abort queued transfers from only the AXI-side reset.
        wait(got_cmd==2048 && got_write==1024 && got_read==1024);
        #200;
        if(sent_cmd!=2048 || sent_write!=1024 || sent_read!=1024 || command_stalls==0 || write_stalls==0)
            $fatal(1,"Did not exercise full queues and all three data paths");
        $display("DDR_CLOCK_BRIDGE_PASS commands=%0d writes=%0d reads=%0d command_stalls=%0d write_stalls=%0d partial_reset=pass",got_cmd,got_write,got_read,command_stalls,write_stalls);
        $finish;
    end
    initial begin #1000000;$fatal(1,"Timeout");end
endmodule
