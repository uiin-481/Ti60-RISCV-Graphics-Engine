`default_nettype none
// DDR先释放复位并完成校准，再启动CPU；运行期复位会同时清除DDR在途事务。
// HOLD_CYCLES=300000沿用参考板的300000个100MHz周期（3ms）。
module system_reset #(parameter HOLD_CYCLES=300000) (
    input wire clk, async_reset, cal_done, cpu_reset, memory_reset,
    output wire ddr_reset_n, soc_async_reset, fabric_reset_n
);
    localparam HOLD=0, CALIBRATE=1, START_CPU=2, RUN=3;
    localparam COUNT_BITS=HOLD_CYCLES>1 ? $clog2(HOLD_CYCLES) : 1;
    reg [1:0] state;
    reg [COUNT_BITS-1:0] count;
    reg [1:0] reset_release;
    reg [1:0] calibration;
    // 外部复位/PLL失锁立即生效；解除必须经过两个clk边沿。
    always @(posedge clk or posedge async_reset)
        if (async_reset) reset_release<=0;
        else reset_release<={reset_release[0],1'b1};
    always @(posedge clk or posedge async_reset) begin
        if (async_reset) begin
            state<=HOLD; count<=0; calibration<=0;
        end else if (!reset_release[1]) begin
            state<=HOLD; count<=0; calibration<=0;
        end else begin
            calibration<=ddr_reset_n ? {calibration[0],cal_done} : 2'b00;
            case (state)
                HOLD: begin
                    if (count==HOLD_CYCLES-1) begin
                        count<=0; state<=CALIBRATE;
                    end else count<=count+1'b1;
                end
                CALIBRATE: if (calibration[1]) state<=START_CPU;
                START_CPU: begin
                    if (!calibration[1]) state<=HOLD;
                    else if (!cpu_reset && !memory_reset) state<=RUN;
                end
                RUN: if (!calibration[1] || cpu_reset || memory_reset) state<=HOLD;
                default: begin state<=HOLD; count<=0; end
            endcase
        end
    end
    assign ddr_reset_n=!async_reset && reset_release[1] && state!=HOLD;
    assign soc_async_reset=async_reset || !reset_release[1] || state<START_CPU;
    assign fabric_reset_n=!soc_async_reset && state==RUN && calibration[1] &&
                          !cpu_reset && !memory_reset;
endmodule
`default_nettype wire
