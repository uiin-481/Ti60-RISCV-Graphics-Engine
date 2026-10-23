`timescale 1ns/1ps
module ddr_posted_write_tb;
reg clk=0,back_clk=0,rst_n=0;always #2.5 clk=~clk;always #5 back_clk=~back_clk;
reg av=0,wv=0,wl=0,arv=0;
reg [27:0] aa=0,ra=0;reg [7:0] al=0,rl=0;
wire awr,wr,bv,arr,rv,last;
wire [127:0] rd;wire [1:0] resp;
wire ce,we,wend;wire [2:0] cmd;wire [27:0] addr;
wire [127:0] wd;wire [15:0] mask;
reg [15:0] rp=0;integer clock_count=0,mc_period=1,writes=0,reads=0,acks=0,commands=0;
wire ready=cmd==1 || (clock_count%mc_period)==0;
always @(posedge back_clk) begin
 if(!rst_n) begin rp<=0;clock_count<=0;end
 else begin
  clock_count<=clock_count+1;
  rp<={rp[14:0],ce&&ready&&cmd==1};
  if(ce&&ready) begin commands<=commands+1;if(cmd==1) reads<=reads+1;else if(cmd==0) writes<=writes+1;else $display("CMD %x",cmd);end

 end
end
wire fce,fwe,fwend,fready,fwrdy,frv,frend;
wire [2:0] fcmd;wire [27:0] faddr;wire [15:0] fmask;wire [127:0] fwd,frd;
always @(posedge clk) if(rst_n && bv) acks<=acks+1;
lb2_axi_clk #(.USER_DW(128),.USER_MW(16),.BANK_WIDTH(3),.COL_WIDTH(10),.RANK_WIDTH(1),.ROW_WIDTH(14)) bridge (
 .axi_clk(clk),.core_clk(back_clk),.rstn(rst_n),.axi_rstn(rst_n),
 .axi_user_en(fce),.axi_user_cmd(fcmd),.axi_user_addr(faddr),.axi_user_ready(fready),
 .axi_user_wren(fwe),.axi_user_wdata(fwd),.axi_user_mask(fmask),.axi_user_end(fwend),.axi_user_wrdy(fwrdy),
 .axi_user_rd_data(frd),.axi_user_rd_end(frend),.axi_user_rd_valid(frv),
 .lb_user_en(ce),.lb_user_cmd(cmd),.lb_user_addr(addr),.lb_user_ready(ready),
 .lb_user_wren(we),.lb_user_wdata(wd),.lb_user_mask(mask),.lb_user_end(wend),.lb_user_wrdy(1'b1),
 .lb_user_rd_data(128'hf00d1234),.lb_user_rd_end(rp[15]),.lb_user_rd_valid(rp[15]));
axi4_bus_ctl #(.AXI_ID(4),.AXI_AW(28),.AXI_DW(128),.MC_AW(28),.MC_DW(128),.CK_RATIO(4),.BURST_MODE("8")) dut (
 .aclk(clk),.aresetn(rst_n),.s_axi_awid(4'b0),.s_axi_awaddr(aa),.s_axi_awlen(al),.s_axi_awsize(3'd4),.s_axi_awburst(2'd1),.s_axi_awlock(1'b0),.s_axi_awcache(4'b0),.s_axi_awprot(3'b0),.s_axi_awqos(4'b0),.s_axi_awvalid(av),.s_axi_awready(awr),
 .s_axi_wdata(128'h0123456789abcdef),.s_axi_wstrb(16'hffff),.s_axi_wlast(wl),.s_axi_wvalid(wv),.s_axi_wready(wr),.s_axi_bid(),.s_axi_bresp(),.s_axi_bvalid(bv),.s_axi_bready(1'b1),
 .s_axi_arid(4'b0),.s_axi_araddr(ra),.s_axi_arlen(rl),.s_axi_arsize(3'd4),.s_axi_arburst(2'd1),.s_axi_arlock(1'b0),.s_axi_arcache(4'b0),.s_axi_arprot(3'b0),.s_axi_arqos(4'b0),.s_axi_arvalid(arv),.s_axi_arready(arr),
 .s_axi_rid(),.s_axi_rdata(rd),.s_axi_rresp(resp),.s_axi_rlast(last),.s_axi_rvalid(rv),.s_axi_rready(1'b1),
 .mc_user_en(fce),.mc_user_cmd(fcmd),.mc_user_addr(faddr),.mc_user_ready(fready),.mc_user_wren(fwe),.mc_user_mask(fmask),.mc_user_wdata(fwd),.mc_user_end(fwend),.mc_user_wrdy(fwrdy),
 .mc_user_rd_valid(frv),.mc_user_rd_data(frd),.mc_user_rd_end(frend),.mc_user_ecc_err(1'b0),.mc_init_done(1'b1));
task read_burst(input integer beats);
 integer start,got;
 @(negedge clk);ra=beats<=48 ? 28'h202d00 : 28'h202000;rl=beats-1;arv=1;
 do @(posedge clk);while(!arr);
 @(negedge clk);arv=0;start=clock_count;got=0;
 while(got<beats) begin
  @(posedge clk);
  if(rv) begin
   if(rd!==128'hf00d1234 || resp!=0 || last!=(got==beats-1)) $fatal(1,"Read protocol got=%0d last=%0d resp=%0d",got,last,resp);
   got=got+1;
  end
  if(clock_count-start>20000) $fatal(1,"Read stalled period=%0d got=%0d MCreads=%0d MCwrites=%0d B=%0d",mc_period,got,reads,writes,acks);
 end
 $display("VENDOR_BRIDGE_READ beats=%0d period=%0d elapsed_cycles=%0d MCreads=%0d MCwrites=%0d B=%0d",beats,mc_period,clock_count-start,reads,writes,acks);
endtask
task write_burst(input integer row);
 @(negedge clk);aa=28'h400000+row*1920;al=1;av=1;
 do @(posedge clk);while(!awr);
 @(negedge clk);av=0;wv=1;wl=0;
 do @(posedge clk);while(!wr);
 @(negedge clk);wl=1;
 do @(posedge clk);while(!wr);
 @(negedge clk);wv=0;wl=0;
endtask
initial begin
 #100;rst_n=1;repeat(30) @(negedge clk);
 read_burst(48);read_burst(120);
 for(integer period=1;period<=16;period=period*4) begin
  mc_period=period;
  for(integer i=0;i<200;i=i+1) write_burst(i);
  $display("BEFORE_READ period=%0d MCwrites=%0d B=%0d",mc_period,writes,acks);
  read_burst(48);
 end
 $display("VENDOR_BRIDGE_DONE");$finish;
end
initial begin #2000000;$fatal(1,"Global timeout");end
endmodule
