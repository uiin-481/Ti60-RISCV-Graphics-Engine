`timescale 1ns/1ps
`default_nettype none
// 同一可综合系统RTL在Sapphire CPU模型上运行；仅DDR存储体为行为模型。
module soc_display_tb #(parameter SCENE=0, parameter GAME=0, parameter CORE_CLOCK_HZ=100000000, CPU_CLOCK_HZ=230769231);
    localparam W=GAME ? 320 : 256, H=GAME ? 180 : 4;
    localparam FRAMES=GAME ? 4 : 2;
    reg [15:0] game_pixels[0:4*320*180-1];
    reg [31:0] game_hashes[0:3];
    initial if (GAME) begin
        $readmemh("expected_game.mem",game_pixels);
        $readmemh("expected_hash.mem",game_hashes);
        // Guard row padding; CPU/Engine must only touch the visible frame.
        for(integer b=0;b<2;b++) for(integer y=0;y<H;y++) for(integer x=W*2;x<656;x++)
            ram.memory[(b ? 'h40000 : 'h20000)+y*656+x]=8'ha5;
    end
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


    graphics_soc #(.CORE_CLOCK_HZ(CORE_CLOCK_HZ),.H_ACTIVE(W),.H_FRONT(16),.H_SYNC(8),.H_BACK(8),
        .V_ACTIVE(H),.V_FRONT(2),.V_SYNC(2),.V_BACK(4)) dut (
        .buttons(9'b0),.cpu_clk(cpu_clk),.clk(clk),.async_reset(soc_async_reset),.fabric_reset_n(fabric_reset_n),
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
    integer cycles=0,pixels=0,publishes=0,shown_frames[0:FRAMES],row_pixels=0;
    integer engine_reads=0,display_reads=0,cpu_reads=0;
    reg previous_valid=0;
    reg [1:0] previous_front=0;
    reg [31:0] previous_token=0;
    reg [63:0] previous_time=0;
    reg done=0;
    initial begin
        for (integer i=0;i<=FRAMES;i++) shown_frames[i]=0;
        #200 reset=0;
        wait(ddr_reset_n); repeat(40) @(negedge clk); cal_done=1;
        #(GAME ? 300000000 : 20000000) $fatal(1,"CPU显示仿真超时");
    end
    always @(posedge clk) begin
        cycles++;
        if (!fabric_reset_n && (m_awvalid || m_wvalid || m_arvalid))
            $fatal(1,"DDR校准/CPU复位期间产生访存");
        if (rst_n) begin
            if (dut.rvalid[0] && dut.rready[0]) cpu_reads++;
            if (dut.rvalid[1] && dut.rready[1]) engine_reads++;
            if (dut.rvalid[2] && dut.rready[2]) display_reads++;
            if (dut.psel && dut.penable && dut.pready && dut.pslverr) $fatal(1,"CPU的APB访问出错 %x",dut.paddr);
            if (dut.display_select && dut.control_penable && dut.control_pwrite &&
                dut.control_pready && dut.control_paddr[11:0]==12'h038) begin
                if (dut.render_busy || dut.render_result!=0 || dut.display.publish_token!=dut.render_completed) $fatal(1,"CPU提前发布未完成帧");
                publishes++;
                if (GAME) begin
                    integer file_handle,addr,frame_id;
                    reg [31:0] authority_hash;
                    reg [15:0] actual;
                    frame_id=dut.display.publish_id;
                    if(frame_id!=publishes || frame_id>4) $fatal(1,"game frame ordering");
                    addr='h130000+(frame_id-1)*4;
                    authority_hash={ram.peek(addr+3),ram.peek(addr+2),ram.peek(addr+1),ram.peek(addr)};
                    if(authority_hash!==game_hashes[frame_id-1]) $fatal(1,"native/RISC-V authority mismatch frame=%0d got=%x expected=%x",frame_id,authority_hash,game_hashes[frame_id-1]);
                    file_handle=$fopen($sformatf("frame_%0d.hex",frame_id),"w");
                    if(!file_handle) $fatal(1,"cannot save actual game frame");
                    for(integer y=0;y<H;y++) for(integer x=0;x<W;x++) begin
                        addr=dut.display.back_base+y*656+x*2;
                        actual={ram.peek(addr+1),ram.peek(addr)};
                        if(actual!==game_pixels[(frame_id-1)*W*H+y*W+x])
                            $fatal(1,"game DDR pixel mismatch frame=%0d x=%0d y=%0d got=%x",frame_id,x,y,actual);
                        $fdisplay(file_handle,"%04x",actual);
                    end
                    $fclose(file_handle);
                end
            end
            // Writer ownership is independent of another queued surface's flip.
            if ((!GAME || dut.display.enabled) && dut.awvalid[1] && dut.awready[1] && (!dut.display.scanout.back_free ||
                dut.awaddr[1]<dut.display.back_base || dut.awaddr[1]+(dut.awlen[1]+1)*16>dut.display.back_limit))
                $fatal(1,"CPU驱动未将绘图限制在空闲后台");
        end
    end
    always @(posedge pixel_clk) begin
        #1;
        if (pixel_rst_n) begin
            if (dut.display.front_buffer!=previous_front &&
                (!dut.display.scanout.vblank || dut.display.scanout.dma_state!=0 || dut.display.scanout.line_valid!=0))
                $fatal(1,"CPU路径换帧违反显示所有权");
            if (previous_valid && dut.display.presented_token==previous_token && dut.display.first_presented_time!=previous_time)
                $fatal(1,"重复扫描改写首次呈现时间");
            if (dut.display.underflow_frames || dut.display.read_errors) $fatal(1,"CPU联合运行发生显示错误");
            if (de) begin
                reg [15:0] wanted;
                reg [23:0] expected;
                if(GAME) begin
                    if(dut.display.scanout.presented_frame_id>4) $fatal(1,"unexpected game frame id");
                    wanted=dut.display.scanout.presented_frame_id==0 ? 0 :
                        game_pixels[(dut.display.scanout.presented_frame_id-1)*W*H+py*W+px];
                end else case (dut.display.scanout.presented_frame_id)
                    100: wanted=16'h001f;
                    101: wanted=16'h07e0;
                    102: wanted=16'hf800 | ((px+py)&31);
                    default: $fatal(1,"错误的输出帧号");
                endcase
                expected={wanted[15:11],wanted[15:13],wanted[10:5],wanted[10:9],wanted[4:0],wanted[4:2]};
                if (!dut.display.scanout.video_good || rgb!==expected) $fatal(1,"CPU绘制后的显示像素错误 frame=%0d x=%0d y=%0d",dut.display.scanout.presented_frame_id,px,py);
                if (px==0 && py==0) row_pixels=0;
                row_pixels++; pixels++;
                if (px==W-1 && py==H-1) begin
                    if (row_pixels!=W*H) $fatal(1,"输出帧不完整");
                    shown_frames[dut.display.scanout.presented_frame_id-(GAME ? 0 : 100)]++;
                end
            end
        end
        previous_front=dut.display.front_buffer; previous_token=dut.display.presented_token;
        previous_time=dut.display.first_presented_time; previous_valid=dut.display.presented_valid;
    end
    reg [7:0] uart_byte;
    string uart_line="";
    initial forever begin
        @(negedge uart_tx); #(500000000.0/115200.0);
        if (uart_tx!==0) $fatal(1,"UART起始位错误");
        for (integer i=0;i<8;i++) begin #(1000000000.0/115200.0); uart_byte[i]=uart_tx; end
        #(1000000000.0/115200.0); if (uart_tx!==1) $fatal(1,"UART停止位错误");
        if (uart_byte==10) begin
            $display("CPU_UART: %s",uart_line);
            if (uart_line.len()>=13 && uart_line.substr(0,12)=="SOC_GAME_FAIL") $fatal(1,"CPU游戏程序报告失败");
            if (GAME && uart_line.len()>=13 && uart_line.substr(0,12)=="SOC_GAME_PASS") begin
                if (publishes!=4 || dut.engine.accepted!=5 || dut.engine.completed!=5 ||
                    dut.display.last_token!=5 || !dut.engine.cache_requests || !dut.engine.pair_cycles)
                    $fatal(1,"incomplete game render evidence");
                for(integer f=0;f<=4;f++) if(!shown_frames[f]) $fatal(1,"missing complete displayed game frame %0d",f);
                for(integer b=0;b<2;b++) for(integer y=0;y<H;y++) for(integer x=W*2;x<656;x++)
                    if(ram.peek((b ? 'h40000 : 'h20000)+y*656+x)!==8'ha5) $fatal(1,"game row guard changed");
                $display("SOC_GAME_PASS cycles=%0d publishes=%0d pixels=%0d engine_reads=%0d display_reads=%0d cpu_reads=%0d tmds_pixels=%0d",cycles,publishes,pixels,engine_reads,display_reads,cpu_reads,tmds_pixels);
                done=1; $finish;
            end
            if (uart_line.len()>=16 && uart_line.substr(0,15)=="SOC_DISPLAY_FAIL") $fatal(1,"CPU显示程序报告失败");
            if (uart_line.len()>=16 && uart_line.substr(0,15)=="SOC_DISPLAY_PASS") begin
                if (publishes!=2 || dut.engine.accepted!=(SCENE ? 3 : 2) || dut.engine.completed!=(SCENE ? 3 : 2) || dut.display.last_token!=(SCENE ? 3 : 2) ||
                    // 256x4 RGB565复制使用128位中段，一拍覆盖8个像素。
                    shown_frames[0]==0 || shown_frames[1]==0 || shown_frames[2]==0 || (SCENE ? engine_reads==0 : engine_reads!=W*H/8) || tmds_pixels<1024 || tmds_controls==0)
                    $fatal(1,"CPU render evidence incomplete publishes=%0d accepted=%0d completed=%0d presented=%0d frames=%0d/%0d/%0d reads=%0d tmds=%0d/%0d",
                        publishes,dut.engine.accepted,dut.engine.completed,dut.display.presented_token,
                        shown_frames[0],shown_frames[1],shown_frames[2],engine_reads,tmds_pixels,tmds_controls);
                for (integer buffer_index=0;buffer_index<3;buffer_index++)
                    for (integer i=0;i<1088;i++) begin
                        integer x,y,address;
                        reg [15:0] wanted;
                        x=i%272; y=i/272; address=(buffer_index==0 ? 32'h8000 : buffer_index==1 ? 32'h9000 : 32'hf000)+i*2;
                        wanted=x>=256 ? 16'ha55a : buffer_index==0 ? 16'h001f : buffer_index==1 ? 16'h07e0 : (16'hf800|((x+y)&31));
                        if ({ram.peek(address+1),ram.peek(address)}!==wanted) $fatal(1,"最终帧/行填充保护错误 %x",address);
                    end
                $display("SOC_DISPLAY_PASS cycles=%0d publishes=%0d pixels=%0d frames=%0d/%0d/%0d engine_reads=%0d display_reads=%0d cpu_reads=%0d tmds_pixels=%0d tmds_controls=%0d",cycles,publishes,pixels,shown_frames[0],shown_frames[1],shown_frames[2],engine_reads,display_reads,cpu_reads,tmds_pixels,tmds_controls);
                if(SCENE && (dut.engine.cache_requests==0 || dut.engine.pair_cycles==0)) $fatal(1,"scene path absent");
                done=1; $finish;
            end
            uart_line="";
        end else uart_line={uart_line,uart_byte};
    end
endmodule
`default_nettype wire

