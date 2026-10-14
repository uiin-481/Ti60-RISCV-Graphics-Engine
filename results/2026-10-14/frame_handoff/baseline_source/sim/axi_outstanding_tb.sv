`timescale 1ns/1ps
`default_nettype none
module axi_outstanding_tb;
    localparam READ_PORTS=3;
    reg clk=0, rst_n=0;
    always #5 clk=~clk;
// 共用互连与行为内存布线；测试台给出clk、rst_n、LOAD_PROGRAM和READ_PORTS。
logic [1:0] awvalid, awready, wvalid, wready, wlast, bvalid, bready, awlock;
logic [31:0] awaddr [0:1];
logic [7:0] awid [0:1], awlen [0:1], bid [0:1];
logic [2:0] awsize [0:1], awprot [0:1];
logic [1:0] awburst [0:1], bresp [0:1];
logic [3:0] awcache [0:1], awqos [0:1];
logic [127:0] wdata [0:1];
logic [15:0] wstrb [0:1];
logic [READ_PORTS-1:0] arvalid, arready, arlock, rvalid, rready, rlast;
logic [31:0] araddr [0:READ_PORTS-1];
logic [7:0] arid [0:READ_PORTS-1], arlen [0:READ_PORTS-1], rid [0:READ_PORTS-1];
logic [2:0] arsize [0:READ_PORTS-1], arprot [0:READ_PORTS-1];
logic [1:0] arburst [0:READ_PORTS-1], rresp [0:READ_PORTS-1];
logic [3:0] arcache [0:READ_PORTS-1], arqos [0:READ_PORTS-1];
logic [127:0] rdata [0:READ_PORTS-1];
wire [READ_PORTS*8-1:0] packed_rid, packed_arid, packed_arlen;
wire [READ_PORTS*2-1:0] packed_rresp, packed_arburst;
wire [READ_PORTS*128-1:0] packed_rdata;
wire [READ_PORTS*32-1:0] packed_araddr;
wire [READ_PORTS*3-1:0] packed_arsize, packed_arprot;
wire [READ_PORTS*4-1:0] packed_arcache, packed_arqos;
for (genvar port_index=0;port_index<READ_PORTS;port_index++) begin : read_ports
    assign rid[port_index]=packed_rid[port_index*8 +: 8];
    assign rresp[port_index]=packed_rresp[port_index*2 +: 2];
    assign rdata[port_index]=packed_rdata[port_index*128 +: 128];
    assign packed_araddr[port_index*32 +: 32]=araddr[port_index];
    assign packed_arid[port_index*8 +: 8]=arid[port_index];
    assign packed_arlen[port_index*8 +: 8]=arlen[port_index];
    assign packed_arsize[port_index*3 +: 3]=arsize[port_index];
    assign packed_arburst[port_index*2 +: 2]=arburst[port_index];
    assign packed_arcache[port_index*4 +: 4]=arcache[port_index];
    assign packed_arqos[port_index*4 +: 4]=arqos[port_index];
    assign packed_arprot[port_index*3 +: 3]=arprot[port_index];
end
wire [15:0] packed_bid;
wire [3:0] packed_bresp;
assign {bid[1], bid[0]} = packed_bid;
assign {bresp[1], bresp[0]} = packed_bresp;
wire m_awvalid, m_awready, m_awlock, m_wvalid, m_wready, m_wlast, m_bvalid, m_bready;
wire [27:0] m_awaddr, m_araddr;
wire [3:0] m_awid, m_bid, m_arid, m_rid, m_awcache, m_awqos, m_arcache, m_arqos;
wire [7:0] m_awlen, m_arlen;
wire [2:0] m_awsize, m_awprot, m_arsize, m_arprot;
wire [1:0] m_awburst, m_bresp, m_arburst, m_rresp;
wire [127:0] m_wdata, m_rdata;
wire [15:0] m_wstrb;
wire m_arvalid, m_arready, m_arlock, m_rvalid, m_rready, m_rlast;
logic [1:0] inject_bresp = 0, inject_rresp = 0;
logic inject_bad_bid = 0, inject_bad_rid = 0;
logic pause_aw = 0, pause_w = 0, pause_ar = 0, pause_r = 0;

