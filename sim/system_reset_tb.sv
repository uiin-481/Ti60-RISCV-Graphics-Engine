`timescale 1ns/1ps
`default_nettype none
// 验证启动边界与运行期联动复位；不复测绘图数据通路。
module system_reset_tb;
    reg clk=0, async_reset=1, cal_done=0, cpu_reset=1, memory_reset=1;
    always #5 clk=~clk;
    wire ddr_reset_n,soc_async_reset,fabric_reset_n;
    reg done=0;
    integer checks=0;
    system_reset #(.HOLD_CYCLES(4)) dut (.*);
    task check(input bit condition,input string reason);
        checks++;
        if (!condition) $fatal(1,"%s",reason);
    endtask
    task tick;
        @(posedge clk); #1;
    endtask
    task startup;
        // DDR的控制器必须先退出复位；即使CPU复位尚在，不得形成校准死锁。
        wait(ddr_reset_n); @(negedge clk);
        repeat(12) begin
            tick(); check(soc_async_reset && !fabric_reset_n,"未校准就启动CPU");
        end
        @(negedge clk); cal_done=1;
        wait(!soc_async_reset); #1;
        check(ddr_reset_n && !fabric_reset_n,"未等待CPU内部复位结束");
        @(negedge clk); cpu_reset=0;
        repeat(3) begin tick(); check(!fabric_reset_n,"内存域仍复位时启动总线"); end
        @(negedge clk); memory_reset=0;
        tick(); check(fabric_reset_n && ddr_reset_n,"启动未完成");
    endtask
    initial begin
        #2; check(!ddr_reset_n && soc_async_reset && !fabric_reset_n,"外部复位未立即生效");
        #10 async_reset=0;
        repeat(5) begin tick(); check(!ddr_reset_n,"DDR复位保持时间不足"); end
        startup();
        // CPU/JTAG reset status crosses two core-clock FFs before bus shutdown.
        @(negedge clk); cpu_reset=1; #1;
        repeat(2) tick(); check(!fabric_reset_n,"CPU复位同步后仍开放总线");
        tick(); check(!ddr_reset_n && soc_async_reset,"CPU复位未传播到DDR");
        cal_done=0; memory_reset=1;
        startup();
        // 内存域复位必须有相同语义。
        @(negedge clk); memory_reset=1; #1;
        check(!fabric_reset_n,"内存复位后仍开放总线");
        tick(); check(!ddr_reset_n && soc_async_reset,"内存复位未传播到DDR");
        cpu_reset=1; cal_done=0;
        startup();
        @(negedge clk); cal_done=0;
        repeat(3) tick();
        check(!ddr_reset_n && soc_async_reset && !fabric_reset_n,"校准丢失未联动复位");
        cpu_reset=1; memory_reset=1;
        startup();
        // PLL失锁等异步复位不允许等到下一时钟沿才关闭总线。
        #2 async_reset=1; #1;
        check(!ddr_reset_n && soc_async_reset && !fabric_reset_n,"异步复位未关闭运行系统");
        $display("SYSTEM_RESET_PASS checks=%0d",checks);
        done=1; $finish;
    end
    initial #10000 $fatal(1,"启动/复位检查超时");
endmodule
`default_nettype wire
