`timescale 1ns/1ps
`default_nettype none
// 复制核心负载性能测试台：直接驱动copy_axi128，按实际画面的命令形态（32x32颜色键精灵、
// 宽幅地板复制、32x32半透明）统计每条命令周期数，并逐字节核对复制与颜色键结果。
// 内存模型读写握手按随机一半放行，近似100MHz控制器对200MHz核心每两周期一拍的带宽。
module copy_perf_tb #(parameter integer READ_LATENCY=40, READ_QUEUE=4);
    reg clk=0, rst_n=0;
    always #5 clk=~clk;
    localparam [31:0] SRC_BASE=32'h0010_0000, SRC_LIMIT=32'h0020_0000;
    localparam [31:0] DST_BASE=32'h0020_0000, DST_LIMIT=32'h0040_0000;
    localparam [31:0] SRC_STRIDE=2048, DST_STRIDE=1280;
    localparam [15:0] KEY=16'hf81f;
    reg cmd_valid=0, cmd_blend=0, cmd_use_key=0;
    reg [31:0] cmd_src=0, cmd_dst=0, cmd_width=0, cmd_height=0;
    reg [7:0] cmd_alpha=0;
    wire done; wire [31:0] result;
    wire pixel_half, pixel_re, pixel_re_b;
    wire [3:0] pixel_ra, pixel_ra_b;
    wire [7:0] pixel_we; wire [31:0] pixel_wa;
    wire [127:0] pixel_wd, pixel_rd, pixel_rd_b;
    wire [3:0] arid, awid, bid, rid; wire [27:0] araddr, awaddr;
    wire [7:0] arlen, awlen; wire [2:0] arsize, awsize; wire [1:0] arburst, awburst, rresp, bresp;
    wire arvalid, arready, rvalid, rlast, rready, awvalid, awready, wvalid, wlast, wready, bvalid, bready;
    wire [127:0] rdata, wdata; wire [15:0] wstrb;
    pixel_workspace pixels (.clk(clk), .half(pixel_half), .read_enable(pixel_re), .read_address(pixel_ra),
        .read_enable_b(pixel_re_b), .read_address_b(pixel_ra_b), .write_enable(pixel_we),
        .write_address(pixel_wa), .write_data(pixel_wd), .read_data(pixel_rd), .read_data_b(pixel_rd_b));
    copy_axi128 dut (.clk(clk), .rst_n(rst_n), .cmd_valid(cmd_valid),
        .cmd_src(cmd_src), .cmd_dst(cmd_dst), .cmd_width(cmd_width), .cmd_height(cmd_height),
        .cmd_src_stride(SRC_STRIDE), .cmd_dst_stride(DST_STRIDE),
        .src_window_base(SRC_BASE), .src_window_limit(SRC_LIMIT), .dst_window_base(DST_BASE), .dst_window_limit(DST_LIMIT),
        .cmd_reverse(1'b0), .cmd_blend(cmd_blend), .cmd_use_key(cmd_use_key), .cmd_alpha(cmd_alpha), .cmd_key(KEY),
        .done(done), .result(result), .pixel_half(pixel_half),
        .pixel_read_enable(pixel_re), .pixel_read_address(pixel_ra),
        .pixel_read_enable_b(pixel_re_b), .pixel_read_address_b(pixel_ra_b),
        .pixel_write_enable(pixel_we), .pixel_write_address(pixel_wa),
        .pixel_write_data(pixel_wd), .pixel_read_data(pixel_rd), .pixel_read_data_b(pixel_rd_b),
        .m_axi_arid(arid), .m_axi_araddr(araddr), .m_axi_arlen(arlen), .m_axi_arsize(arsize),
        .m_axi_arburst(arburst), .m_axi_arvalid(arvalid), .m_axi_arready(arready), .m_axi_rdata(rdata),
        .m_axi_rid(rid), .m_axi_rresp(rresp), .m_axi_rvalid(rvalid), .m_axi_rlast(rlast), .m_axi_rready(rready),
        .m_axi_awid(awid), .m_axi_awaddr(awaddr), .m_axi_awlen(awlen), .m_axi_awsize(awsize),
        .m_axi_awburst(awburst), .m_axi_awvalid(awvalid), .m_axi_awready(awready), .m_axi_wdata(wdata),
        .m_axi_wstrb(wstrb), .m_axi_wvalid(wvalid), .m_axi_wlast(wlast), .m_axi_wready(wready),
        .m_axi_bid(bid), .m_axi_bresp(bresp), .m_axi_bvalid(bvalid), .m_axi_bready(bready));
    axi128_memory #(.READ_STEP_BYTES(16), .READ_LATENCY(READ_LATENCY), .WRITE_LATENCY(30), .READ_QUEUE(READ_QUEUE)) ram (
        .clk(clk), .rst_n(rst_n),
        .awvalid(awvalid), .awready(awready), .awaddr(awaddr), .awid(awid), .awlen(awlen), .awsize(awsize),
        .awburst(awburst), .awlock(1'b0), .awcache(4'b0), .awqos(4'b0), .awprot(3'b0),
        .wvalid(wvalid), .wlast(wlast), .wready(wready), .wdata(wdata), .wstrb(wstrb),
        .bvalid(bvalid), .bready(bready), .bid(bid), .bresp(bresp),
        .arvalid(arvalid), .arready(arready), .araddr(araddr), .arid(arid), .arlen(arlen), .arsize(arsize),
        .arburst(arburst), .arlock(1'b0), .arcache(4'b0), .arqos(4'b0), .arprot(3'b0),
        .rvalid(rvalid), .rlast(rlast), .rready(rready), .rdata(rdata), .rid(rid), .rresp(rresp),
        .inject_bresp(2'b0), .inject_rresp(2'b0), .inject_bad_bid(1'b0), .inject_bad_rid(1'b0),
        .pause_aw(1'b0), .pause_w(1'b0), .pause_ar(1'b0), .pause_r(1'b0));

    function automatic [15:0] pixel_at(input bit [27:0] address);
        return {ram.peek(address+1), ram.peek(address)};
    endfunction
    task automatic poke_pixel(input bit [27:0] address, input [15:0] value);
        ram.memory[address]=value[7:0]; ram.memory[address+1]=value[15:8];
    endtask
    // 期望值在提交前按当前内存计算；复制与颜色键逐像素核对，半透明只统计周期。
    reg [15:0] expected [0:65535];
    longint started, total [0:2];
    integer runs [0:2];
    task automatic run(input integer kind, input [31:0] src, dst, width, height, input [7:0] alpha);
        integer x, y, n;
        n=0;
        for(y=0;y<height;y++) for(x=0;x<width;x++) begin
            expected[n]=(kind==1 && pixel_at(src+y*SRC_STRIDE+x*2)==KEY) ? pixel_at(dst+y*DST_STRIDE+x*2) :
                pixel_at(src+y*SRC_STRIDE+x*2);
            n++;
        end
        @(negedge clk);
        cmd_src=src; cmd_dst=dst; cmd_width=width; cmd_height=height;
        cmd_blend=kind==2; cmd_use_key=kind==1; cmd_alpha=alpha; cmd_valid=1;
        started=$time/10;
        @(negedge clk); cmd_valid=0;
        while(!done) @(posedge clk);
        total[kind]+=$time/10-started; runs[kind]++;
        if(result!=0) $fatal(1,"命令出错 kind=%0d result=%0d",kind,result);
        @(negedge clk);
        if(kind!=2) begin
            n=0;
            for(y=0;y<height;y++) for(x=0;x<width;x++) begin
                if(pixel_at(dst+y*DST_STRIDE+x*2)!==expected[n])
                    $fatal(1,"像素错误 kind=%0d x=%0d y=%0d got=%h expected=%h",kind,x,y,pixel_at(dst+y*DST_STRIDE+x*2),expected[n]);
                n++;
            end
        end
    endtask
    integer i, seed=32'h1234567;
    initial begin
        for(i=0;i<3;i++) begin total[i]=0; runs[i]=0; end
        // 源区：精灵图集，约三成像素为颜色键；目标区为随机背景。
        for(i=0;i<256*SRC_STRIDE/2;i++) poke_pixel(SRC_BASE+i*2, ($urandom(seed)%10<3) ? KEY : $urandom(seed));
        for(i=0;i<240*DST_STRIDE/2;i++) poke_pixel(DST_BASE+i*2, $urandom(seed));
        repeat(5) @(negedge clk); rst_n=1;
        // 32x32颜色键精灵：目标横向任意像素对齐。
        for(i=0;i<24;i++) run(1, SRC_BASE+(i%8)*64+(i/8)*32*SRC_STRIDE, DST_BASE+(16+(i*37)%160)*DST_STRIDE+((i*53)%560)*2, 32, 32, 0);
        // 宽幅地板复制：128x64，目标随滚动偏移任意对齐。
        for(i=0;i<6;i++) run(0, SRC_BASE+128*SRC_STRIDE+i*256, DST_BASE+(i*29%160)*DST_STRIDE+((i*61)%500)*2, 128, 64, 0);
        // 32x32半透明。
        for(i=0;i<8;i++) run(2, SRC_BASE+(i%8)*64, DST_BASE+(40+i*17)*DST_STRIDE+((i*71)%560)*2, 32, 32, 128);
        $display("COPY_LOAD read_latency=%0d read_queue=%0d peak_reads=%0d key32_cycles=%0d floor128x64_cycles=%0d alpha32_cycles=%0d",
            READ_LATENCY, READ_QUEUE, ram.peak_reads_in_flight, total[1]/runs[1], total[0]/runs[0], total[2]/runs[2]);
        $finish;
    end
endmodule
`default_nettype wire
