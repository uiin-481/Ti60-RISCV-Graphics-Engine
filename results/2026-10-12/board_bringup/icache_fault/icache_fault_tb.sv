`timescale 1ns/1ps
module icache_fault_tb;
reg clk=0; always #5 clk=~clk;
reg reset=1, fill_valid=0, rsp_valid=0, rsp_error=0, fetch_valid=0;
reg [31:0] address=0;
wire decode_error, cache_miss;
InstructionCache dut (    .io_flush('0),
    .io_cpu_prefetch_isValid('0),
    .io_cpu_prefetch_pc(address),
    .io_cpu_fetch_isValid(fetch_valid),
    .io_cpu_fetch_isStuck('0),
    .io_cpu_fetch_isRemoved('0),
    .io_cpu_fetch_pc(address),
    .io_cpu_fetch_mmuRsp_physicalAddress(address),
    .io_cpu_fetch_mmuRsp_isIoAccess('0),
    .io_cpu_fetch_mmuRsp_isPaging('0),
    .io_cpu_fetch_mmuRsp_allowRead(1'b1),
    .io_cpu_fetch_mmuRsp_allowWrite(1'b1),
    .io_cpu_fetch_mmuRsp_allowExecute(1'b1),
    .io_cpu_fetch_mmuRsp_exception('0),
    .io_cpu_fetch_mmuRsp_refilling('0),
    .io_cpu_fetch_mmuRsp_bypassTranslation(1'b1),
    .io_cpu_decode_isValid(fetch_valid),
    .io_cpu_decode_isStuck('0),
    .io_cpu_decode_pc(address),
    .io_cpu_decode_isUser('0),
    .io_cpu_fill_valid(fill_valid),
    .io_cpu_fill_payload(address),
    .io_mem_cmd_ready(1'b1),
    .io_mem_rsp_valid(rsp_valid),
    .io_mem_rsp_payload_data(32'h00000013),
    .io_mem_rsp_payload_error(rsp_error),
    .io_systemClk(clk),
    .systemCd_logic_outputReset(reset),
    .io_cpu_decode_error(decode_error),
    .io_cpu_decode_cacheMiss(cache_miss));
task fill(input [31:0] base, input integer fail_beat);
 integer i;
 begin
  @(negedge clk); address=base; fill_valid=1;
  @(negedge clk); fill_valid=0;
  repeat(3) @(negedge clk);
  for(i=0;i<16;i=i+1) begin
   rsp_valid=1; rsp_error=i==fail_beat;
   @(negedge clk);
  end
  rsp_valid=0; rsp_error=0;
  repeat(3) @(negedge clk);
 end
endtask
integer scenario, failing_beat;
initial begin
 for(scenario=0;scenario<3;scenario=scenario+1) begin
  reset=1; fetch_valid=0;
  repeat(3) @(negedge clk); reset=0;
  repeat(80) @(negedge clk);
  case(scenario) 0: failing_beat=0; 1: failing_beat=7; 2: failing_beat=15; endcase
  fill(32'h00000000,failing_beat);
  if(dut.ways_0_tags[0][1]!==1) $fatal(1,"Failed transaction was not reported");
  fetch_valid=1;
  repeat(8) @(negedge clk);
  if(cache_miss!==0 || decode_error!==1) $fatal(1,"Genuine fetch fault was hidden");
  fetch_valid=0;
  fill(32'h00001000,-1);
  fetch_valid=1;
  repeat(8) @(negedge clk);
  $display("HEALTHY_REFILL prior_error_beat=%0d cache_miss=%b decode_error=%b", failing_beat,cache_miss,decode_error);
  if(cache_miss!==0 || decode_error!==0) $fatal(1,"CACHE_ERROR_LEAK: earlier fault poisoned healthy instruction fetch");
 end
 $display("ICACHE_FAULT_ISOLATION_PASS");
 $finish;
end

initial begin #100000; $fatal(1,"timeout"); end
endmodule
