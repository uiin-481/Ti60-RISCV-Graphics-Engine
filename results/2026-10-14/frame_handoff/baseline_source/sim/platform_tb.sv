`timescale 1ns/1ps
`include "platform_regs.vh"
module platform_tb;
    reg clk=0,rst_n=0,done=0;
    always #5 clk=~clk;
    reg [8:0] buttons=0;
    reg [15:0] paddr=0;
    reg psel=0,penable=0,pwrite=0;
    reg [31:0] pwdata=0,events=0;
    wire [31:0] prdata;
    wire pready,pslverr;
    reg [2:0] read_level=0,write_level=0;
    wire [1:0] schedule_control;
    wire [7:0] batch_quota,display_quota;
    wire [15:0] max_wait;
    // Exercise the same full APB address decode and local register mapping as
    // graphics_soc, including the high-address scratch RAM window.
    wire [15:0] bus_addr=paddr[15] ? paddr : paddr+16'h2000;
    wire platform_select,engine_select,display_select;
    wire [31:0] platform_data;
    wire platform_ready,platform_error;
    graphics_apb_decode decode(.paddr(bus_addr),.psel(psel),.penable(penable),
        .engine_select(engine_select),.display_select(display_select),.platform_select(platform_select),
        .engine_data(32'hbad00000),.display_data(32'hbad00001),.platform_data(platform_data),
        .engine_ready(1'b1),.display_ready(1'b1),.platform_ready(platform_ready),
        .engine_error(1'b0),.display_error(1'b0),.platform_error(platform_error),
        .prdata(prdata),.pready(pready),.pslverr(pslverr));
    platform_apb #(.DEBOUNCE_CYCLES(4)) dut(.clk(clk),.rst_n(rst_n),.buttons(buttons),
        .paddr(bus_addr[15] ? bus_addr : {4'b0,bus_addr[11:0]}),.psel(platform_select),
        .penable(penable),.pwrite(pwrite),.pwdata(pwdata),.prdata(platform_data),
        .pready(platform_ready),.pslverr(platform_error),.events(events),
        .read_level(read_level),.write_level(write_level),.schedule_control(schedule_control),
        .batch_quota(batch_quota),.display_quota(display_quota),.max_wait(max_wait));
    reg [31:0] value,stamp;
    integer checks=0;
    task automatic access(input bit wr,input [15:0] a,input [31:0] data,input bit bad=0);
        @(negedge clk); psel=1; penable=0; pwrite=wr; paddr=a; pwdata=data;
        @(negedge clk); penable=1;
        @(posedge clk); if(!pready || pslverr!==bad) $fatal(1,"APB error %x",a);
        value=prdata;
        @(negedge clk); psel=0;penable=0;pwrite=0;
    endtask
    task automatic expect_reg(input [15:0] a,input [31:0] expected);
        access(0,a,0); if(value!==expected) $fatal(1,"reg=%x got=%x expected=%x",a,value,expected);
        checks++;
    endtask
    task automatic capture;
        access(1,`PLATFORM_REG_INPUT_CAPTURE,1);
    endtask
    initial begin
        repeat(4) @(negedge clk); rst_n=1;
        buttons=1; repeat(2) @(negedge clk); buttons=0;
        repeat(10) @(negedge clk); capture();
        expect_reg(`PLATFORM_REG_HELD,0); expect_reg(`PLATFORM_REG_PRESSED,0);
        buttons=9'h101; repeat(10) @(negedge clk); capture();
        expect_reg(`PLATFORM_REG_HELD,'h101); expect_reg(`PLATFORM_REG_PRESSED,'h101);
        capture(); expect_reg(`PLATFORM_REG_PRESSED,0);
        buttons=0; repeat(10) @(negedge clk);
        buttons='h101; repeat(10) @(negedge clk); capture();
        expect_reg(`PLATFORM_REG_PRESSED,'h101); expect_reg(`PLATFORM_REG_RELEASED,'h101);
        capture(); expect_reg(`PLATFORM_REG_RELEASED,0);
        // A real debounced edge coincides with APB consumption of older edges.
        @(negedge clk); buttons='h103; psel=1;pwrite=1;paddr=`PLATFORM_REG_INPUT_CAPTURE;pwdata=1;
        wait(dut.rising[1]); @(negedge clk); penable=1;
        @(negedge clk); psel=0;penable=0;pwrite=0;
        expect_reg(`PLATFORM_REG_PRESSED,0);
        capture(); expect_reg(`PLATFORM_REG_PRESSED,2); expect_reg(`PLATFORM_REG_HELD,'h103);

        access(1,`PLATFORM_REG_PERF_CLEAR,1);
        @(negedge clk); events=32'h80000001; read_level=3;write_level=4;
        repeat(7) @(negedge clk); events=0;read_level=0;write_level=0;
        access(1,`PLATFORM_REG_PERF_SNAPSHOT,1);
        expect_reg('h100,7); expect_reg('h17c,7); expect_reg('h104,0);
        expect_reg(`PLATFORM_REG_QUEUE_PEAK,'h403);
        access(0,`PLATFORM_REG_TIME_LO,0); stamp=value;
        @(negedge clk); events=1; repeat(4) @(negedge clk); events=0;
        expect_reg('h100,7);
        access(1,`PLATFORM_REG_PERF_SNAPSHOT,1); expect_reg('h100,11);
        access(0,`PLATFORM_REG_TIME_LO,0); if(value<=stamp) $fatal(1,"clock snapshot stale");
        access(1,`PLATFORM_REG_PERF_CLEAR,1); expect_reg('h100,11);
        access(1,`PLATFORM_REG_PERF_SNAPSHOT,1); expect_reg('h100,0);
        access(1,`PLATFORM_REG_BATCH_QUOTA,0,1); expect_reg(`PLATFORM_REG_BATCH_QUOTA,4);
        access(1,`PLATFORM_REG_DISPLAY_QUOTA,3); expect_reg(`PLATFORM_REG_DISPLAY_QUOTA,3);
        access(1,`PLATFORM_REG_SCHEDULE,4,1); expect_reg(`PLATFORM_REG_SCHEDULE,3);
        access(0,'h101,0,1); access(1,`PLATFORM_REG_HELD,0,1);
        expect_reg(`PLATFORM_REG_SCRATCH_BYTES,20480);
        // Every word, both data polarities, first/last address and no aliasing
        // into platform registers. The RAM is read synchronously in APB setup.
        for(integer word_index=0;word_index<5120;word_index++)
            access(1,16'h8000+word_index*4,32'h13579bdf^(word_index*32'h10203));
        for(integer word_index=0;word_index<5120;word_index++) begin
            expect_reg(16'h8000+word_index*4,32'h13579bdf^(word_index*32'h10203));
            access(1,16'h8000+word_index*4,~(32'h13579bdf^(word_index*32'h10203)));
        end
        for(integer word_index=0;word_index<5120;word_index++)
            expect_reg(16'h8000+word_index*4,~(32'h13579bdf^(word_index*32'h10203)));
        access(1,16'h8001,0,1); access(1,16'hd000,0,1); access(0,16'hfffc,0,1);
        expect_reg(16'h8000,~32'h13579bdf);
        expect_reg(`PLATFORM_REG_SCHEDULE,3);
        $display("PLATFORM_PASS checks=%0d debounce/edges/capture/counters/scheduler/apb_decode/scratch_5120_words",checks);
        done=1; $finish;
    end
    initial begin #1000000; $fatal(1,"platform timeout"); end
endmodule
