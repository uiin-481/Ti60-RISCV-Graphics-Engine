`timescale 1ns/1ps
// Real raster dimensions, unrelated raster phase, asynchronous pixel/core
// clocks, production arbitration, random memory stalls and cache-like traffic.
module video_system_tb;
    localparam READ_PORTS=3,LOAD_PROGRAM=0;
    reg clk=0,pixel_clk=0,rst_n=0,configure=0;
    always #2.5 clk=~clk;
    always #3.367 pixel_clk=~pixel_clk;
    `include "axi_shared_bus.svh"
    function automatic [15:0] color(input integer xx,yy,frame);
        color={5'((xx/7)^frame),6'((yy/3)+frame),5'((xx^yy)+frame)};
    endfunction
    function automatic [23:0] expand(input [15:0] c);
        expand={c[15:11],c[15:13],c[10:5],c[10:9],c[4:0],c[4:2]};
    endfunction
    wire [11:0] src_x,src_y;
    wire src_de,src_vs;
    video_timing #(.H_ACTIVE(1920),.H_FRONT(88),.H_SYNC(44),.H_BACK(148),
        .V_ACTIVE(1080),.V_FRONT(4),.V_SYNC(5),.V_BACK(36)) input_raster (
        .clk(pixel_clk),.rst_n(rst_n),.enable(1'b1),.pixel_ce(1'b1),
        .x(src_x),.y(src_y),.active(src_de),.vsync(src_vs),.hsync(),.vblank(),.blank_start(),.frame_start());
    integer source_frame=0;
    always @(posedge pixel_clk) if(rst_n && src_x==0 && src_y==1080) source_frame<=source_frame+1;
    wire [23:0] src_rgb=!src_de ? 24'b0 : sender.mode ?
        expand(color(src_x/2,src_y/2,source_frame)) :
        src_x<960 ? expand(color(src_x,src_y,source_frame)) : 24'b0;
    wire [23:0] wire_rgb;
    reg psel=0,source_enabled=0,source_mode=0;reg [15:0] paddr=0;reg [31:0] pwdata=0;
    video_link_tx sender(.clk(pixel_clk),.rst_n(rst_n),.de(src_de),.x(src_x),.y(src_y),
        .scan_enabled(source_enabled),.frame_commit(src_x==0 && src_y==1080),.frame_mode(source_mode),
        .rgb_in(src_rgb),.rgb_out(wire_rgb),.psel(psel),.penable(psel),.pwrite(psel),
        .paddr(paddr),.pwdata(pwdata),.prdata(),.pready(),.pslverr());
    task write_config(input [15:0] address,input [31:0] value);
        @(negedge pixel_clk);paddr=address;pwdata=value;psel=1;
        @(negedge pixel_clk);psel=0;
    endtask
    task set_mode(input mode,input [23:0] epoch);
        source_mode=mode;
        write_config('h104,mode);write_config('h108,'h110040);
        write_config('h130,24'h840100);write_config('h134,24'h8007ff);write_config('h10c,epoch);
    endtask
    wire local_de,local_hs,local_vs,local_enabled;
    wire [11:0] local_x,local_y;
    wire [23:0] local_rgb;
    wire [31:0] local_underflows,local_errors;
    wire p_arvalid,p_arready,p_rvalid,p_rready,p_rlast;
    wire [27:0] p_araddr;wire [3:0] p_arid,p_rid;wire [7:0] p_arlen;
    wire [2:0] p_arsize;wire [1:0] p_arburst,p_rresp;wire [127:0] p_rdata;
    frame_scanout #(.H_ACTIVE(1920),.H_FRONT(88),.H_SYNC(44),.H_BACK(148),
        .V_ACTIVE(1080),.V_FRONT(4),.V_SYNC(5),.V_BACK(36),
        .FRAME_WIDTH(960),.FRAME_HEIGHT(1080),.VIEW_X(960),.VIEW_Y(0),.ALLOW_ZOOM(1)) local_scan (
        .clk(pixel_clk),.rst_n(rst_n),.pixel_ce(1'b1),.zoom2x(1'b0),.half_height(1'b0),
        .ext_de(1'b0),.ext_hsync(1'b0),.ext_vsync(1'b0),.ext_x(12'b0),.ext_y(12'b0),
        .configure(configure),.buffer0(32'h200000),.buffer1(32'h400000),.buffer2(32'h600000),
        .stride(32'd1920),.initial_frame_id(32'd1),.enabled(local_enabled),.config_error(),
        .publish_valid(1'b0),.publish_token(32'b0),.publish_frame_id(32'b0),
        .render_busy(1'b0),.render_completed(32'b0),.render_result(32'b0),.publish_ready(),
        .back_available(),.back_base(),.front_buffer(),.release_event(),.front_frame_id(),
        .presented_frame_id(),.presented_token(),.presented_event(),.accepted_time(),.presented_time(),
        .repeat_frames(),.underflow_frames(local_underflows),.read_errors(local_errors),
        .fault_scan(),.fault_fetch(),.fault_dma(),.fault_frame_id(),
        .de(local_de),.hsync(local_hs),.vsync(local_vs),.rgb(local_rgb),.urgent(),.pixel_x(local_x),.pixel_y(local_y),
        .m_arvalid(p_arvalid),.m_arready(p_arready),.m_araddr(p_araddr),.m_arid(p_arid),
        .m_arlen(p_arlen),.m_arsize(p_arsize),.m_arburst(p_arburst),
        .m_rvalid(p_rvalid),.m_rlast(p_rlast),.m_rready(p_rready),.m_rdata(p_rdata),.m_rid(p_rid),.m_rresp(p_rresp));
    wire [27:0] local_addr,remote_addr,capture_addr;
    wire [3:0] local_id,remote_id,capture_id;
    display_read_cdc local_memory (
        .pixel_clk(pixel_clk),.pixel_rst_n(rst_n),.core_clk(clk),.core_rst_n(rst_n),
        .s_arvalid(p_arvalid),.s_arready(p_arready),.s_araddr(p_araddr),.s_arid(p_arid),
        .s_arlen(p_arlen),.s_arsize(p_arsize),.s_arburst(p_arburst),
        .s_rvalid(p_rvalid),.s_rlast(p_rlast),.s_rready(p_rready),.s_rdata(p_rdata),.s_rid(p_rid),.s_rresp(p_rresp),
        .m_arvalid(arvalid[2]),.m_arready(arready[2]),.m_araddr(local_addr),.m_arid(local_id),
        .m_arlen(arlen[2]),.m_arsize(arsize[2]),.m_arburst(arburst[2]),
        .m_rvalid(rvalid[2]),.m_rlast(rlast[2]),.m_rready(rready[2]),.m_rdata(rdata[2]),.m_rid(rid[2][3:0]),.m_rresp(rresp[2]));
    wire de,hs,vs;wire [11:0] x,y;wire [23:0] rgb;
    software_video dut (
        .pixel_clk(pixel_clk),.pixel_rst_n(rst_n),.core_clk(clk),.core_rst_n(rst_n),.local_enabled(local_enabled),
        .rx_de(src_de),.rx_vsync(src_vs),.rx_rgb(wire_rgb),
        .local_de(local_de),.local_hsync(local_hs),.local_vsync(local_vs),.local_x(local_x),.local_y(local_y),.local_rgb(local_rgb),
        .de(de),.hsync(hs),.vsync(vs),.x(x),.y(y),.rgb(rgb),.urgent(),
        .paddr(16'h100),.psel(1'b0),.penable(1'b0),.pwrite(1'b0),.prdata(),.pready(),.pslverr(),
        .m_awvalid(awvalid[1]),.m_awready(awready[1]),.m_awaddr(capture_addr),.m_awid(capture_id),
        .m_awlen(awlen[1]),.m_awsize(awsize[1]),.m_awburst(awburst[1]),
        .m_wvalid(wvalid[1]),.m_wready(wready[1]),.m_wdata(wdata[1]),.m_wstrb(wstrb[1]),.m_wlast(wlast[1]),
        .m_bvalid(bvalid[1]),.m_bready(bready[1]),.m_bid(bid[1][3:0]),.m_bresp(bresp[1]),
        .m_arvalid(arvalid[1]),.m_arready(arready[1]),.m_araddr(remote_addr),.m_arid(remote_id),
        .m_arlen(arlen[1]),.m_arsize(arsize[1]),.m_arburst(arburst[1]),
        .m_rvalid(rvalid[1]),.m_rlast(rlast[1]),.m_rready(rready[1]),.m_rdata(rdata[1]),.m_rid(rid[1][3:0]),.m_rresp(rresp[1]));
    assign awaddr[1]={4'b0,capture_addr};assign awid[1]={4'b0,capture_id};
    assign araddr[1]={4'b0,remote_addr};assign arid[1]={4'b0,remote_id};
    assign araddr[2]={4'b0,local_addr};assign arid[2]={4'b0,local_id};
    assign arlock=0;assign awlock=0;
    for(genvar i=0;i<3;i++) begin
        assign arcache[i]=0;assign arqos[i]=0;assign arprot[i]=0;
    end
    for(genvar i=0;i<2;i++) begin
        assign awcache[i]=0;assign awqos[i]=0;assign awprot[i]=0;
    end
    // Four-beat cache-shaped requests, one outstanding per direction. This
    // is bus competition, not a CPU renderer or an FPS model of the CPU.
    reg [5:0] cpu_counter=0;reg cpu_reading=0,cpu_writing=0,cpu_waiting=0;
    reg [1:0] cpu_beat=0;reg cpu_ar_pending=0,cpu_aw_pending=0;
    integer cpu_reads=0,cpu_writes=0;
    assign arvalid[0]=rst_n && cpu_ar_pending;
    assign araddr[0]=32'h100000;assign arid[0]=0;assign arlen[0]=3;assign arsize[0]=4;assign arburst[0]=1;
    assign rready[0]=1;
    assign awvalid[0]=rst_n && cpu_aw_pending;
    assign awaddr[0]=32'h110000;assign awid[0]=0;assign awlen[0]=3;assign awsize[0]=4;assign awburst[0]=1;
    assign wvalid[0]=cpu_writing;assign wlast[0]=cpu_beat==3;assign wdata[0]=0;assign wstrb[0]='1;assign bready[0]=1;
    always @(posedge clk) if(rst_n) begin
        cpu_counter<=cpu_counter+1'b1;
        if(cpu_counter==0 && !cpu_reading && !cpu_ar_pending) cpu_ar_pending<=1;
        if(cpu_counter==32 && !cpu_writing && !cpu_waiting && !cpu_aw_pending) cpu_aw_pending<=1;
        if(arvalid[0] && arready[0]) begin cpu_ar_pending<=0;cpu_reading<=1;end
        if(rvalid[0] && rlast[0]) begin cpu_reading<=0;cpu_reads<=cpu_reads+1;end
        if(awvalid[0] && awready[0]) begin cpu_aw_pending<=0;cpu_writing<=1;cpu_beat<=0;end
        if(wvalid[0] && wready[0]) begin
            cpu_beat<=cpu_beat+1'b1;
            if(wlast[0]) begin cpu_writing<=0;cpu_waiting<=1;end
        end
        if(bvalid[0]) begin cpu_waiting<=0;cpu_writes<=cpu_writes+1;end
    end
    integer captured_source[0:31];integer captures=0,publications=0,max_fifo=0;
    integer demo_frames=0,game_frames=0,demo_pixels=0,game_pixels=0;
    reg returned=0;reg [23:0] expected;integer f;reg [31:0] line_frame_id;
    always @(posedge pixel_clk) if(rst_n) begin
        if(dut.capture.start) begin
            captured_source[dut.capture.token_counter+1]=source_frame;captures=captures+1;
        end
        if(dut.publish_valid && dut.publish_ready) publications=publications+1;
        if(((dut.capture.write_binary-dut.capture.read_binary)&63)>max_fifo)
            max_fifo=(dut.capture.write_binary-dut.capture.read_binary)&63;
    end
    always @(negedge pixel_clk) if(rst_n && local_enabled) begin
        if(src_de && {wire_rgb[23:19],wire_rgb[15:10],wire_rgb[7:3]}!==
                      {src_rgb[23:19],src_rgb[15:10],src_rgb[7:3]})
            $fatal(1,"VIDEO_STATUS_CHANGED_RGB565_IMAGE");
        if(local_underflows || local_errors || dut.capture_errors || dut.underflows || dut.read_errors || dut.packet_errors)
            $fatal(1,"VIDEO_FAULT local=%d/%d capture=%d remote=%d/%d packet=%d fifo=%d",
                local_underflows,local_errors,dut.capture_errors,dut.underflows,dut.read_errors,dut.packet_errors,max_fifo);
        if(de) begin
            if(x==0 && y==0) line_frame_id=dut.front_id;
            if(dut.front_id!==line_frame_id) $fatal(1,"VIDEO_MODE_TEAR");
            expected=0;
            if(dut.front_id[31]) begin
                f=captured_source[dut.front_id[30:0]];
                expected=expand(color(x/2,y/2,f));game_pixels=game_pixels+1;
            end else begin
                if(x>=960) expected=expand(color(x-960,y,23));
                else if(dut.front_id!=0) expected=expand(color(x,y,captured_source[dut.front_id]));
                demo_pixels=demo_pixels+1;
            end
            if(rgb!==expected) $fatal(1,"VIDEO_PIXEL mode=%0d id=%0d x=%0d y=%0d got=%h expected=%h",
                dut.front_id[31],dut.front_id[30:0],x,y,rgb,expected);
            if(x==1919 && y==1079 && dut.front_id!=0) begin
                if(dut.front_id[31]) game_frames=game_frames+1;else demo_frames=demo_frames+1;
                if(!dut.front_id[31] && game_frames>=2) returned=1;
                $display("VIDEO_FRAME demo=%0d game=%0d captured=%0d published=%0d fifo_max=%0d",demo_frames,game_frames,captures,publications,max_fifo);
            end
        end
    end
    initial begin
        for(integer yy=0;yy<1080;yy++) for(integer xx=0;xx<960;xx++) begin
            ram.memory['h200000+(yy*960+xx)*2]=color(xx,yy,23)&255;
            ram.memory['h200000+(yy*960+xx)*2+1]=color(xx,yy,23)>>8;
        end
        repeat(5) @(negedge pixel_clk);rst_n=1;
        set_mode(0,1);
        repeat(2) @(negedge pixel_clk);source_enabled=1;
        repeat(12345) @(negedge pixel_clk);configure=1;
        @(negedge pixel_clk);configure=0;
        wait(source_frame==1 && src_y==100 && src_x==0);set_mode(1,2);
        wait(source_frame==3 && src_y==100 && src_x==0);set_mode(0,3);
        wait(returned);
        if(captures!=publications || dut.skipped>1 || cpu_reads<100 || cpu_writes<100)
            $fatal(1,"VIDEO_PROGRESS capture=%0d publish=%0d skipped=%0d cpu=%0d/%0d",captures,publications,dut.skipped,cpu_reads,cpu_writes);
        $display("VIDEO_SYSTEM_PASS demo_pixels=%0d game_pixels=%0d frames=%0d captures=%0d fifo_peak=%0d/32 cpu_reads=%0d cpu_writes=%0d returned=%0d",
            demo_pixels,game_pixels,demo_frames+game_frames,captures,max_fifo,cpu_reads,cpu_writes,returned);
        $finish;
    end
    initial begin #250000000;$fatal(1,"VIDEO_TIMEOUT");end
endmodule
