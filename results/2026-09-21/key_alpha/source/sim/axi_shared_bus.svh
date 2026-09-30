// 两个测试台共用完全相同的互连和单从端布线；clk、rst_n、LOAD_PROGRAM由测试台给出。
logic [1:0] awvalid, awready, wvalid, wready, wlast, bvalid, bready, awlock;
logic [31:0] awaddr [0:1];
logic [7:0] awid [0:1], awlen [0:1], bid [0:1];
logic [2:0] awsize [0:1], awprot [0:1];
logic [1:0] awburst [0:1], bresp [0:1];
logic [3:0] awcache [0:1], awqos [0:1];
logic [127:0] wdata [0:1];
logic [15:0] wstrb [0:1];
logic [1:0] arvalid, arready, arlock, rvalid, rready, rlast;
logic [31:0] araddr [0:1];
logic [7:0] arid [0:1], arlen [0:1], rid [0:1];
logic [2:0] arsize [0:1], arprot [0:1];
logic [1:0] arburst [0:1], rresp [0:1];
logic [3:0] arcache [0:1], arqos [0:1];
logic [127:0] rdata [0:1];
wire [15:0] packed_rid;
wire [3:0] packed_rresp;
wire [255:0] packed_rdata;
assign {rid[1],rid[0]}=packed_rid;
assign {rresp[1],rresp[0]}=packed_rresp;
assign {rdata[1],rdata[0]}=packed_rdata;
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

axi_ddr_shared shared_ddr (
    .clk(clk), .rst_n(rst_n),
    .s_awvalid(awvalid), .s_awready(awready), .s_awaddr({awaddr[1], awaddr[0]}),
    .s_awid({awid[1], awid[0]}), .s_awlen({awlen[1], awlen[0]}),
    .s_awsize({awsize[1], awsize[0]}), .s_awburst({awburst[1], awburst[0]}),
    .s_awlock(awlock), .s_awcache({awcache[1], awcache[0]}),
    .s_awqos({awqos[1], awqos[0]}), .s_awprot({awprot[1], awprot[0]}),
    .s_wvalid(wvalid), .s_wready(wready), .s_wlast(wlast),
    .s_wdata({wdata[1], wdata[0]}), .s_wstrb({wstrb[1], wstrb[0]}),
    .s_bvalid(bvalid), .s_bready(bready), .s_bid(packed_bid), .s_bresp(packed_bresp),
    .s_arvalid(arvalid), .s_arready(arready), .s_araddr({araddr[1],araddr[0]}), .s_arid({arid[1],arid[0]}),
    .s_arlen({arlen[1],arlen[0]}), .s_arsize({arsize[1],arsize[0]}), .s_arburst({arburst[1],arburst[0]}), .s_arlock(arlock),
    .s_arcache({arcache[1],arcache[0]}), .s_arqos({arqos[1],arqos[0]}), .s_arprot({arprot[1],arprot[0]}),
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
axi128_memory #(.LOAD_PROGRAM(LOAD_PROGRAM)) ram (
    .clk(clk), .rst_n(rst_n),
    .awvalid(m_awvalid), .awready(m_awready), .awaddr(m_awaddr),
    .awid(m_awid), .awlen(m_awlen), .awsize(m_awsize), .awburst(m_awburst),
    .awlock(m_awlock), .awcache(m_awcache), .awqos(m_awqos), .awprot(m_awprot),
    .wvalid(m_wvalid), .wready(m_wready), .wlast(m_wlast),
    .wdata(m_wdata), .wstrb(m_wstrb), .bvalid(m_bvalid), .bready(m_bready),
    .bid(m_bid), .bresp(m_bresp),
    .arvalid(m_arvalid), .arready(m_arready), .araddr(m_araddr),
    .arid(m_arid), .arlen(m_arlen), .arsize(m_arsize), .arburst(m_arburst),
    .arlock(m_arlock), .arcache(m_arcache), .arqos(m_arqos), .arprot(m_arprot),
    .rvalid(m_rvalid), .rready(m_rready), .rlast(m_rlast),
    .rdata(m_rdata), .rid(m_rid), .rresp(m_rresp),
    .inject_bresp(inject_bresp), .inject_rresp(inject_rresp),
    .inject_bad_bid(inject_bad_bid), .inject_bad_rid(inject_bad_rid),
    .pause_aw(pause_aw), .pause_w(pause_w), .pause_ar(pause_ar), .pause_r(pause_r)
);
