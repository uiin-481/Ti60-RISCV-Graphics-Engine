`timescale 1ns/1ps
module link_capture_tb;
    reg pixel_clk=0,core_clk=0,rst_n=0;
    always #3.367 pixel_clk=~pixel_clk;
    always #2.5 core_clk=~core_clk;
    reg de=0,vs=0,psel=0,penable=0,pwrite=0,corrupt=0;
    reg frame_commit=0,frame_mode=0;
    reg [11:0] x=0,y=0;
    reg [15:0] paddr=0;reg [31:0] pwdata=0;
    wire [23:0] tx_rgb;wire [31:0] tx_read;
    wire [23:0] source_rgb=expand(color(x,y));
    video_link_tx tx(.clk(pixel_clk),.rst_n(rst_n),.de(de),.x(x),.y(y),.rgb_in(source_rgb),.rgb_out(tx_rgb),
        .scan_enabled(1'b1),.frame_commit(frame_commit),.frame_mode(frame_mode),
        .psel(psel),.penable(penable),.pwrite(pwrite),.paddr(paddr),.pwdata(pwdata),.prdata(tx_read),.pready(),.pslverr());
    wire valid,mode;wire [11:0] rx_x,rx_y;wire [22:0] cfg;wire [23:0] epoch,seq;
    wire [6:0] phase;wire [31:0] link_errors;
    wire [23:0] details,style;
    video_link_rx rx(.clk(pixel_clk),.rst_n(rst_n),.de(de),.vsync(vs),.rgb(tx_rgb^{23'b0,corrupt}),
        .x(rx_x),.y(rx_y),.valid(valid),.mode(mode),.config_word(cfg),.details(details),.style(style),
        .epoch(epoch),.frame_sequence(seq),.phase(phase),.errors(link_errors));
    task write_reg(input [15:0] a,input [31:0] d);
        @(negedge pixel_clk);psel=1;penable=1;pwrite=1;paddr=a;pwdata=d;
        @(negedge pixel_clk);psel=0;penable=0;pwrite=0;
    endtask
    task send_header(input bad);
        @(negedge pixel_clk);vs=1;de=0;
        @(negedge pixel_clk);vs=0;
        for(integer i=0;i<1040;i++) begin
            @(negedge pixel_clk);de=1;x=i;y=0;corrupt=bad && i==1030;
            #0.1;
            if({tx_rgb[23:19],tx_rgb[15:10],tx_rgb[7:3]}!=={source_rgb[23:19],source_rgb[15:10],source_rgb[7:3]} ||
               tx_rgb[23:17]!==source_rgb[23:17] || tx_rgb[15:9]!==source_rgb[15:9] || tx_rgb[7:1]!==source_rgb[7:1])
                $fatal(1,"Status modified RGB565 or changed RGB888 by more than one");
        end
        @(negedge pixel_clk);de=0;corrupt=0;
        repeat(2) @(negedge pixel_clk);
    endtask
    task check_count(input [22:0] config_value,input [23:0] scene_details,input accept_packet);
        write_reg('h104,0);write_reg('h108,config_value);
        write_reg('h130,scene_details);write_reg('h10c,8);
        frame_commit=1;frame_mode=0;
        repeat(2) @(negedge pixel_clk);frame_commit=0;
        send_header(0);
        if(valid!==accept_packet || (accept_packet && cfg!==config_value))
            $fatal(1,"HDMI scene count contract config=%h details=%h valid=%b expected=%b",config_value,scene_details,valid,accept_packet);
    endtask
    reg cap_de=0;reg [11:0] cap_x=0,cap_y=0;reg [23:0] cap_rgb=0;
    reg cap_ready=0,cap_mode=0;wire cap_valid;wire [31:0] cap_token,cap_id,cap_errors,skipped;
    wire awvalid,awready,wvalid,wready,wlast,bvalid,bready;
    wire [27:0] awaddr;wire [3:0] awid,bid;wire [7:0] awlen;wire [2:0] awsize;
    wire [1:0] awburst,bresp;wire [127:0] wdata;wire [15:0] wstrb;
    reg [1:0] bad_response=0;
    hdmi_capture #(.WIDTH(64),.HEIGHT(4),.TOP(2)) capture (
        .pixel_clk(pixel_clk),.pixel_rst_n(rst_n),.core_clk(core_clk),.core_rst_n(rst_n),
        .de(cap_de),.x(cap_x),.y(cap_y),.rgb(cap_rgb),.link_valid(1'b1),.link_mode(cap_mode),
        .back_available(1'b1),.back_base(32'h2000),.publish_valid(cap_valid),.publish_ready(cap_ready),
        .publish_token(cap_token),.publish_frame_id(cap_id),.errors(cap_errors),.skipped(skipped),
        .m_awvalid(awvalid),.m_awready(awready),.m_awaddr(awaddr),.m_awid(awid),.m_awlen(awlen),.m_awsize(awsize),.m_awburst(awburst),
        .m_wvalid(wvalid),.m_wready(wready),.m_wdata(wdata),.m_wstrb(wstrb),.m_wlast(wlast),
        .m_bvalid(bvalid),.m_bready(bready),.m_bid(bid),.m_bresp(bresp));
    axi128_memory memory(.clk(core_clk),.rst_n(rst_n),
        .awvalid(awvalid),.awready(awready),.awaddr(awaddr),.awid(awid),.awlen(awlen),.awsize(awsize),.awburst(awburst),
        .awlock(1'b0),.awcache(4'b0),.awqos(4'b0),.awprot(3'b0),.wvalid(wvalid),.wready(wready),.wlast(wlast),.wdata(wdata),.wstrb(wstrb),
        .bvalid(bvalid),.bready(bready),.bid(bid),.bresp(bresp),
        .arvalid(1'b0),.arready(),.araddr(28'b0),.arid(4'b0),.arlen(8'b0),.arsize(3'd4),.arburst(2'd1),
        .arlock(1'b0),.arcache(4'b0),.arqos(4'b0),.arprot(3'b0),.rvalid(),.rready(1'b1),.rdata(),.rid(),.rresp(),.rlast(),
        .inject_bresp(bad_response),.inject_rresp(2'b0),.inject_bad_bid(1'b0),.inject_bad_rid(1'b0),
        .pause_aw(1'b0),.pause_w(1'b0),.pause_ar(1'b0),.pause_r(1'b0));
    function [15:0] color(input integer xx,yy);color={xx[4:0],yy[5:0],(xx[4:0]^yy[4:0])};endfunction
    function [23:0] expand(input [15:0] c);expand={c[15:11],c[15:13],c[10:5],c[10:9],c[4:0],c[4:2]};endfunction
    task send_image(input game);
        for(integer yy=2;yy<6;yy++) begin
            for(integer xx=0;xx<(game ? 128 : 64);xx++) begin
                @(negedge pixel_clk);cap_de=1;cap_x=xx;cap_y=yy;
                cap_rgb=game ? expand(color(xx/2,(yy-2)/2)) : expand(color(xx,yy-2));
                // As on the real link, this frame's mode arrives after capture starts.
                if(yy==2 && xx==32) cap_mode=game;
            end
            @(negedge pixel_clk);cap_de=0;repeat(12) @(negedge pixel_clk);
        end
    endtask
    integer responses=0;
    always @(posedge core_clk) if(rst_n && bvalid && bready) responses<=responses+1;
    always @(posedge pixel_clk) if(cap_valid && bad_response==0 &&
        responses<(cap_token==1 ? 4 : 7)) $fatal(1,"Published before final B response");
    initial begin
        repeat(5) @(negedge pixel_clk);rst_n=1;
        write_reg('h104,1);write_reg('h108,'h110123);
        write_reg('h130,24'hfa0300);write_reg('h134,24'h4df800);write_reg('h10c,7);
        repeat(2) @(negedge pixel_clk);
        if(tx.epoch!=0 || tx.details!=0 || tx.style!=0) $fatal(1,"Configuration changed before completed frame");
        frame_commit=1;frame_mode=0;
        repeat(2) @(negedge pixel_clk);
        if(tx.epoch!=0) $fatal(1,"Wrong layout committed configuration");
        frame_mode=1;repeat(2) @(negedge pixel_clk);frame_commit=0;
        @(negedge pixel_clk);x=0;y=1080;
        @(negedge pixel_clk);x=1;
        send_header(0);
        if(!valid || !mode || epoch!=7 || cfg!='h110123 || details!=24'hfa0300 || style!=24'h4df800)
            $fatal(1,"Atomic extended header mismatch");
        send_header(1);
        if(valid || link_errors!=1) $fatal(1,"Corrupted packet accepted");
        send_header(0);if(!valid) $fatal(1,"Valid packet not recovered");
        // The shared firmware permits 32768 objects only in the stress scene.
        // These packets travel through the real transmitter and RGB bit stream.
        check_count(23'h111001,24'h814080,1); // stress: 4097
        check_count(23'h118000,24'h814080,1); // stress: 32768
        check_count(23'h118001,24'h814080,0); // stress: 32769
        check_count(23'h101000,24'h814080,1); // overview: 4096
        check_count(23'h101001,24'h814080,0); // overview: 4097
        check_count(23'h111000,24'hb14080,1); // galaxy: 4096
        check_count(23'h111001,24'hb14080,0); // galaxy: 4097
        send_image(0);wait(cap_valid);@(negedge pixel_clk);
        if(cap_errors || cap_token!=1 || cap_id!=1) $fatal(1,"Capture ownership/metadata error");
        for(integer yy=0;yy<4;yy++) for(integer xx=0;xx<64;xx++)
            if({memory.peek('h2000+(yy*64+xx)*2+1),memory.peek('h2000+(yy*64+xx)*2)}!==color(xx,yy))
                $fatal(1,"Capture pixel mismatch x=%0d y=%0d",xx,yy);
        cap_ready=1;@(negedge pixel_clk);cap_ready=0;
        send_image(1);wait(cap_valid);@(negedge pixel_clk);
        if(cap_errors || cap_token!=2 || cap_id!=32'h80000002 || responses!=7)
            $fatal(1,"Game capture geometry/traffic error");
        for(integer yy=0;yy<2;yy++) for(integer xx=0;xx<64;xx++)
            if({memory.peek('h2000+(yy*64+xx)*2+1),memory.peek('h2000+(yy*64+xx)*2)}!==color(xx,yy))
                $fatal(1,"Game decimation pixel mismatch x=%0d y=%0d",xx,yy);
        cap_ready=1;@(negedge pixel_clk);cap_ready=0;
        bad_response=2;send_image(1);repeat(600) @(negedge pixel_clk);
        if(!cap_errors || cap_valid) $fatal(1,"Failed AXI write published");
        $display("LINK_CAPTURE_PASS header+checksum+stress32768+scene_count_limits+RGB565_preserved+RGB888_delta_le_1+native+2x_decimation+final_B+error_publication");$finish;
    end
    initial begin #1000000;$fatal(1,"timeout");end
endmodule
