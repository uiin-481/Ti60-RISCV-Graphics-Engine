`timescale 1ns/1ps
`default_nettype none
module frame_system_tb #(parameter integer CORE_CLOCK_HZ=200000000,
                        parameter integer PIXEL_CLOCK_HZ=74250000, parameter integer RECT_LIST_MODE=0);
    reg clk=0,pixel_clk=0,rst_n=0;
    always #(500000000.0/CORE_CLOCK_HZ) clk=~clk;
    always #(500000000.0/PIXEL_CLOCK_HZ) pixel_clk=~pixel_clk;
    reg [15:0] s_paddr=0;
    reg s_psel=0,s_penable=0,s_pwrite=0;
    reg [31:0] s_pwdata=0;
    wire [31:0] s_prdata,m_prdata,m_pwdata;
    wire s_pready,s_pslverr,m_psel,m_penable,m_pwrite,m_pready,m_pslverr;
    wire [15:0] m_paddr;
    wire render_busy;wire [31:0] render_completed,render_result;
    frame_dispatch dut(.*);
    localparam READ_PORTS=2,LOAD_PROGRAM=0;
    `include "axi_shared_bus.svh"
    wire engine_select,display_select,platform_select,engine_ready,display_ready,platform_ready;
    wire engine_error,display_error,platform_error;
    wire [31:0] engine_data,display_data,platform_data;
    graphics_apb_decode decode(.paddr(m_paddr),.psel(m_psel),.penable(m_penable),
        .engine_select(engine_select),.display_select(display_select),.platform_select(platform_select),
        .engine_data(engine_data),.display_data(display_data),.platform_data(platform_data),
        .engine_ready(engine_ready),.display_ready(display_ready),.platform_ready(platform_ready),
        .engine_error(engine_error),.display_error(display_error),.platform_error(platform_error),
        .prdata(m_prdata),.pready(m_pready),.pslverr(m_pslverr));
    platform_apb platform(.clk(clk),.rst_n(rst_n),.buttons(9'b0),
        .paddr(m_paddr[15] ? m_paddr : {4'b0,m_paddr[11:0]}),.psel(platform_select),
        .penable(m_penable),.pwrite(m_pwrite),.pwdata(m_pwdata),
        .prdata(platform_data),.pready(platform_ready),.pslverr(platform_error),
        .events({30'b0,render_busy,1'b1}),.read_level(3'b0),.write_level(3'b0),
        .schedule_control(),.batch_quota(),.display_quota(),.max_wait());
    wire [27:0] engine_read_addr;
    wire [3:0] engine_read_id;
    assign araddr[1]={4'b0,engine_read_addr};
    assign arid[1]={4'b0,engine_read_id};
    assign arlock[1]=0; assign arcache[1]=0; assign arqos[1]=0; assign arprot[1]=0;
    wire [27:0] engine_addr;
    wire [3:0] engine_id;
    assign awaddr[1] = {4'b0, engine_addr};
    assign awid[1] = {4'b0, engine_id};

    assign awlock[1] = 0;
    assign awcache[1] = 0;
    assign awqos[1] = 0;
    assign awprot[1] = 0;

    Engine engine (
        .display_pressure(1'b0),
        .clk(clk), .rst_n(rst_n), .paddr(m_paddr), .psel(engine_select),
        .render_busy(render_busy), .render_completed(render_completed), .render_result(render_result),
        .penable(m_penable), .pwrite(m_pwrite), .pwdata(m_pwdata),
        .prdata(engine_data), .pready(engine_ready), .pslverr(engine_error),
        .m_axi_arid(engine_read_id), .m_axi_araddr(engine_read_addr), .m_axi_arlen(arlen[1]),
        .m_axi_arsize(arsize[1]), .m_axi_arburst(arburst[1]), .m_axi_arvalid(arvalid[1]),
        .m_axi_arready(arready[1]), .m_axi_rdata(rdata[1]), .m_axi_rid(rid[1][3:0]),
        .m_axi_rresp(rresp[1]), .m_axi_rvalid(rvalid[1]), .m_axi_rlast(rlast[1]), .m_axi_rready(rready[1]),
        .m_axi_awid(engine_id), .m_axi_awaddr(engine_addr),
        .m_axi_awlen(awlen[1]), .m_axi_awsize(awsize[1]),
        .m_axi_awburst(awburst[1]), .m_axi_awvalid(awvalid[1]),
        .m_axi_awready(awready[1]), .m_axi_wdata(wdata[1]),
        .m_axi_wstrb(wstrb[1]), .m_axi_wlast(wlast[1]),
        .m_axi_wvalid(wvalid[1]), .m_axi_wready(wready[1]),
        .m_axi_bid(bid[1][3:0]), .m_axi_bresp(bresp[1]),
        .m_axi_bvalid(bvalid[1]), .m_axi_bready(bready[1])
    );
    wire de,hsync,vsync,pixel_urgent;wire [23:0] rgb;wire [11:0] px,py;
    wire [27:0] display_addr;
    wire [3:0] display_id;
    assign araddr[0]={4'b0,display_addr}; assign arid[0]={4'b0,display_id};
    assign arlock[0]=0; assign arcache[0]=0; assign arqos[0]=0; assign arprot[0]=0;
    wire [15:0] pixel_paddr;
    wire pixel_psel,pixel_penable,pixel_pwrite,pixel_pready,pixel_pslverr;
    wire [31:0] pixel_pwdata,pixel_prdata,pixel_completed,pixel_result;
    wire pixel_render_busy;
    display_apb_cdc display_control (
        .core_clk(clk),.core_rst_n(rst_n),.pixel_clk(pixel_clk),.pixel_rst_n(rst_n),
        .s_paddr({4'b0,m_paddr[11:0]}),.s_psel(display_select),.s_penable(m_penable),
        .s_pwrite(m_pwrite),.s_pwdata(m_pwdata),.s_prdata(display_data),
        .s_pready(display_ready),.s_pslverr(display_error),
        .render_busy(render_busy),.render_completed(render_completed),.render_result(render_result),
        .p_paddr(pixel_paddr),.p_psel(pixel_psel),.p_penable(pixel_penable),
        .p_pwrite(pixel_pwrite),.p_pwdata(pixel_pwdata),.p_prdata(pixel_prdata),
        .p_pready(pixel_pready),.p_pslverr(pixel_pslverr),
        .p_render_busy(pixel_render_busy),.p_render_completed(pixel_completed),.p_render_result(pixel_result));
    wire pixel_arvalid,pixel_arready,pixel_rvalid,pixel_rlast,pixel_rready;
    wire [27:0] pixel_araddr;
    wire [3:0] pixel_arid,pixel_rid;
    wire [7:0] pixel_arlen;
    wire [2:0] pixel_arsize;
    wire [1:0] pixel_arburst,pixel_rresp;
    wire [127:0] pixel_rdata;
    display_apb #(.H_ACTIVE(16),.H_FRONT(16),.H_SYNC(8),.H_BACK(1200),
        .V_ACTIVE(8),.V_FRONT(4),.V_SYNC(2),.V_BACK(4),
        .H_POLARITY(1),.V_POLARITY(1),.CLOCK_HZ(74250000)) display (
        .clk(pixel_clk),.rst_n(rst_n),.pixel_ce(1'b1),.paddr(pixel_paddr),
        .psel(pixel_psel),.penable(pixel_penable),.pwrite(pixel_pwrite),.pwdata(pixel_pwdata),
        .prdata(pixel_prdata),.pready(pixel_pready),.pslverr(pixel_pslverr),
        .render_busy(pixel_render_busy),.render_completed(pixel_completed),.render_result(pixel_result),
        .de(de),.hsync(hsync),.vsync(vsync),.rgb(rgb),.pixel_x(px),.pixel_y(py),
        .urgent(pixel_urgent),
        .m_arvalid(pixel_arvalid),.m_arready(pixel_arready),.m_araddr(pixel_araddr),.m_arid(pixel_arid),
        .m_arlen(pixel_arlen),.m_arsize(pixel_arsize),.m_arburst(pixel_arburst),
        .m_rvalid(pixel_rvalid),.m_rlast(pixel_rlast),.m_rready(pixel_rready),
        .m_rdata(pixel_rdata),.m_rid(pixel_rid),.m_rresp(pixel_rresp));
    display_read_cdc display_memory (
        .pixel_clk(pixel_clk),.pixel_rst_n(rst_n),.core_clk(clk),.core_rst_n(rst_n),
        .s_arvalid(pixel_arvalid),.s_arready(pixel_arready),.s_araddr(pixel_araddr),.s_arid(pixel_arid),
        .s_arlen(pixel_arlen),.s_arsize(pixel_arsize),.s_arburst(pixel_arburst),
        .s_rvalid(pixel_rvalid),.s_rlast(pixel_rlast),.s_rready(pixel_rready),
        .s_rdata(pixel_rdata),.s_rid(pixel_rid),.s_rresp(pixel_rresp),
        .m_arvalid(arvalid[0]),.m_arready(arready[0]),.m_araddr(display_addr),.m_arid(display_id),
        .m_arlen(arlen[0]),.m_arsize(arsize[0]),.m_arburst(arburst[0]),
        .m_rvalid(rvalid[0]),.m_rlast(rlast[0]),.m_rready(rready[0]),
        .m_rdata(rdata[0]),.m_rid(rid[0][3:0]),.m_rresp(rresp[0]));
    task access(input bit write_access,input [15:0] address,input [31:0] value,input bit error_expected,output [31:0] data);
        begin
            @(negedge clk);s_psel=1;s_penable=0;s_paddr=address;s_pwrite=write_access;s_pwdata=value;
            @(negedge clk);s_penable=1;
            do @(posedge clk);while(!s_pready);
            data=s_prdata;if(s_pslverr!==error_expected) $fatal(1,"APB error mismatch addr=%h err=%b expected=%b",address,s_pslverr,error_expected);
            @(negedge clk);s_psel=0;s_penable=0;s_pwrite=0;
        end
    endtask
    reg [31:0] value,discard;
    task wr(input [15:0] address,input [31:0] data);access(1,address,data,0,discard);endtask
    task rd(input [15:0] address,output [31:0] data);access(0,address,0,0,data);endtask

    task submit_frame(input [31:0] kind,input [31:0] id,input [31:0] color);
        integer i;reg [31:0] d,table_address;
        begin
            table_address=32'h3fc0+((id-1)&1)*128;
            if(RECT_LIST_MODE) for(integer c=0;c<2;c++) for(integer word=0;word<16;word++) begin
                d=0;
                case(word) 0:d=1;10:d=16;11:d=8;12:d=c ? color : 16'h5678;14:d=255;default:d=0;endcase
                for(integer byte_index=0;byte_index<4;byte_index++)
                    ram.memory[table_address+c*64+word*4+byte_index]=d[byte_index*8+:8];
            end
            for(i=0;i<16;i=i+1) begin
                case(i)
                    0:d=RECT_LIST_MODE ? 3 : kind;1:d=id;2:d=RECT_LIST_MODE ? table_address : 0;
                    3:d=16;4:d=8;5:d=32;6:d=RECT_LIST_MODE ? 2 : color;
                    7:d=32'h1000;8:d=1;9:d=32'h1100;11:d=32'h1200;12:d=32'h1300;
                    default:d=0;
                endcase
                wr(16'h3100+i*4,d);
            end
            wr(16'h3010,1);
        end
    endtask
    localparam FRAME_PIXELS=(16+16+8+1200)*(8+4+2+4);
    localparam RENDER_HOLD=FRAME_PIXELS*1.2*CORE_CLOCK_HZ/PIXEL_CLOCK_HZ;
    // Scale a >one-refresh render to the short raster: a serialized renderer
    // would present only every second refresh; independent work should exceed it.
    always @* pause_w=render_busy && dut.cycle-dut.render_start<RENDER_HOLD;
    integer pixels1=0,pixels2=0,overlap=0;
    integer shown [1:6];
    integer published_frames=0;
    reg [63:0] first_time,last_time;
    real effective_fps;
    always @(posedge clk) if(rst_n && render_busy && dut.head==1 && display.front_id==0) overlap++;
    always @(posedge clk) if(rst_n && dut.state==dut.CHECK_RESULT && dut.seq_done && dut.seq_response!=0)
        $fatal(1,"Managed render failed frame=%0d result=%h flags=%h",dut.frame_id,dut.seq_response,engine.use_key);
    // Every Engine write must target a surface owned by the writer, even when
    // another completed surface is queued. Scanout only releases the old front
    // after all old DMA reads are drained and its line buffers invalidated.
    always @(posedge clk) if(rst_n && awvalid[1] && awready[1]) begin
        if(awaddr[1]<dut.back_base || awaddr[1]+(awlen[1]+1)*16>dut.back_limit)
            $fatal(1,"Renderer wrote outside its acquired surface");
        if(awaddr[1]==display.scanout.bases[display.scanout.front_buffer])
            $fatal(1,"Renderer wrote active front surface");
        if(display.scanout.ready_count!=0 && awaddr[1]==display.scanout.bases[display.scanout.ready_buffer0])
            $fatal(1,"Renderer overwrote pending surface");
    end
    reg [15:0] color;
    reg [23:0] expected;
    always @(negedge pixel_clk) if(rst_n && de && display.front_id!=0) begin
        color=display.front_id[0] ? 16'habcd : 16'h1234;
        expected={color[15:11],color[15:13],color[10:5],color[10:9],color[4:0],color[4:2]};
        if(rgb!==expected) $fatal(1,"Displayed pixel mismatch frame=%0d xy=%0d,%0d got=%h wanted=%h",display.front_id,px,py,rgb,expected);
        if(display.front_id==1) pixels1++;else pixels2++;
        if(display.front_id>6) $fatal(1,"Unknown frame id");
        shown[display.front_id]++;
    end
    always @(posedge clk) if(rst_n && dut.state==dut.PUBLISH && dut.seq_done && !dut.seq_error) begin
        published_frames++;
        for(integer i=0;i<128;i++) begin
            if({ram.peek(dut.back_base+i*2+1),ram.peek(dut.back_base+i*2)}!==
                (dut.frame_id[0] ? 16'habcd : 16'h1234)) $fatal(1,"Completed surface pixels mismatch");
        end
    end
    initial begin
        awvalid[0]=0;awaddr[0]=0;awid[0]=0;awlen[0]=0;awsize[0]=4;awburst[0]=1;
        awlock[0]=0;awcache[0]=0;awqos[0]=0;awprot[0]=0;
        wvalid[0]=0;wlast[0]=0;wdata[0]=0;wstrb[0]=0;bready[0]=1;
        for(integer i=0;i<256;i++) begin ram.memory[32'h200000+i]=0;ram.memory[32'h400000+i]=0;ram.memory[32'h600000+i]=0;end
        repeat(5) @(negedge clk);rst_n=1;
        wr(16'h0048,32'h1000);wr(16'h004c,32'h2000);
        // Prior raw rectangle state, including keyed-alpha flags, must not
        // change or reject a managed full-frame clear.
        wr(16'h0060,7);wr(16'h0064,3);wr(16'h0078,1);
        wr(16'h107c,32'h600000);wr(16'h1014,32'h200000);wr(16'h1018,32'h400000);wr(16'h101c,32'd32);wr(16'h1024,1);
        rd(16'h1008,value);if(!(value&1)) $fatal(1,"Display config");
        for(integer f=1;f<=6;f++) shown[f]=0;
        submit_frame(0,1,16'habcd);submit_frame(1,2,16'h1234);
        for(integer f=1;f<=6;f++) begin
            do rd(16'h3008,value); while(!(value&2));
            rd(16'h3200,value);if(value!=f) $fatal(1,"Frame token order");
            rd(16'h3204,value);if(value!=f) $fatal(1,"Frame id order");
            rd(16'h3208,value);if(value!=0) $fatal(1,"Frame result error %h",value);
            rd(16'h3244,value);if(value==0) $fatal(1,"Missing real Engine counter");
            rd(16'h3228,value);last_time[31:0]=value;
            rd(16'h322c,value);last_time[63:32]=value;
            if(f==1) first_time=last_time;
            wr(16'h3018,f);
            if(f<=4) submit_frame(f[0],f+2,f[0] ? 16'habcd : 16'h1234);
        end
        wait(shown[6]>=128);
        for(integer f=1;f<=6;f++) if(shown[f]<128) $fatal(1,"Incomplete displayed frame %0d",f);
        if(render_completed!=(RECT_LIST_MODE ? 6 : 9) || overlap==0 || published_frames!=6) $fatal(1,"Incomplete overlap checks");
        effective_fps=5.0*FRAME_PIXELS*60.0/(last_time-first_time);
        if(effective_fps<=40.0 || effective_fps>60.01) $fatal(1,"Presentation still serialized: %f",effective_fps);
        rd(16'h105c,value);if(value!=0) $fatal(1,"Underflow");
        rd(16'h1060,value);if(value!=0) $fatal(1,"Display read error");
        $display("FRAME_SYSTEM_PASS rect_list=%0d clocks=2 frames=6 pixels=%0d memory_pixels=768 render_tokens=%0d overlap_cycles=%0d normalized_present_fps=%0.3f errors=0",RECT_LIST_MODE,pixels1+pixels2,render_completed,overlap,effective_fps);$finish;
    end
    initial begin #10000000;$fatal(1,"Timeout state=%0d error=%h completed=%0d",dut.state,dut.error_code,render_completed);end
endmodule
`default_nettype wire
