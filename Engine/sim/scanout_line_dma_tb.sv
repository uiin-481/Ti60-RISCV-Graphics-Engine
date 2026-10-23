`timescale 1ns/1ps
module scanout_line_case #(parameter WIDTH=960, BASE=32'h1ff0, BURSTS=3)(output reg done);
    reg clk=0,core_clk=0,rst_n=0,configure=0;
    always #3.367 clk=~clk;
    always #2.5 core_clk=~core_clk;
    wire enabled,arvalid,arready,rready,rvalid,rlast;
    wire [27:0] araddr;
    wire [7:0] arlen;
    wire [2:0] arsize;
    wire [1:0] arburst,rresp;
    wire [3:0] arid,rid;
    wire [127:0] rdata;
    wire d_arvalid,d_rready;
    wire [27:0] d_araddr;
    wire [7:0] d_arlen;
    wire [2:0] d_arsize;
    reg reading=0;
    integer left,address,bursts=0,longest=0;
    wire d_arready=!reading;
    display_read_cdc bridge(.pixel_clk(clk),.core_clk(core_clk),.pixel_rst_n(rst_n),.core_rst_n(rst_n),
        .s_arvalid(arvalid),.s_arready(arready),.s_araddr(araddr),.s_arid(arid),.s_arlen(arlen),.s_arsize(arsize),.s_arburst(arburst),
        .s_rvalid(rvalid),.s_rready(rready),.s_rlast(rlast),.s_rdata(rdata),.s_rid(rid),.s_rresp(rresp),
        .m_arvalid(d_arvalid),.m_arready(d_arready),.m_araddr(d_araddr),.m_arlen(d_arlen),.m_arsize(d_arsize),
        .m_rvalid(reading),.m_rready(d_rready),.m_rdata({4{address}}),.m_rid(4'd0),.m_rresp(2'd0),.m_rlast(left==1));
    frame_scanout #(.FRAME_WIDTH(WIDTH),.FRAME_HEIGHT(2),.EXTERNAL_TIMING(1),.V_ACTIVE(4)) dut(
        .clk(clk),.rst_n(rst_n),.pixel_ce(1'b1),.configure(configure),
        .buffer0(BASE),.buffer1(BASE+32'h100000),.buffer2(BASE+32'h200000),
        .stride(WIDTH*2),.initial_frame_id(32'd1),.enabled(enabled),
        .zoom2x(1'b0),.half_height(1'b0),.ext_de(1'b0),.ext_hsync(1'b0),.ext_vsync(1'b0),.ext_x(12'd1),.ext_y(12'd5),
        .publish_valid(1'b0),.publish_token(32'd0),.publish_frame_id(32'd0),
        .render_busy(1'b0),.render_completed(32'd0),.render_result(32'd0),
        .m_arvalid(arvalid),.m_arready(arready),.m_araddr(araddr),.m_arid(arid),.m_arlen(arlen),.m_arsize(arsize),.m_arburst(arburst),
        .m_rvalid(rvalid),.m_rready(rready),.m_rdata(rdata),.m_rid(rid),.m_rresp(rresp),.m_rlast(rlast));
    always @(posedge core_clk) if(rst_n) begin
        if(d_arvalid&&d_arready) begin
            if(d_arsize!=4 || int'(d_araddr[11:0])+(int'(d_arlen)+1)*16>4096) $fatal(1,"4 KiB boundary violated");
            reading<=1;left<=int'(d_arlen)+1;address<=d_araddr;bursts<=bursts+1;
            if(int'(d_arlen)+1>longest) longest<=int'(d_arlen)+1;
        end
        if(reading&&d_rready) begin
            address<=address+16;left<=left-1;
            if(left==1) reading<=0;
        end
    end
    initial begin
        done=0;#50;rst_n=1;@(negedge clk);configure=1;@(negedge clk);configure=0;
        wait(dut.line_valid==3);#1;
        if(bursts!=BURSTS || longest!=WIDTH/8) $fatal(1,"wrong line burst lengths");
        for(integer n=0;n<WIDTH/4;n=n+1)
            if(dut.line_ram[n]!=={4{(BASE+n*16)}}) $fatal(1,"line RAM data mismatch %0d",n);
        $display("LINE_DMA_BOUNDARY_PASS width=%0d bursts=%0d longest=%0d",WIDTH,bursts,longest);done=1;
    end
endmodule

module scanout_latency_case #(parameter REFERENCE=0)(output reg done);
    reg clk=0,core_clk=0,rst_n=0,configure=0;
    always #3.367 clk=~clk;
    always #2.5 core_clk=~core_clk;
    wire arvalid,arready,rready,rvalid,rlast,de;
    wire [27:0] araddr;
    wire [7:0] arlen;
    wire [2:0] arsize;
    wire [1:0] arburst,rresp;
    wire [3:0] arid,rid;
    wire [127:0] rdata;
    wire d_arvalid,d_rready;
    wire [7:0] d_arlen;
    wire [11:0] px,py;
    wire [31:0] underflows,errors;
    reg reading=0;
    integer left,delay=0,cycle=0,frames=0;
    wire d_arready=!reading;
    wire d_rvalid=reading&&delay==0&&cycle%4==0;
    display_read_cdc bridge(.pixel_clk(clk),.core_clk(core_clk),.pixel_rst_n(rst_n),.core_rst_n(rst_n),
        .s_arvalid(arvalid),.s_arready(arready),.s_araddr(araddr),.s_arid(arid),.s_arlen(arlen),.s_arsize(arsize),.s_arburst(arburst),
        .s_rvalid(rvalid),.s_rready(rready),.s_rlast(rlast),.s_rdata(rdata),.s_rid(rid),.s_rresp(rresp),
        .m_arvalid(d_arvalid),.m_arready(d_arready),.m_arlen(d_arlen),
        .m_rvalid(d_rvalid),.m_rready(d_rready),.m_rdata(128'b0),.m_rid(4'd0),.m_rresp(2'd0),.m_rlast(left==1));
`define SCANOUT_LATENCY_PORTS \
        .clk(clk),.rst_n(rst_n),.pixel_ce(1'b1),.configure(configure), \
        .buffer0(32'h200000),.buffer1(32'h400000),.buffer2(32'h600000),.stride(32'd1920),.initial_frame_id(32'd1), \
        .zoom2x(1'b1),.half_height(1'b0),.ext_de(1'b0),.ext_hsync(1'b0),.ext_vsync(1'b0),.ext_x(12'd0),.ext_y(12'd0), \
        .publish_valid(1'b0),.publish_token(32'd0),.publish_frame_id(32'd0),.render_busy(1'b0),.render_completed(32'd0),.render_result(32'd0), \
        .m_arvalid(arvalid),.m_arready(arready),.m_araddr(araddr),.m_arid(arid),.m_arlen(arlen),.m_arsize(arsize),.m_arburst(arburst), \
        .m_rvalid(rvalid),.m_rready(rready),.m_rdata(rdata),.m_rid(rid),.m_rresp(rresp),.m_rlast(rlast), \
        .de(de),.pixel_x(px),.pixel_y(py),.underflow_frames(underflows),.read_errors(errors)
    generate if(REFERENCE) begin
        frame_scanout_16beat_reference #(.H_ACTIVE(1920),.H_FRONT(88),.H_SYNC(44),.H_BACK(148),
            .V_ACTIVE(60),.V_FRONT(8),.V_SYNC(2),.V_BACK(10),.FRAME_WIDTH(960),.FRAME_HEIGHT(30),.ALLOW_ZOOM(1)) dut(`SCANOUT_LATENCY_PORTS);
    end else begin
        frame_scanout #(.H_ACTIVE(1920),.H_FRONT(88),.H_SYNC(44),.H_BACK(148),
            .V_ACTIVE(60),.V_FRONT(8),.V_SYNC(2),.V_BACK(10),.FRAME_WIDTH(960),.FRAME_HEIGHT(30),.ALLOW_ZOOM(1)) dut(`SCANOUT_LATENCY_PORTS);
    end endgenerate
