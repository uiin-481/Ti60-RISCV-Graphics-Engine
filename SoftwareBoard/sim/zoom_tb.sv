`timescale 1ns/1ps
module zoom_tb;
    reg clk=0,rst_n=0,configure=0,publish=0;
    always #3.367 clk=~clk;
    reg [31:0] token=0,frame_id=0;
    wire ready,enabled,de,hs,vs,back_available;wire [31:0] front_id,back_base,underflow,errors;
    wire [11:0] x,y;wire [23:0] rgb;
    wire arvalid,arready,rvalid,rlast,rready;wire [27:0] araddr;
    wire [3:0] arid,rid;wire [7:0] arlen;wire [2:0] arsize;wire [1:0] arburst,rresp;wire [127:0] rdata;
    frame_scanout #(.H_ACTIVE(128),.H_FRONT(48),.H_SYNC(8),.H_BACK(72),.V_ACTIVE(8),.V_FRONT(2),.V_SYNC(1),.V_BACK(2),
        .FRAME_WIDTH(64),.FRAME_HEIGHT(8),.VIEW_Y(0),.ALLOW_ZOOM(1),.ALLOW_HALF_HEIGHT(1)) scan (
        .clk(clk),.rst_n(rst_n),.pixel_ce(1'b1),.zoom2x(front_id[31]),.half_height(front_id[31]),
        .ext_de(1'b0),.ext_hsync(1'b0),.ext_vsync(1'b0),.ext_x(12'b0),.ext_y(12'b0),
        .configure(configure),.buffer0(32'h2000),.buffer1(32'h4000),.buffer2(32'h6000),.stride(32'd128),.initial_frame_id(32'b0),
        .enabled(enabled),.config_error(),.publish_valid(publish),.publish_token(token),.publish_frame_id(frame_id),
        .render_busy(1'b0),.render_completed(token),.render_result(32'b0),.publish_ready(ready),
        .back_available(back_available),.back_base(back_base),.front_buffer(),.release_event(),.front_frame_id(front_id),
        .presented_frame_id(),.presented_token(),.presented_event(),.accepted_time(),.presented_time(),
        .repeat_frames(),.underflow_frames(underflow),.read_errors(errors),.fault_scan(),.fault_fetch(),.fault_dma(),.fault_frame_id(),
        .de(de),.hsync(hs),.vsync(vs),.rgb(rgb),.urgent(),.pixel_x(x),.pixel_y(y),
        .m_arvalid(arvalid),.m_arready(arready),.m_araddr(araddr),.m_arid(arid),.m_arlen(arlen),.m_arsize(arsize),.m_arburst(arburst),
        .m_rvalid(rvalid),.m_rlast(rlast),.m_rready(rready),.m_rdata(rdata),.m_rid(rid),.m_rresp(rresp));
    axi128_memory memory(.clk(clk),.rst_n(rst_n),
        .awvalid(1'b0),.awready(),.awaddr(28'b0),.awid(4'b0),.awlen(8'b0),.awsize(3'd4),.awburst(2'd1),
        .awlock(1'b0),.awcache(4'b0),.awqos(4'b0),.awprot(3'b0),.wvalid(1'b0),.wready(),.wlast(1'b0),.wdata(128'b0),.wstrb(16'b0),
        .bvalid(),.bready(1'b1),.bid(),.bresp(),
        .arvalid(arvalid),.arready(arready),.araddr(araddr),.arid(arid),.arlen(arlen),.arsize(arsize),.arburst(arburst),
        .arlock(1'b0),.arcache(4'b0),.arqos(4'b0),.arprot(3'b0),.rvalid(rvalid),.rready(rready),.rdata(rdata),.rid(rid),.rresp(rresp),.rlast(rlast),
        .inject_bresp(2'b0),.inject_rresp(2'b0),.inject_bad_bid(1'b0),.inject_bad_rid(1'b0),
        .pause_aw(1'b0),.pause_w(1'b0),.pause_ar(1'b0),.pause_r(1'b0));
    function [15:0] color(input integer xx,yy);color={xx[4:0],yy[5:0],(xx[4:0]^yy[4:0])};endfunction
    function [23:0] expand(input [15:0] c);expand={c[15:11],c[15:13],c[10:5],c[10:9],c[4:0],c[4:2]};endfunction
    integer native_pixels=0,zoom_pixels=0;
    reg [23:0] expected;
    always @(negedge clk) if(rst_n && de) begin
        if(front_id[31]) begin
            expected=expand(color(x/2,y/2));zoom_pixels=zoom_pixels+1;
        end else begin
            expected=x<64 ? expand(color(x,y)) : 24'b0;
            native_pixels=native_pixels+1;
        end
        if(rgb!==expected) $fatal(1,"Pixel/line replication mismatch mode=%0d x=%0d y=%0d got=%x want=%x",front_id[31],x,y,rgb,expected);
        if(underflow || errors) $fatal(1,"Scanout fault");
    end
    integer read_beats=0,checked_native=0,checked_game=0;
    always @(posedge clk) if(rst_n) begin
        if(rvalid && rready) read_beats=read_beats+1;
        if(scan.blank_start && native_pixels+zoom_pixels>0) begin
            if(read_beats!=(front_id[31] ? 32 : 64))
                $fatal(1,"DDR read traffic changed mode=%0d beats=%0d",front_id[31],read_beats);
            if(front_id[31]) checked_game=checked_game+1;else checked_native=checked_native+1;
        end
        if(scan.flushing && scan.dma_state==0) read_beats=0;
    end
    task submit(input [31:0] id);
        wait(back_available);@(negedge clk);token=token+1;frame_id=id;publish=1;
        do @(posedge clk);while(!ready);
        @(negedge clk);publish=0;
    endtask
    initial begin
        for(integer b=1;b<=3;b++) for(integer yy=0;yy<8;yy++) for(integer xx=0;xx<64;xx++) begin
            memory.memory[b*'h2000+(yy*64+xx)*2]=color(xx,yy)&255;
            memory.memory[b*'h2000+(yy*64+xx)*2+1]=color(xx,yy)>>8;
        end
        repeat(5) @(negedge clk);rst_n=1;configure=1;
        @(negedge clk);configure=0;
        wait(native_pixels>=1024);submit(32'h80000001);
        wait(zoom_pixels>=2048);submit(2);
        wait(front_id==2);wait(y==7 && x==127 && de);
        if(!checked_native || !checked_game) $fatal(1,"DDR traffic coverage missing");
        $display("ZOOM_PASS native=%0d zoom=%0d 2x_pixel+2x_line+blanking+safe_mode_switch DDR_beats_native=64 game=32",native_pixels,zoom_pixels);$finish;
    end
    initial begin #1000000;$fatal(1,"timeout");end
endmodule
