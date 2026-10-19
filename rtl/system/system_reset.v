`default_nettype none
// Held release bits avoid decoding a binary 01->10 state transition into an
// asynchronous DDR reset. A transient 00 decode can restart calibration even
// though cycle-level RTL simulation sees no pulse. Each phase only releases
// the next domain after its predecessor is ready; runtime faults restart all.
module system_reset #(parameter HOLD_CYCLES=300000) (
    input wire clk, async_reset, cal_done, cpu_reset, memory_reset,
    output reg ddr_reset_n,
    output wire soc_async_reset, fabric_reset_n
);
    localparam COUNT_BITS=HOLD_CYCLES>1 ? $clog2(HOLD_CYCLES) : 1;
    reg [COUNT_BITS-1:0] count;
    reg [1:0] reset_release;
    reg [1:0] calibration;
    reg soc_released, running;
    (* async_reg="true" *) reg [1:0] cpu_reset_sync;
    always @(posedge clk or posedge async_reset)
        if(async_reset) cpu_reset_sync<=2'b11;
        else cpu_reset_sync<={cpu_reset_sync[0],cpu_reset};
    // 外部复位/PLL失锁立即生效；解除必须经过两个clk边沿。
    always @(posedge clk or posedge async_reset)
        if (async_reset) reset_release<=0;
        else reset_release<={reset_release[0],1'b1};
    always @(posedge clk or posedge async_reset) begin
        if (async_reset) begin
            count<=0; calibration<=0;
            ddr_reset_n<=0; soc_released<=0; running<=0;
        end else if (!reset_release[1]) begin
            count<=0; calibration<=0;
            ddr_reset_n<=0; soc_released<=0; running<=0;
        end else begin
            calibration<=ddr_reset_n ? {calibration[0],cal_done} : 2'b00;
            if (!ddr_reset_n) begin
                if (count==HOLD_CYCLES-1) begin
                    count<=0; ddr_reset_n<=1;
                end else count<=count+1'b1;
            end else if (!soc_released) begin
                if (calibration[1]) soc_released<=1;
            end else if (!calibration[1] || (running && (cpu_reset_sync[1] || memory_reset))) begin
                count<=0; ddr_reset_n<=0; soc_released<=0; running<=0;
            end else if (!cpu_reset_sync[1] && !memory_reset) running<=1;
        end
    end
    assign soc_async_reset=async_reset || !soc_released;
    assign fabric_reset_n=!soc_async_reset && running && calibration[1] &&
                          !cpu_reset_sync[1] && !memory_reset;
endmodule
`default_nettype wire