`undef SCANOUT_LATENCY_PORTS
    always @(posedge core_clk) begin
        cycle<=cycle+1;
        if(delay>0) delay<=delay-1;
        if(d_arvalid&&d_arready) begin reading<=1;left<=int'(d_arlen)+1;delay<=850;end
        if(d_rvalid&&d_rready) begin left<=left-1;if(left==1) reading<=0;end
    end
    always @(posedge clk) begin
        if(de&&px==0&&py==0) begin
            frames<=frames+1;
            if(frames==2) begin
                if(errors || (REFERENCE ? underflows==0 : underflows!=0)) $fatal(1,"latency regression reference=%0d underflows=%0d",REFERENCE,underflows);
                $display("LINE_DMA_LATENCY_PASS reference=%0d underflows=%0d",REFERENCE,underflows);done<=1;
            end
        end
    end
    initial begin done=0;#50;rst_n=1;@(negedge clk);configure=1;@(negedge clk);configure=0;end
endmodule

module scanout_line_dma_tb;
    wire [3:0] done;
    scanout_line_case a(done[0]);
    scanout_line_case #(.WIDTH(2048),.BASE(32'h2000),.BURSTS(2)) b(done[1]);
    scanout_latency_case c(done[2]);
    scanout_latency_case #(.REFERENCE(1)) d(done[3]);
    initial begin wait(&done);$display("SCANOUT_LINE_DMA_PASS");$finish;end
    initial begin #10000000;$fatal(1,"line DMA test timeout");end
endmodule
