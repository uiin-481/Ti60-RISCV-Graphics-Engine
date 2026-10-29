`timescale 1ns/1ps
`default_nettype none
`include "engine_regs.vh"
module display_tb;
    localparam READ_PORTS=3, LOAD_PROGRAM=0;
    localparam BASE0=32'h1ff0, BASE1=32'h4ff0, BASE2=32'hbff0, WIDTH=256, HEIGHT=4, STRIDE=544;
    localparam SPAN=(HEIGHT-1)*STRIDE+WIDTH*2;
    reg clk=0,rst_n=0,pixel_ce=0;
    always #5 clk=~clk;
    always @(negedge clk) pixel_ce=~pixel_ce;
    `include "axi_shared_bus.svh"
    reg psel=0,penable=0,pwrite=0;
    reg [15:0] paddr=0;
    reg [31:0] pwdata=0;
    wire [31:0] prdata,render_completed,render_result;
    wire pready,pslverr,render_busy;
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
        .clk(clk), .rst_n(rst_n), .paddr(paddr), .psel(psel),
        .penable(penable), .pwrite(pwrite), .pwdata(pwdata),
        .prdata(prdata), .pready(pready), .pslverr(pslverr),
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
        .m_axi_bvalid(bvalid[1]), .m_axi_bready(bready[1]),
        .render_busy(render_busy), .render_completed(render_completed), .render_result(render_result)
    );
    reg configure=0,publish_valid=0;
    reg [31:0] cfg1=BASE0,publish_token=0,publish_frame_id=0;
    wire enabled,config_error,publish_ready,back_available,release_event,presented_event;
    wire [1:0] front_buffer;
    wire [31:0] back_base,front_frame_id,presented_frame_id,repeat_frames,underflow_frames,read_errors;
    wire [63:0] accepted_time,presented_time;
    wire de,hsync,vsync;
    wire [23:0] rgb;
    wire [11:0] px,py;
    wire [27:0] display_addr;
    wire [3:0] display_id;
    assign araddr[2]={4'b0,display_addr}; assign arid[2]={4'b0,display_id};
    assign arlock[2]=0; assign arcache[2]=0; assign arqos[2]=0; assign arprot[2]=0;
    frame_scanout #(.H_ACTIVE(WIDTH),.H_FRONT(16),.H_SYNC(8),.H_BACK(8),
        .V_ACTIVE(HEIGHT),.V_FRONT(2),.V_SYNC(2),.V_BACK(4)) display (
        .clk(clk),.rst_n(rst_n),.pixel_ce(pixel_ce),.configure(configure),
        .buffer0(BASE0),.buffer1(cfg1),.buffer2(BASE2),.stride(STRIDE),.initial_frame_id(32'd10),
        .enabled(enabled),.urgent(),.config_error(config_error),.publish_valid(publish_valid),
        .publish_token(publish_token),.publish_frame_id(publish_frame_id),
        .render_busy(render_busy),.render_completed(render_completed),.render_result(render_result),
        .publish_ready(publish_ready),.back_available(back_available),.back_base(back_base),
        .front_buffer(front_buffer),.release_event(release_event),.front_frame_id(front_frame_id),
        .presented_frame_id(presented_frame_id),.presented_event(presented_event),
        .accepted_time(accepted_time),.presented_time(presented_time),.repeat_frames(repeat_frames),
        .underflow_frames(underflow_frames),.read_errors(read_errors),.de(de),.hsync(hsync),.vsync(vsync),
        .rgb(rgb),.pixel_x(px),.pixel_y(py),.m_arvalid(arvalid[2]),.m_arready(arready[2]),
        .m_araddr(display_addr),.m_arid(display_id),.m_arlen(arlen[2]),.m_arsize(arsize[2]),
        .m_arburst(arburst[2]),.m_rvalid(rvalid[2]),.m_rlast(rlast[2]),.m_rready(rready[2]),
        .m_rdata(rdata[2]),.m_rid(rid[2][3:0]),.m_rresp(rresp[2]));

    // CPU主口持续读缓存行，校验完整ID和返回数据；另外两路来自真实渲染/扫描模块。
    reg cpu_pending=0;
    assign arvalid[0]=rst_n && !cpu_pending;
    assign araddr[0]=32'h10000; assign arid[0]=8'ha5; assign arlen[0]=3;
    assign arsize[0]=4; assign arburst[0]=1; assign arlock[0]=0;
    assign arcache[0]=0; assign arqos[0]=0; assign arprot[0]=0; assign rready[0]=1;
    assign awvalid[0]=0; assign awaddr[0]=0; assign awid[0]=0; assign awlen[0]=0;
    assign awsize[0]=4; assign awburst[0]=1; assign awlock[0]=0;
    assign awcache[0]=0; assign awqos[0]=0; assign awprot[0]=0;
    assign wvalid[0]=0; assign wdata[0]=0; assign wstrb[0]=0; assign wlast[0]=1; assign bready[0]=1;
    integer cpu_reads=0,engine_reads=0,display_reads=0,three_outstanding_cycles=0,pixels=0,frames=0;
    integer engine_read_bytes=0,engine_requested_beats=0;
    // 每端口在途读突发数：复制核心预读时同一端口可有多笔读同时在途。
    integer active_reads [0:2] = '{0,0,0};
    integer held_front,old_underflows,old_errors;
    reg allow_faults=0, inject_display_error=0, done=0;
    reg fault_observed=0;
    integer blank_prefetch_cycles=0;
    // A released line buffer starts filling in horizontal blanking, before
    // visible pixels of the next line. Its deadline service must already apply.
    always @(posedge clk) if(rst_n && !display.active && !display.vblank &&
        display.fetch_row>=2 && display.dma_state!=0 && !display.flushing && !display.frame_fault) begin
        blank_prefetch_cycles++;
        if(!display.urgent) $fatal(1,"horizontal blank prefetch lost deadline priority");
    end
    reg [23:0] first_fault_xy;
    reg [31:0] first_fault_frame;
    always @(posedge clk) if(rst_n && pixel_ce && display.active &&
                            !display.current_line_ready && !display.frame_fault && underflow_frames==0) begin
        first_fault_xy={display.y,display.x}; first_fault_frame=front_frame_id;
        #1;
        if(display.fault_scan[23:0]!==first_fault_xy || display.fault_frame_id!==first_fault_frame)
            $fatal(1,"first underflow position not captured");
        fault_observed=1;
    end
    reg hold_ar=0;
    reg [1:0] previous_front=0;
    reg [39:0] saved_ar;
    wire [31:0] front_base=front_buffer==0 ? BASE0 : front_buffer==1 ? BASE1 : BASE2;
    always @(negedge clk)
        inject_rresp=inject_display_error && m_araddr>=front_base && m_araddr<front_base+SPAN ? 2'b10 : 2'b00;
    always @(posedge clk) begin
        if (!rst_n) begin cpu_pending<=0; for(integer q=0;q<3;q++) active_reads[q]<=0; end
        else begin
            if (arvalid[0] && arready[0]) cpu_pending<=1;
            if (rvalid[0]) begin
                if (rid[0]!=8'ha5 || rresp[0]!=0 || rdata[0]!=0) $fatal(1,"CPU竞争读结果错误");
                cpu_reads++;
                if (rlast[0]) cpu_pending<=0;
            end
            if (rvalid[1] && rready[1]) engine_reads++;
            if (arvalid[1] && arready[1]) begin
                engine_requested_beats += int'(arlen[1])+1;
                engine_read_bytes += (int'(arlen[1])+1)*(1 << arsize[1]);
            end
            if (rvalid[2] && rready[2]) display_reads++;
            // A queue may accept AR before the other two ARVALIDs rise. Measure
            // overlapping accepted work, not simultaneous unaccepted requests.
            for(integer q=0;q<3;q++) begin
                case({arvalid[q] && arready[q],rvalid[q] && rready[q] && rlast[q]})
                    2'b10: active_reads[q]<=active_reads[q]+1;
                    2'b01: active_reads[q]<=active_reads[q]-1;
                    default: ;
                endcase
            end
            if (active_reads[0]>0 && active_reads[1]>0 && active_reads[2]>0) three_outstanding_cycles++;
            if (hold_ar && (!arvalid[2] || {araddr[2],arlen[2]}!==saved_ar)) $fatal(1,"扫描AR背压不稳定");
            if (arvalid[2] && arready[2]) begin
                integer offset;
                offset=araddr[2]-(front_buffer==0 ? BASE0 : front_buffer==1 ? BASE1 : BASE2);
                if (arsize[2]!=4 || (int'(araddr[2][11:0])+(int'(arlen[2])+1)*16)>4096 || offset<0 || offset/STRIDE>=HEIGHT ||
                    offset%STRIDE+(arlen[2]+1)*16>WIDTH*2) $fatal(1,"扫描读出行有效范围");
            end
            if (awvalid[1] && awready[1] &&
                (awaddr[1]<back_base || awaddr[1]+(awlen[1]+1)*16>back_base+SPAN || !display.back_free))
                $fatal(1,"渲染写入非空闲后台");
        end
        hold_ar<=rst_n && arvalid[2] && !arready[2]; saved_ar<={araddr[2],arlen[2]};
        #1;
        if (rst_n) begin
            if (front_buffer!=previous_front && (!display.vblank || display.dma_state!=0 || !release_event || display.line_valid!=0))
                $fatal(1,"旧事务/行缓冲未清空或可见区换帧");
            if (presented_event) begin
                frames++;
                if (px!=0 || py!=0 || !de || (presented_frame_id!=10 && presented_time<=accepted_time))
                    $fatal(1,"呈现事件与首像素/接纳时间不一致");
            end
            if (pixel_ce && de && display.video_good) begin
                reg [15:0] wanted;
                reg [23:0] wanted_rgb;
                case (presented_frame_id)
                    10: wanted=16'h1000 ^ (py*WIDTH+px);
                    11: wanted=16'h07e0;
                    12: wanted=16'hf800;
                    default: $fatal(1,"未知呈现帧号");
                endcase
                wanted_rgb={wanted[15:11],wanted[15:13],wanted[10:5],wanted[10:9],wanted[4:0],wanted[4:2]};
                if (rgb!==wanted_rgb) $fatal(1,"像素/色序/换帧错误 id=%0d x=%0d y=%0d got=%x expected=%x",presented_frame_id,px,py,rgb,wanted_rgb);
                pixels++;
            end
            if (!allow_faults && (underflow_frames!=0 || read_errors!=0)) $fatal(1,"正常竞争访问发生显示故障");
        end
        previous_front=front_buffer;
    end
    task automatic apb_write(input [15:0] address,input [31:0] data);
        integer access_cycles;
        @(negedge clk); psel=1; penable=0; pwrite=1; paddr=address; pwdata=data;
        @(negedge clk); penable=1;
        access_cycles=0;
        do begin @(posedge clk); access_cycles++; if(access_cycles>128) $fatal(1,"APB_TIMEOUT"); end while(!pready);
        if ( pslverr) $fatal(1,"APB提交失败");
        @(negedge clk); psel=0; penable=0; pwrite=0;
    endtask
    task automatic render(input integer op,input [15:0] color);
        if (!back_available) $fatal(1,"未取得后台所有权");
        apb_write(`ENGINE_REG_WINDOW_BASE,back_base); apb_write(`ENGINE_REG_WINDOW_LIMIT,back_base+SPAN);
        apb_write(`ENGINE_REG_DST,back_base); apb_write(`ENGINE_REG_DST_STRIDE,STRIDE);
        apb_write(`ENGINE_REG_DST_SURFACE_WIDTH,WIDTH); apb_write(`ENGINE_REG_DST_SURFACE_HEIGHT,HEIGHT);
        apb_write(`ENGINE_REG_WIDTH,WIDTH); apb_write(`ENGINE_REG_HEIGHT,HEIGHT);
        apb_write(`ENGINE_REG_OP,op); apb_write(`ENGINE_REG_COLOR,{16'b0,color});
        if (op==2) begin
            apb_write(`ENGINE_REG_SRC,32'h8000); apb_write(`ENGINE_REG_SRC_STRIDE,WIDTH*2);
            apb_write(`ENGINE_REG_SRC_SURFACE_WIDTH,WIDTH); apb_write(`ENGINE_REG_SRC_SURFACE_HEIGHT,HEIGHT);
            apb_write(`ENGINE_REG_SRC_WINDOW_BASE,32'h8000); apb_write(`ENGINE_REG_SRC_WINDOW_LIMIT,32'h8000+WIDTH*HEIGHT*2);
        end
        apb_write(`ENGINE_REG_SUBMIT,1);
    endtask
    task automatic publish(input [31:0] token,input [31:0] id);
        @(negedge clk); publish_token=token; publish_frame_id=id; publish_valid=1;
        do @(posedge clk); while (!publish_ready);
        @(negedge clk); publish_valid=0;
    endtask
    initial begin
        for (integer row=0;row<HEIGHT;row++) for (integer col=0;col<WIDTH;col++) begin
            reg [15:0] value;
            value=16'h1000 ^ (row*WIDTH+col);
            ram.memory[BASE0+row*STRIDE+col*2]=value[7:0]; ram.memory[BASE0+row*STRIDE+col*2+1]=value[15:8];
            ram.memory[32'h8000+row*WIDTH*2+col*2]=8'h00; ram.memory[32'h8001+row*WIDTH*2+col*2]=8'hf8;
        end
        repeat(5) @(negedge clk); rst_n=1;
        configure=1; @(negedge clk); configure=0;
        wait(config_error || enabled);
        if (!config_error || enabled) $fatal(1,"重叠帧缓存配置未拒绝");
        cfg1=BASE1; @(negedge clk); configure=1; @(negedge clk); configure=0;
        wait(presented_event && presented_frame_id==10);
        pause_w=1; render(1,16'h07e0);
        publish_token=1; publish_frame_id=11;
        repeat(20) begin @(negedge clk); if (publish_ready || !render_busy) $fatal(1,"未完成绘制可发布"); end
        pause_w=0; wait(render_completed==1 && !render_busy);
        publish(1,11);
        if (!back_available || back_base!=BASE2) $fatal(1,"第三图面未供下一帧绘制");
        wait(presented_event && presented_frame_id==11);
        wait(repeat_frames>=1); // 没有新帧时必须重复完整旧帧。
        if (!front_buffer) $fatal(1,"无发布却自动换帧");
        render(2,0);
        wait(render_completed==2 && !render_busy);
        publish_token=1; #1; if (publish_ready) $fatal(1,"旧令牌可重复发布");
        // 将真实显示读挂起到消隐期，验证旧前台不会提前释放。
        do @(posedge clk); while (!(arvalid[2] && arready[2]));
        @(negedge clk); pause_r=1; allow_faults=1; held_front=front_buffer; old_underflows=underflow_frames;
        publish(2,12);
        wait(display.blank_start); repeat(20) @(negedge clk);
        if (front_buffer!=held_front || !display.flushing ||
            (back_available && back_base==(held_front==0 ? BASE0 : held_front==1 ? BASE1 : BASE2)))
            $fatal(1,"在途显示读期间错误换帧或提前释放旧前台");
        pause_r=0; wait(release_event);
        wait(presented_event && presented_frame_id==12);
        wait(de && py==HEIGHT-1 && px==WIDTH-1); @(negedge clk);
        if (underflow_frames!=old_underflows+1) $fatal(1,"下溢未按故障帧计数");
        old_errors=read_errors; inject_display_error=1;
        wait(read_errors>old_errors); @(negedge clk); inject_display_error=0;
        wait(presented_event && presented_frame_id==12);
        wait(de && py==HEIGHT-1 && px==WIDTH-1); @(negedge clk);
        // RGB565 source coverage is measured in bytes, independent of narrow/wide AXI reads.
        if(blank_prefetch_cycles==0) $fatal(1,"horizontal blank prefetch not exercised");
        if(!fault_observed || display.fault_scan[23:0]!==first_fault_xy ||
            display.fault_frame_id!==first_fault_frame) $fatal(1,"first underflow position not retained");
        if (three_outstanding_cycles==0 || engine_read_bytes!=WIDTH*HEIGHT*2 ||
            engine_reads!=engine_requested_beats || cpu_reads==0 || display_reads==0 || pixels<WIDTH*HEIGHT*3)
            $fatal(1,"DISPLAY_COVERAGE bytes=%0d returned=%0d requested=%0d overlap=%0d pixels=%0d",
                engine_read_bytes,engine_reads,engine_requested_beats,three_outstanding_cycles,pixels);
        $display("DISPLAY_PASS pixels=%0d frame_starts=%0d cpu_reads=%0d engine_reads=%0d display_reads=%0d three_outstanding_cycles=%0d underflow_frames=%0d read_errors=%0d",pixels,frames,cpu_reads,engine_reads,display_reads,three_outstanding_cycles,underflow_frames,read_errors);
        rst_n=0; repeat(3) @(negedge clk);
        if (enabled || de || arvalid[2]) $fatal(1,"联动复位未清空显示状态");
        done=1; $finish;
    end
    initial begin #3000000; $fatal(1,"显示联合仿真超时"); end
endmodule
`default_nettype wire