axi_ddr_shared #(.READ_PORTS(READ_PORTS)) shared_ddr (
    .display_urgent(1'b0),.priority_enable(1'b0),.batch_enable(1'b0),
    .batch_quota(8'd4),.display_quota(8'd2),.max_wait(16'd256),.read_level(),.write_level(),
    .clk(clk), .rst_n(rst_n),
    .s_awvalid(awvalid), .s_awready(awready), .s_awaddr({awaddr[1], awaddr[0]}),
    .s_awid({awid[1], awid[0]}), .s_awlen({awlen[1], awlen[0]}),
    .s_awsize({awsize[1], awsize[0]}), .s_awburst({awburst[1], awburst[0]}),
    .s_awlock(awlock), .s_awcache({awcache[1], awcache[0]}),
    .s_awqos({awqos[1], awqos[0]}), .s_awprot({awprot[1], awprot[0]}),
    .s_wvalid(wvalid), .s_wready(wready), .s_wlast(wlast),
    .s_wdata({wdata[1], wdata[0]}), .s_wstrb({wstrb[1], wstrb[0]}),
    .s_bvalid(bvalid), .s_bready(bready), .s_bid(packed_bid), .s_bresp(packed_bresp),
    .s_arvalid(arvalid), .s_arready(arready), .s_araddr(packed_araddr), .s_arid(packed_arid),
    .s_arlen(packed_arlen), .s_arsize(packed_arsize), .s_arburst(packed_arburst), .s_arlock(arlock),
    .s_arcache(packed_arcache), .s_arqos(packed_arqos), .s_arprot(packed_arprot),
    .s_rvalid(rvalid), .s_rready(rready), .s_rdata(packed_rdata), .s_rid(packed_rid),
    .s_rresp(packed_rresp), .s_rlast(rlast),
    .m_awvalid(m_awvalid), .m_awready(m_awready), .m_awaddr(m_awaddr),
    .m_awid(m_awid), .m_awlen(m_awlen), .m_awsize(m_awsize), .m_awburst(m_awburst),
    .m_awlock(m_awlock), .m_awcache(m_awcache), .m_awqos(m_awqos), .m_awprot(m_awprot),
    .m_wvalid(m_wvalid), .m_wready(m_wready), .m_wlast(m_wlast),
    .m_wdata(m_wdata), .m_wstrb(m_wstrb), .m_bvalid(m_bvalid), .m_bready(m_bready),
    .m_bid(m_bid), .m_bresp(m_bresp),
    .m_arvalid(m_arvalid), .m_arready(m_arready), .m_araddr(m_araddr),
    .m_arid(m_arid), .m_arlen(m_arlen), .m_arsize(m_arsize), .m_arburst(m_arburst),
    .m_arlock(m_arlock), .m_arcache(m_arcache), .m_arqos(m_arqos), .m_arprot(m_arprot),
    .m_rvalid(m_rvalid), .m_rready(m_rready), .m_rlast(m_rlast),
    .m_rdata(m_rdata), .m_rid(m_rid), .m_rresp(m_rresp)
);

    integer aw_count=0, w_count=0, b_count=0, ar_count=0, r_count=0;
    integer w_beat=0, r_beat=0;
    reg [27:0] write_addresses[0:31], read_addresses[0:31];
    reg allow_b=0, allow_r=0;
    reg done=0;
    assign m_awready=rst_n; assign m_arready=rst_n;
    assign m_wready=rst_n && w_count<aw_count;
    assign m_bvalid=rst_n && allow_b && b_count<w_count;
    assign m_bid=0; assign m_bresp=b_count==1 ? 2'b10 : 2'b0;
    assign m_rvalid=rst_n && allow_r && r_count<ar_count;
    assign m_rid=0; assign m_rresp=0; assign m_rlast=r_beat==1;
    wire [31:0] read_value={4'b0,read_addresses[r_count]}+r_beat;
    assign m_rdata={4{read_value}};
    always @(posedge clk) begin
        if(!rst_n) begin
            aw_count<=0; w_count<=0; b_count<=0; ar_count<=0; r_count<=0; w_beat<=0; r_beat<=0;
        end else begin
            if(m_awvalid && m_awready) begin
                if(m_awid || m_awlen!=1 || m_awsize!=4 || m_awaddr>='h10000000) $fatal(1,"bad downstream AW");
                write_addresses[aw_count]<=m_awaddr; aw_count<=aw_count+1;
            end
            if(m_arvalid && m_arready) begin
                if(m_arid || m_arlen!=1 || m_arsize!=4 || m_araddr>='h10000000) $fatal(1,"bad downstream AR");
                read_addresses[ar_count]<=m_araddr; ar_count<=ar_count+1;
            end
            if(m_wvalid && m_wready) begin
                if(m_wdata!=={4{32'h1000+((write_addresses[w_count]-'h1000)/32)*2+w_beat}} ||
                   m_wstrb!==16'hffff || m_wlast!==(w_beat==1)) $fatal(1,"write ordering/data/last lost");
                if(w_beat==1) begin w_beat<=0; w_count<=w_count+1; end else w_beat<=w_beat+1;
            end
            if(m_bvalid && m_bready) b_count<=b_count+1;
            if(m_rvalid && m_rready) begin
                if(r_beat==1) begin r_beat<=0; r_count<=r_count+1; end else r_beat<=r_beat+1;
            end
        end
    end
    task automatic send_aw(input integer p,input reg[31:0] address,input reg[7:0] id);
        @(negedge clk); awaddr[p]=address; awid[p]=id; awvalid[p]=1;
        do @(posedge clk); while(!awready[p]);
        @(negedge clk); awvalid[p]=0;
    endtask
    task automatic send_ar(input integer p,input reg[31:0] address,input reg[7:0] id);
        @(negedge clk); araddr[p]=address; arid[p]=id; arvalid[p]=1;
        do @(posedge clk); while(!arready[p]);
        @(negedge clk); arvalid[p]=0;
    endtask
    task automatic send_data(input integer p,input integer index,input bit wrong_last=0);
        for(integer beat=0;beat<2;beat++) begin
            @(negedge clk); wdata[p]={4{32'h1000+index*2+beat}};
            wlast[p]=(beat==1)^wrong_last; wstrb[p]='1; wvalid[p]=1;
            do @(posedge clk); while(!wready[p]);
            @(negedge clk); wvalid[p]=0;
        end
    endtask
    task automatic receive_b(input integer p,input reg[7:0] id,input reg[1:0] response);
        wait(bvalid[p]); repeat(3) @(negedge clk);
        if(bid[p]!==id || bresp[p]!==response) $fatal(1,"buffered B id/response");
        bready[p]=1; @(posedge clk); @(negedge clk); bready[p]=0;
    endtask
    task automatic receive_r(input integer p,input reg[31:0] address,input reg[7:0] id,input bit error_expected=0);
        for(integer beat=0;beat<2;beat++) begin
            wait(rvalid[p]); repeat(3) @(negedge clk);
            if(rid[p]!==id || rresp[p]!==(error_expected ? 2'b11 : 2'b0) || rlast[p]!==(beat==1) ||
               rdata[p]!==(error_expected ? 128'b0 : {4{address+beat}})) $fatal(1,"queued R data/id/response");
            rready[p]=1; @(posedge clk); @(negedge clk); rready[p]=0;
        end
    endtask
    initial begin
        awvalid=0; wvalid=0; wlast=0; bready=0; awlock=0; arvalid=0; arlock=0; rready=0;
        for(integer p=0;p<2;p++) begin
            awaddr[p]=0; awid[p]=0; awlen[p]=1; awsize[p]=4; awburst[p]=1;
            awcache[p]=0; awqos[p]=0; awprot[p]=0; wdata[p]=0; wstrb[p]=0;
        end
        for(integer p=0;p<3;p++) begin
            araddr[p]=0; arid[p]=0; arlen[p]=1; arsize[p]=4; arburst[p]=1;
            arcache[p]=0; arqos[p]=0; arprot[p]=0;
        end
        repeat(4) @(negedge clk); rst_n=1;
        // All four physical addresses must be accepted before any data/response.
        for(integer q=0;q<4;q++) send_aw(q%2,'h1000+q*32,8'h91+q);
        for(integer q=0;q<4;q++) send_ar(q%3,'h5000+q*32,8'he1+q);
        repeat(4) @(negedge clk);
        if(aw_count!=4 || ar_count!=4 || w_count || r_count) $fatal(1,"four physical outstanding requests absent");
        awvalid[0]=1; awaddr[0]='h1080; arvalid[2]=1; araddr[2]='h5080;
        repeat(8) begin @(negedge clk); if(awready || arready) $fatal(1,"queue accepted fifth request without credit"); end
        awvalid=0; arvalid=0;
        for(integer q=0;q<4;q++) send_data(q%2,q,q==3);
        allow_b=1; allow_r=1;
        wait(b_count==4); repeat(4) @(negedge clk);
        if(r_count || !bvalid[0] || awready) $fatal(1,"B capture did not isolate upstream backpressure");
        for(integer q=0;q<4;q++) receive_b(q%2,8'h91+q,(q==1 || q==3) ? 2 : 0);
        for(integer q=0;q<4;q++) receive_r(q%3,'h5000+q*32,8'he1+q);
        // Ring reuse and a rejected request in front of a valid DDR response.
        send_aw(0,'h10001000,8'h5e); send_aw(1,'h1080,8'h5f);
        send_data(0,99); send_data(1,4);
        receive_b(0,8'h5e,3); receive_b(1,8'h5f,0);
        send_ar(1,'h10005000,8'h7e); send_ar(2,'h5080,8'h7f);
        receive_r(1,0,8'h7e,1); receive_r(2,'h5080,8'h7f);
        if(aw_count!=5 || ar_count!=5 || b_count!=5 || r_count!=5) $fatal(1,"rejected request leaked or valid response lost");
        allow_r=0;
        for(integer q=0;q<4;q++) send_ar(q%3,'h6000+q*32,8'ha0+q);
        repeat(4) @(negedge clk); rst_n=0;
        repeat(4) @(negedge clk);
        if(m_awvalid || m_arvalid || m_wvalid || bvalid || rvalid) $fatal(1,"reset did not flush queued work");
        rst_n=1; allow_r=1;
        send_ar(2,'h7000,8'hfa); receive_r(2,'h7000,8'hfa);
        $display("OUTSTANDING_PASS depth=4 read_ports=3 write_ports=2 B_buffered=4 credit/full/reuse/errors/reset");
        done=1; $finish;
    end
    initial begin #100000; $fatal(1,"outstanding timeout"); end
endmodule
`default_nettype wire
