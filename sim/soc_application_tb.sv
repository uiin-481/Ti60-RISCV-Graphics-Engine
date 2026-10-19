`timescale 1ns/1ps
`default_nettype none
module soc_application_tb #(parameter LIVE=0, CORE_CLOCK_HZ=100000000, CPU_CLOCK_HZ=230769231);
    localparam W=320,H=180;
    reg [8:0] buttons=0;
    reg cpu_clk=0;
    always #(500000000.0/CPU_CLOCK_HZ) cpu_clk=~cpu_clk;
    reg clk=0, reset=1, cal_done=0;
    always #(500000000.0/CORE_CLOCK_HZ) clk=~clk;
    wire cpu_reset, memory_reset, uart_tx, soc_async_reset, ddr_reset_n, fabric_reset_n;
    wire rst_n=fabric_reset_n && !cpu_reset && !memory_reset;
    localparam LOAD_PROGRAM=1;
    reg pixel_clk=0;
    initial begin #1.7; forever #(500000000.0/74250000.0) pixel_clk=~pixel_clk; end
    wire pixel_rst_n;
    wire [9:0] tmds0,tmds1,tmds2,tmdsclk;
    wire tx_oe,tx_reset;
    wire [31:0] tmds_pixels,tmds_controls;
    wire de,hsync,vsync;
    wire [23:0] rgb;
    wire [11:0] px,py;
    system_reset #(.HOLD_CYCLES(8)) startup (
        .clk(clk),.async_reset(reset),.cal_done(cal_done),
        .cpu_reset(cpu_reset),.memory_reset(memory_reset),
        .ddr_reset_n(ddr_reset_n),.soc_async_reset(soc_async_reset),.fabric_reset_n(fabric_reset_n));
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


    graphics_soc #(.CORE_CLOCK_HZ(CORE_CLOCK_HZ),.H_ACTIVE(W),.H_FRONT(1070),.H_SYNC(40),.H_BACK(220),
        .V_ACTIVE(H),.V_FRONT(565),.V_SYNC(5),.V_BACK(0)) dut (
        .buttons(buttons),.cpu_clk(cpu_clk),.clk(clk),.async_reset(soc_async_reset),.fabric_reset_n(fabric_reset_n),
        .cpu_reset(cpu_reset),.memory_reset(memory_reset),.uart_rx(1'b1),.uart_tx(uart_tx),
        .gpio_in(4'b0),.gpio_out(),.gpio_oe(),.spi_d0_in(1'b1),.spi_d1_in(1'b1),
        .spi_clk(),.spi_cs(),.spi_d0_out(),.spi_d1_out(),.spi_d0_oe(),.spi_d1_oe(),
        .jtag_tck(1'b0),.jtag_tdi(1'b0),.jtag_enable(1'b0),.jtag_capture(1'b0),
        .jtag_shift(1'b0),.jtag_update(1'b0),.jtag_reset(1'b0),.jtag_tdo(),
        .pixel_clk(pixel_clk),.pixel_rst_n(pixel_rst_n),.de(de),.hsync(hsync),.vsync(vsync),.rgb(rgb),.px(px),.py(py),
        .m_awvalid(m_awvalid),
        .m_awready(m_awready),
        .m_awaddr(m_awaddr),
        .m_awid(m_awid),
        .m_awlen(m_awlen),
        .m_awsize(m_awsize),
        .m_awburst(m_awburst),
        .m_awlock(m_awlock),
        .m_awcache(m_awcache),
        .m_awqos(m_awqos),
        .m_awprot(m_awprot),
        .m_wvalid(m_wvalid),
        .m_wlast(m_wlast),
        .m_wready(m_wready),
        .m_wdata(m_wdata),
        .m_wstrb(m_wstrb),
        .m_bvalid(m_bvalid),
        .m_bready(m_bready),
        .m_bid(m_bid),
        .m_bresp(m_bresp),
        .m_arvalid(m_arvalid),
        .m_arready(m_arready),
        .m_araddr(m_araddr),
        .m_arid(m_arid),
        .m_arlen(m_arlen),
        .m_arsize(m_arsize),
        .m_arburst(m_arburst),
        .m_arlock(m_arlock),
        .m_arcache(m_arcache),
        .m_arqos(m_arqos),
        .m_arprot(m_arprot),
        .m_rvalid(m_rvalid),
        .m_rready(m_rready),
        .m_rdata(m_rdata),
        .m_rid(m_rid),
        .m_rresp(m_rresp),
        .m_rlast(m_rlast));
axi128_memory #(.LOAD_PROGRAM(LOAD_PROGRAM)) ram (
    .clk(clk), .rst_n(ddr_reset_n),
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
    hdmi_tx video_output (.pixel_clk(pixel_clk),.rst_n(pixel_rst_n),
        .de(de),.hsync(hsync),.vsync(vsync),.rgb(rgb),
        .tmds_data0_o(tmds0),.tmds_data1_o(tmds1),.tmds_data2_o(tmds2),
        .tmds_clk_o(tmdsclk),.tx_oe(tx_oe),.tx_reset(tx_reset));
    tmds_checker video_check (.pixel_clk(pixel_clk),.rst_n(pixel_rst_n),
        .de(de),.hsync(hsync),.vsync(vsync),.rgb(rgb),
        .data0(tmds0),.data1(tmds1),.data2(tmds2),.clock_word(tmdsclk),
        .tx_oe(tx_oe),.tx_reset(tx_reset),.checked_pixels(tmds_pixels),.checked_controls(tmds_controls));

    integer cycles=0,publishes=0,pixels=0,full_frames=0;
    reg done=0;
    function automatic [31:0] word(input integer address);
        word={ram.peek(address+3),ram.peek(address+2),ram.peek(address+1),ram.peek(address)};
    endfunction
    task automatic dump(input string name,input integer address,input integer length);
        integer f;
        f=$fopen(name,"w");
        for(integer i=0;i<length;i++) $fdisplay(f,"%02x",ram.peek(address+i));
        $fclose(f);
    endtask
    initial begin
        #200 reset=0;
        wait(ddr_reset_n);repeat(40) @(negedge clk);cal_done=1;
        #1000000000 $fatal(1,"application simulated-time timeout");
    end
    // Physical logical inputs enter the real two-stage synchronizer and 5ms debounce.
    initial if(LIVE) begin
        while(word('hd10000)<2) repeat(1024) @(posedge clk); buttons=9'd34; // right + shoot
        while(word('hd10000)<5) repeat(1024) @(posedge clk); buttons=9'd128; // pause
        while(word('hd10000)<8) repeat(1024) @(posedge clk); buttons=0;
        while(word('hd10000)<10) repeat(1024) @(posedge clk); buttons=9'd128; // resume
        while(word('hd10000)<12) repeat(1024) @(posedge clk); buttons=0;
        while(word('hd10000)<14) repeat(1024) @(posedge clk); buttons=9'd256; // restart
        while(word('hd10000)<16) repeat(1024) @(posedge clk); buttons=0;
        while(word('hd10000)<18) repeat(1024) @(posedge clk);
        repeat(2000000) @(posedge clk);
        if(publishes<4 || full_frames<4) $fatal(1,"runtime did not present enough frames");
        dump("runtime_trace.hex",'hd00000,18*32);
        dump("runtime_inputs.hex",'hc00000+64,18*16);
        $display("LIVE_PASS cycles=%0d publishes=%0d full_frames=%0d tmds=%0d",cycles,publishes,full_frames,tmds_pixels);
        done=1;$finish;
    end
    always @(posedge clk) begin
        cycles++;
        if(cycles%1000000==0) $display("APP_PROGRESS cycles=%0d reset=%b publishes=%0d inputs=%0d ar=%x",cycles,rst_n,publishes,word('hd10000),m_araddr);
        if(rst_n) begin
            if(dut.psel && dut.penable && dut.pready && dut.pslverr) $fatal(1,"APB error %x",dut.paddr);
            if(dut.display_select && dut.control_penable && dut.control_pwrite &&
               dut.control_pready && dut.control_paddr[11:0]==12'h038) begin
                publishes++;
                if(!LIVE) begin
                    if(dut.display.publish_id!=publishes || publishes>8) $fatal(1,"benchmark order");
                    if(publishes<=4 && dut.engine.accepted!=0) $fatal(1,"software backend issued drawing commands");
                    dump($sformatf("frame_%0d.hex",publishes),dut.display.back_base,W*H*2);
                    dump($sformatf("instances_%0d.hex",publishes),'h810400,64*16);
                    if(publishes==1) begin dump("assets.hex",'h810000,26*32);dump("textures.hex",'h800000,49152);end
                end
            end
            if(dut.display.enabled && dut.awvalid[1] && dut.awready[1] &&
               (!dut.display.scanout.back_free ||
                dut.awaddr[1]<dut.display.back_base || dut.awaddr[1]+(dut.awlen[1]+1)*16>dut.display.back_limit))
                $fatal(1,"engine writes displayed or frozen buffer");
        end
    end
    reg [1:0] old_front=0;
    always @(posedge pixel_clk) begin
        #1;
        if(pixel_rst_n) begin
            if(dut.display.front_buffer!=old_front &&
               (!dut.display.scanout.vblank || dut.display.scanout.dma_state!=0 || dut.display.scanout.line_valid!=0))
                $fatal(1,"unsafe frame switch");
            if(dut.display.underflow_frames || dut.display.read_errors) $fatal(1,"display fault");
            if(de) begin
                integer address;
                reg [15:0] color;
                reg [23:0] expected;
                address=dut.display.scanout.bases[dut.display.front_buffer]+(py*W+px)*2;
                color={ram.peek(address+1),ram.peek(address)};
                expected={color[15:11],color[15:13],color[10:5],color[10:9],color[4:0],color[4:2]};
                if(!dut.display.scanout.video_good || rgb!==expected) $fatal(1,"scanout mismatch %d %d",px,py);
                pixels++;
                if(px==W-1 && py==H-1) full_frames++;
            end
        end
        old_front=dut.display.front_buffer;
    end
    reg [7:0] uart_byte;
    string uart_line="";
    initial forever begin
        @(negedge uart_tx); #(500000000.0/115200);
        if(uart_tx!==0) $fatal(1,"UART start");
        for(integer i=0;i<8;i++) begin #(1000000000.0/115200);uart_byte[i]=uart_tx;end
        #(1000000000.0/115200);if(uart_tx!==1) $fatal(1,"UART stop");
        if(uart_byte==10) begin
            $display("CPU_UART: %s",uart_line);
            if((uart_line.len()>=10 && uart_line.substr(0,9)=="BENCH_FAIL") ||
               (uart_line.len()>=18 && uart_line.substr(0,17)=="GAME_RUNTIME_ERROR")) $fatal(1,"firmware error");
            if(!LIVE && uart_line.len()>=10 && uart_line.substr(0,9)=="BENCH_PASS") begin
                if(publishes!=8 || dut.engine.accepted!=4 || dut.engine.completed!=4 || full_frames<8)
                    $fatal(1,"benchmark coverage");
                $display("BENCH_PASS cycles=%0d publishes=%0d full_frames=%0d pixels=%0d tmds=%0d",cycles,publishes,full_frames,pixels,tmds_pixels);
                done=1;$finish;
            end
            uart_line="";
        end else if(uart_byte!=13) uart_line={uart_line,uart_byte};
    end
endmodule
`default_nettype wire
