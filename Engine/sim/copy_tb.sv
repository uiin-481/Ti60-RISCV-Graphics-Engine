`timescale 1ns/1ps
`default_nettype none
`include "engine_regs.vh"
module copy_tb #(parameter integer RECT_LIST_MODE=0, CONTINUOUS_READ=0, LATE_READ_ERROR=0, PERF_MODEL=0, READ_QUEUE=0);
    longint command_started,alpha_cycles=0,copy_cycles=0;
    integer alpha_cases=0,copy_cases=0;
    localparam READ_PORTS=2;
    reg clk=0, rst_n=0;
    always #5 clk=~clk;
    reg psel=0, penable=0, pwrite=0;
    reg [15:0] paddr=0;
    reg [31:0] pwdata=0;
    wire pready, pslverr;
    wire [31:0] prdata;
    localparam LOAD_PROGRAM=0;
    `include "axi_shared_bus.svh"
    // Board readback established that this DDR controller steps every INCR
    // beat by 16 bytes, including requests with ARSIZE=1. Endpoint requests
    // must therefore be single beats. The generic AXI model hid this fault.
    defparam ram.READ_STEP_BYTES=16;
    defparam ram.CONTINUOUS_READ=CONTINUOUS_READ;
    defparam ram.LATE_READ_ERROR=LATE_READ_ERROR;
    // 性能模型：读首拍40周期、写响应30周期，仅用于比较访存重叠，不代表实板DDR时序。
    defparam ram.READ_LATENCY=PERF_MODEL ? 40 : 0;
    defparam ram.WRITE_LATENCY=PERF_MODEL ? 30 : 0;
    defparam ram.READ_QUEUE=READ_QUEUE;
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
        .render_busy(), .render_completed(), .render_result(),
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
        .m_axi_bvalid(bvalid[1]), .m_axi_bready(bready[1])
    );
    reg [7:0] initial_memory [0:65535], expected [0:65535];
    reg [15:0] registers [0:22];
    reg [31:0] values [0:32];
    integer count, scanned, case_index, old_reads, old_writes, write_address;
    integer vector_file, total_reads=0, total_writes=0, source_reads=0, background_reads=0;
    integer source_bursts=0, total_source_bursts=0;
    integer old_bursts, max_copy_burst=0, merged_copy_bursts=0, copy_writes=0, copy_bursts=0;
    reg [31:0] value, token;
    localparam LIST_BASE=32'h20fc0;
    reg [1:0] list_read_error=0;
    reg list_bad_id=0;
    integer list_reads=0;
    // 只对该表项地址注入读错误；0表示整个表区。
    integer list_error_address=0;
    integer prefetch_used=0, prefetch_copy_overlap=0;
    localparam PF_COMMANDS=8;
    always @(posedge clk) if(rst_n) begin
        if(engine.u_rect.state==engine.u_rect.WAIT_RECT && engine.u_rect.pf_ready &&
           engine.u_rect.rect_over_now && !engine.u_rect.pf_ar && !engine.u_rect.pf_data) prefetch_used++;
        if((engine.u_rect.pf_ar || engine.u_rect.pf_data) && engine.u_rect.rectangles.is_copy &&
           engine.u_rect.rectangles.state==engine.u_rect.rectangles.RUN) prefetch_copy_overlap++;
    end
    task store_cmd(input integer slot,input [31:0] op,flags,src,sx,sy,dx,dy,w,h,color,key,alpha);
        reg [31:0] words [0:15];
        begin
            words='{op,flags,src,64,32,16,sx,sy,dx,dy,w,h,color,key,alpha,0};
            for(integer field=0;field<16;field++) store_list_word(slot*16+field,words[field]);
        end
    endtask
    task set_target(input [31:0] base);
        begin
            values[8]=base;values[9]=base+32'h400;
            apb_write(`ENGINE_REG_WINDOW_BASE,base);apb_write(`ENGINE_REG_WINDOW_LIMIT,base+32'h400);
            apb_write(`ENGINE_REG_DST,base);
        end
    endtask
    task store_list_word(input integer word_index,input [31:0] data);
        for(integer byte_index=0;byte_index<4;byte_index++)
            ram.memory[LIST_BASE+word_index*4+byte_index]=data[byte_index*8+:8];
    endtask
    task configure_case;
        reg [31:0] data;
        begin
            for(integer field=0;field<23;field++) apb_write(registers[field],values[field]);
            if(RECT_LIST_MODE) begin
                for(integer word_index=0;word_index<16;word_index++) begin
                    case(word_index)
                        0:data=values[0];1:data=values[22];2:data=values[1];3:data=values[5];
                        4:data=values[14];5:data=values[15];6:data=values[18];7:data=values[19];
                        8:data=values[16];9:data=values[17];10:data=values[3];11:data=values[4];
                        12:data=values[7];13:data=values[20];14:data=values[21];default:data=0;
                    endcase
                    store_list_word(word_index,data);
                end
                apb_write(`ENGINE_REG_OP,`ENGINE_OP_RECT_LIST);
                apb_write(`ENGINE_REG_SRC,LIST_BASE);apb_write(`ENGINE_REG_WIDTH,1);
            end
        end
    endtask
    task run_list(input [31:0] address,input [31:0] commands,input [31:0] error_code);
        begin
            apb_write(`ENGINE_REG_ERROR_CLEAR,1);
            apb_write(`ENGINE_REG_OP,`ENGINE_OP_RECT_LIST);apb_write(`ENGINE_REG_SRC,address);
            apb_write(`ENGINE_REG_WIDTH,commands);apb_write(`ENGINE_REG_SUBMIT,1);
            apb_read(`ENGINE_REG_ACCEPTED,token);
            do apb_read(`ENGINE_REG_COMPLETED,value);while(value!=token);
            apb_read(`ENGINE_REG_RESULT,value);
            if(value!=error_code) $fatal(1,"List validation result got=%0d expected=%0d",value,error_code);
            if(ram.writing || ram.reading || ram.b_count || m_bvalid || m_rvalid) $fatal(1,"List completion before final response");
        end
    endtask
    reg done=0;
    integer background_run=0, max_background_run=0, overlap_read_write=0, overlap_read_response=0;
    string filename;
    reg hold_aw=0, hold_w=0, hold_ar=0;
    reg [39:0] saved_aw;
    reg [42:0] saved_ar;
    reg [144:0] saved_w;
    always @(posedge clk) begin
        if (rst_n) begin
            if(CONTINUOUS_READ && rvalid[1] && !rready[1] && !RECT_LIST_MODE)
                $fatal(1,"连续供数时复制核心主动停收");
            if(engine.u_rect.rectangles.u_c.state==engine.u_rect.rectangles.u_c.DST_READ && rvalid[1] && rready[1]) begin
                background_run++;
                if(background_run>max_background_run) max_background_run=background_run;
            end else background_run=0;
            if (engine.u_rect.rectangles.u_c.handoff &&
                (engine.u_rect.rectangles.u_c.mix_read_valid || engine.u_rect.rectangles.u_c.mix_valid0 || engine.u_rect.rectangles.u_c.mix_valid1 ||
                 engine.u_rect.rectangles.u_c.source_valid || engine.u_rect.rectangles.u_c.bank_write_valid))
                $fatal(1,"装载流水尚未排空就交给写出");
            if (engine.u_rect.rectangles.u_c.wstate!=engine.u_rect.rectangles.u_c.W_IDLE &&
                engine.u_rect.rectangles.u_c.w_half==engine.u_rect.rectangles.u_c.half)
                $fatal(1,"写出与装载占用同一半工作区");
            // 覆盖统计：装载等待或接收读数据期间，写出正在发突发；或仍有写响应在途。
            if (engine.u_rect.rectangles.u_c.state inside {engine.u_rect.rectangles.u_c.AR, engine.u_rect.rectangles.u_c.READ,
                 engine.u_rect.rectangles.u_c.DST_AR, engine.u_rect.rectangles.u_c.DST_READ}) begin
                if (engine.u_rect.rectangles.u_c.wstate inside {engine.u_rect.rectangles.u_c.W_AW, engine.u_rect.rectangles.u_c.W_WRITE})
                    overlap_read_write++;
                if (engine.u_rect.rectangles.u_c.outstanding!=0) overlap_read_response++;
            end
            if (hold_aw && (!awvalid[1] || {awaddr[1],awlen[1]}!==saved_aw)) $fatal(1,"加速器AW停顿不稳定");
            if (hold_ar && (!arvalid[1] || {araddr[1],arlen[1],arsize[1]}!==saved_ar)) $fatal(1,"加速器AR停顿不稳定");
            if (hold_w && (!wvalid[1] || {wdata[1],wstrb[1],wlast[1]}!==saved_w)) $fatal(1,"加速器W停顿不稳定");
        end
        hold_aw<=rst_n && awvalid[1] && !awready[1]; saved_aw<={awaddr[1],awlen[1]};
        hold_ar<=rst_n && arvalid[1] && !arready[1]; saved_ar<={araddr[1],arlen[1],arsize[1]};
        hold_w<=rst_n && wvalid[1] && !wready[1]; saved_w<={wdata[1],wstrb[1],wlast[1]};
    end
    task automatic apb_write(input [15:0] address, input [31:0] data, input bit error_expected=0);
        integer access_cycles;
        @(negedge clk); paddr=address; pwdata=data; pwrite=1; psel=1; penable=0;
        @(negedge clk); penable=1;
        access_cycles=0;
        do begin @(posedge clk); access_cycles++; if(access_cycles>128) $fatal(1,"APB_TIMEOUT"); end while(!pready);
        if ( pslverr!==error_expected) $fatal(1,"APB写错误");
        @(negedge clk); psel=0; penable=0; pwrite=0;
    endtask
    task automatic apb_read(input [15:0] address, output [31:0] data);
        integer access_cycles;
        @(negedge clk); paddr=address; pwrite=0; psel=1; penable=0;
        @(negedge clk); penable=1;
        access_cycles=0;
        do begin @(posedge clk); access_cycles++; if(access_cycles>128) $fatal(1,"APB_TIMEOUT"); end while(!pready);
        if ( pslverr) $fatal(1,"APB读错误");
        data=prdata;
        @(negedge clk); psel=0; penable=0;
    endtask

    // Synchronous RAM prefetch must hold the entire AXI write beat until READY.
    reg write_stalled=0;
    reg [144:0] held_write;
    integer write_stall_checks=0;
    always @(posedge clk) begin
        if(!rst_n) write_stalled<=0;
        else begin
            if(write_stalled) begin
                if(!wvalid[1] || {wlast[1],wstrb[1],wdata[1]}!==held_write)
                    $fatal(1,"AXI write payload changed under backpressure");
                write_stall_checks++;
            end
            write_stalled<=wvalid[1] && !wready[1];
            if(wvalid[1] && !wready[1]) held_write<={wlast[1],wstrb[1],wdata[1]};
        end
    end

    // 验证加速器实际请求的源字节范围和目标写使能，不能只比较最终图像。
    always @(posedge clk) if (rst_n) begin
        if (arvalid[1] && arready[1]) begin
            if (!((arsize[1]==1 && arlen[1]==0 && araddr[1][0]==0) ||
                  (arsize[1]==4 && arlen[1]<=15 && araddr[1][3:0]==0))) $fatal(1,"非法像素读请求");
            if ({1'b0,araddr[1][11:0]}+((int'(arlen[1])+1)<<arsize[1])>4096) $fatal(1,"读突发跨4KiB");
            if(RECT_LIST_MODE && araddr[1]>=LIST_BASE && araddr[1]<LIST_BASE+1024) begin
                if(arsize[1]!=4 || arlen[1]!=3 || araddr[1][5:0]!=0) $fatal(1,"Invalid list burst");
                list_reads+=4;
            end else if (araddr[1]>=values[10] && {1'b0,araddr[1]}+((int'(arlen[1])+1)<<arsize[1])<=values[11]) begin
                source_reads+=int'(arlen[1])+1;
                source_bursts++;
            end
            else if (values[0]==4 && values[21]>0 && values[21]<255 &&
                     araddr[1]>=values[8] && {1'b0,araddr[1]}+((int'(arlen[1])+1)<<arsize[1])<=values[9])
                background_reads+=int'(arlen[1])+1;
            else $fatal(1,"读出授权源/目标窗口");
        end
        if (awvalid[1] && awready[1]) begin
            write_address=awaddr[1];
            if(values[0]!=1) begin
                if(awlen[1]>15 || ({1'b0,awaddr[1][11:0]}+(int'(awlen[1])+1)*16)>4096) $fatal(1,"copy burst bound");
                if(awlen[1]+1>max_copy_burst) max_copy_burst=awlen[1]+1;
                if(awlen[1]>0) merged_copy_bursts++;
            end
        end
        if (wvalid[1] && wready[1]) begin
            for (integer lane=0;lane<16;lane++)
                if (wstrb[1][lane] && (write_address+lane<values[8] || write_address+lane>=values[9]))
                    $fatal(1,"写出授权目标窗口");
            write_address+=16;
        end
    end

    // 指定背景读错误时，源读取仍正常，用于验证新增的第二次读取失败路径。
    always @(negedge clk) begin
        inject_rresp=values[26][1:0]; inject_bad_rid=values[28][0];
        if (values[29] && !(m_araddr>=values[8] && m_araddr<values[9])) begin
            inject_rresp=0; inject_bad_rid=0;
        end
        if(RECT_LIST_MODE && m_araddr>=LIST_BASE && m_araddr<LIST_BASE+1024) begin
            if(list_error_address==0 || m_araddr==list_error_address) begin
                inject_rresp=list_read_error;inject_bad_rid=list_bad_id;
            end else begin inject_rresp=0;inject_bad_rid=0; end
        end
    end

    initial begin
        awvalid[0]=0; awaddr[0]=0; awid[0]=0; awlen[0]=0; awsize[0]=4; awburst[0]=1;
        awlock[0]=0; awcache[0]=0; awqos[0]=0; awprot[0]=0;
        wvalid[0]=0; wlast[0]=0; wdata[0]=0; wstrb[0]=0; bready[0]=1;
        arvalid[0]=0; araddr[0]=0; arid[0]=0; arlen[0]=0; arsize[0]=4; arburst[0]=1;
        arlock[0]=0; arcache[0]=0; arqos[0]=0; arprot[0]=0; rready[0]=1;
        if (!$value$plusargs("CASES=%d",count)) $fatal(1,"缺少用例数");
        $readmemh("../copy_fixtures/initial.mem",initial_memory);
        $readmemh("../copy_fixtures/registers.mem",registers);
        vector_file=$fopen("../copy_fixtures/cases.txt","r");
        if (!vector_file) $fatal(1,"没有向量文件");
        repeat (5) @(negedge clk); rst_n=1;
        apb_write(`ENGINE_REG_KEY,32'h10000,1);
        apb_write(`ENGINE_REG_ALPHA,256,1);
        apb_write(`ENGINE_REG_FLAGS,2,1);
        apb_read(`ENGINE_REG_ALPHA,value); if (value!=255) $fatal(1,"非法写改变Alpha");
        for (case_index=0;case_index<count;case_index++) begin
            for (integer field=0;field<33;field++) begin
                scanned=$fscanf(vector_file,"%h",values[field]);
                if (scanned!=1) $fatal(1,"向量截断");
            end
            ram.memory.delete();
            for (integer a=0;a<65536;a++) begin ram.memory[a]=initial_memory[a]; expected[a]=initial_memory[a]; end
            filename=$sformatf("../copy_fixtures/expected_%0d.mem",case_index);
            $readmemh(filename,expected);
            configure_case();
            inject_bresp=values[25][1:0]; inject_bad_bid=values[27][0];
            source_reads=0; source_bursts=0; background_reads=0;list_reads=0;
            old_reads=ram.reads; old_writes=ram.writes; old_bursts=ram.write_bursts;
            if (case_index==count-1) begin
                pause_r=1;
                apb_write(`ENGINE_REG_SUBMIT,1);
                wait(ram.reading);
                @(negedge clk); rst_n=0;
                repeat (5) @(negedge clk); pause_r=0; rst_n=1;
                apb_read(`ENGINE_REG_ACCEPTED,value);
                if (value!=0) $fatal(1,"复位后序号未清除");
                configure_case();
            end
            command_started=$time;
            apb_write(`ENGINE_REG_SUBMIT,1);
            if (case_index==0) begin
                wait(arvalid[1]);
                apb_write(`ENGINE_REG_SRC,32'hffffffff);
                apb_write(`ENGINE_REG_DST,32'hffffffff);
                apb_write(`ENGINE_REG_DST_X,32'h80000000);
                apb_write(`ENGINE_REG_ALPHA,0); apb_write(`ENGINE_REG_KEY,0); apb_write(`ENGINE_REG_FLAGS,1);
                apb_write(`ENGINE_REG_SRC_WINDOW_LIMIT,0,1);
                apb_write(`ENGINE_REG_SUBMIT,2,1);
            end
            apb_read(`ENGINE_REG_ACCEPTED,token);
            value=~token;
            while (value!=token) apb_read(`ENGINE_REG_COMPLETED,value);
            if(values[0]==4 && values[23]==0) begin alpha_cycles+=($time-command_started)/10;alpha_cases++; end
            if(values[0]!=1 && values[23]==0) begin copy_cycles+=($time-command_started)/10;copy_cases++; end
            apb_read(`ENGINE_REG_RESULT,value);
            if (value!==(RECT_LIST_MODE && values[23]==1 ? 5 : values[23])) $fatal(1,"结果错误 case=%0d got=%0d expected=%0d",case_index,value,values[23]);
            if (values[24] && (ram.reads-old_reads!=list_reads || ram.writes!=old_writes)) $fatal(1,"空/非法命令产生总线访问");
            if (values[23]==3) begin
                if (ram.reads-old_reads!=source_reads+background_reads+list_reads) $fatal(1,"错误后未排空已发读取");
                if (values[32]==32'hfffffffe) begin
                    // 多组写响应错误：至少写完首组16拍，且出错后不再发新组。性能模型加读队列时
                    // 预读使三组在首个错误响应返回前即可全部写出，此时允许写满38拍。
                    if (ram.writes-old_writes<16 || ram.writes-old_writes>=(PERF_MODEL && READ_QUEUE ? 39 : 38)) $fatal(1,"多组写错误后的写入拍数=%0d",ram.writes-old_writes);
                end else if (ram.writes-old_writes!=(values[32]==32'hffffffff ? (values[25]!=0 || values[27]!=0) : values[32])) $fatal(1,"错误后的写入次数不正确");
            end
            if (values[30]!=32'hffffffff && source_reads!=values[30]) $fatal(1,"源读取量错误 case=%0d",case_index);
            // The 20-pixel fault vectors include a partial final word. Its
            // three beats must use one request, including on read errors.
            if(values[1]==32'h1000 && values[3]==20 && values[4]==1 && values[30]==3 && source_bursts!=1)
                $fatal(1,"Partial source tail was not merged case=%0d",case_index);
            if (values[31]!=32'hffffffff && background_reads!=values[31]) $fatal(1,"不必要或遗漏的背景读 case=%0d got=%0d expected=%0d",case_index,background_reads,values[31]);
            if (values[32]<32'hfffffffe && ram.writes-old_writes!=values[32]) $fatal(1,"写拍数错误 case=%0d",case_index);
            if (ram.writing || ram.reading || ram.b_count || m_bvalid || m_rvalid) $fatal(1,"过早报告命令完成");
            for (integer a=0;a<65536;a++)
                if (values[32]!=32'hfffffffe && ram.peek(a)!==expected[a]) $fatal(1,"内存错误 case=%0d addr=%x got=%x expected=%x",case_index,a,ram.peek(a),expected[a]);
            total_reads+=ram.reads-old_reads; total_writes+=ram.writes-old_writes;
            total_source_bursts+=source_bursts;
            if(values[0]!=1) begin copy_writes+=ram.writes-old_writes; copy_bursts+=ram.write_bursts-old_bursts; end
            if(case_index==count-5 && ram.write_bursts-old_bursts!=3) $fatal(1,"300 pixels should use 16+16+6 beats in 3 bursts");
        end
        if(RECT_LIST_MODE) begin
            for(integer field=25;field<30;field++) values[field]=0;
            inject_bresp=0;inject_bad_bid=0;
            apb_write(`ENGINE_REG_WINDOW_BASE,32'h9000);apb_write(`ENGINE_REG_WINDOW_LIMIT,32'h9100);
            apb_write(`ENGINE_REG_DST,32'h9000);apb_write(`ENGINE_REG_DST_STRIDE,32'd32);
            apb_write(`ENGINE_REG_DST_SURFACE_WIDTH,16);apb_write(`ENGINE_REG_DST_SURFACE_HEIGHT,8);
            // 连续表项跨页、重叠绘制顺序和零面积命令。
            for(integer c=0;c<4;c++) for(integer field=0;field<16;field++) begin
                value=0;
                case(field)
                    0:value=1;
                    8:value=c==1 ? 2 : c==2 ? 4 : 0;
                    9:value=c==1 ? 1 : c==2 ? 2 : 0;
                    10:value=c==0 ? 16 : c==1 ? 8 : c==2 ? 2 : 0;
                    11:value=c==0 ? 8 : c==1 ? 4 : 2;
                    12:value=c==0 ? 16'h1111 : c==1 ? 16'h2222 : 16'h3333;
                    14:value=255;default:value=0;
                endcase
                store_list_word(c*16+field,value);
            end
            run_list(LIST_BASE,4,0);
            for(integer y=0;y<8;y++) for(integer x=0;x<16;x++) begin
                value=x>=4 && x<6 && y>=2 && y<4 ? 16'h3333 :
                      x>=2 && x<10 && y>=1 && y<5 ? 16'h2222 : 16'h1111;
                if({ram.peek(32'h9001+y*32+x*2),ram.peek(32'h9000+y*32+x*2)}!==value[15:0])
                    $fatal(1,"Ordered list pixels mismatch");
            end
            old_reads=ram.reads;old_writes=ram.writes;
            run_list(LIST_BASE,0,5);run_list(LIST_BASE,16385,5);run_list(LIST_BASE+16,1,5);
            run_list(32'h0fffffc0,2,5);run_list(32'h9000,1,5);
            if(ram.reads!=old_reads || ram.writes!=old_writes) $fatal(1,"Invalid list header accessed DDR");
            store_list_word(15,1);run_list(LIST_BASE,1,5);store_list_word(15,0);
            list_read_error=2;run_list(LIST_BASE,1,3);list_read_error=0;
            list_bad_id=1;run_list(LIST_BASE,1,3);list_bad_id=0;
            if(ram.writes!=old_writes) $fatal(1,"Invalid list changed target");
            // 预取：复制、色键、透明（含色键）、裁剪与零面积命令连续执行，
            // 下一条表项读与复制读并行；结果须与逐条单命令列表逐字节一致。
            values[0]=`ENGINE_OP_ALPHA;values[21]=128;values[10]=32'h4000;values[11]=32'h4400;
            for(integer pixel=0;pixel<512;pixel++) begin
                value=pixel%3==0 ? 32'hf81f : (pixel*40503+12345)&32'hffff;
                ram.memory[32'h4000+pixel*2]=value[7:0];ram.memory[32'h4001+pixel*2]=value[15:8];
            end
            for(integer a=0;a<1024;a++) begin ram.memory[32'h9000+a]=(a*13+5)%241;ram.memory[32'ha000+a]=(a*13+5)%241; end
            apb_write(`ENGINE_REG_SRC_WINDOW_BASE,32'h4000);apb_write(`ENGINE_REG_SRC_WINDOW_LIMIT,32'h4400);
            apb_write(`ENGINE_REG_DST_STRIDE,64);
            apb_write(`ENGINE_REG_DST_SURFACE_WIDTH,32);apb_write(`ENGINE_REG_DST_SURFACE_HEIGHT,16);
            store_cmd(0,`ENGINE_OP_FILL,0,0,0,0,2,1,20,6,16'h1234,0,255);
            store_cmd(1,`ENGINE_OP_COPY,0,32'h4000,0,0,4,3,24,8,0,0,255);
            store_cmd(2,`ENGINE_OP_KEY,0,32'h4000,3,2,32'hfffffffb,6,20,9,0,16'hf81f,255);
            store_cmd(3,`ENGINE_OP_ALPHA,0,32'h4000,1,1,10,4,18,10,0,0,100);
            store_cmd(4,`ENGINE_OP_ALPHA,1,32'h4000,0,4,16,0,20,12,0,16'hf81f,200);
            store_cmd(5,`ENGINE_OP_FILL,0,0,0,0,3,3,0,4,16'h5555,0,255);
            store_cmd(6,`ENGINE_OP_COPY,0,32'h4000,8,0,0,12,32,6,0,0,255);
            store_cmd(7,`ENGINE_OP_FILL,0,0,0,0,28,14,2,2,16'habcd,0,255);
            set_target(32'h9000);run_list(LIST_BASE,PF_COMMANDS,0);
            set_target(32'ha000);for(integer c=0;c<PF_COMMANDS;c++) run_list(LIST_BASE+c*64,1,0);
            for(integer a=0;a<1024;a++) if(ram.peek(32'h9000+a)!==ram.peek(32'ha000+a))
                $fatal(1,"Prefetched list differs from single commands at byte %0d",a);
            if(prefetch_used<PF_COMMANDS-2 || prefetch_copy_overlap==0)
                $fatal(1,"Prefetch not exercised used=%0d overlap=%0d",prefetch_used,prefetch_copy_overlap);
            // 预取表项读错误：前一条照常完成，批次报AXI错误且读通道排空。
            set_target(32'h9000);
            list_error_address=LIST_BASE+128;list_read_error=2;run_list(LIST_BASE+64,3,3);
            list_read_error=0;list_error_address=0;
            // 首条执行出错时预取仍在途：先收完预取数据，再报告首条错误。
            store_cmd(8,`ENGINE_OP_COPY,0,32'h8000,0,0,0,0,8,8,0,0,255);
            store_cmd(9,`ENGINE_OP_FILL,0,0,0,0,0,0,8,8,16'h7777,0,255);
            old_writes=ram.writes;run_list(LIST_BASE+512,2,2);
            if(ram.writes!=old_writes) $fatal(1,"Command after failed rect executed");
            // 预取到非法表项：前一条已完成，批次报描述符错误。
            store_cmd(8,`ENGINE_OP_COPY,0,32'h4000,0,0,0,0,8,8,0,0,255);
            store_list_word(9*16+15,1);run_list(LIST_BASE+512,2,5);
            // 填充后立即复制刚填充的区域，须读到新像素。
            store_list_word(9*16+15,0);
            apb_write(`ENGINE_REG_SRC_WINDOW_BASE,32'h9000);apb_write(`ENGINE_REG_SRC_WINDOW_LIMIT,32'h9400);
            set_target(32'h9000);
            for(integer c=0;c<4;c++) store_cmd(10+c,`ENGINE_OP_FILL,0,0,0,0,c*4,c,4,2,16'h1357+c,0,255);
            store_cmd(14,`ENGINE_OP_COPY,0,32'h9000,0,0,16,8,16,5,0,0,255);
            run_list(LIST_BASE+640,5,0);
            for(integer y=0;y<5;y++) for(integer x=0;x<16;x++) begin
                value=y==x/4 && y<4 ? 16'h1357+x/4 : {ram.peek(32'h9001+y*64+x*2),ram.peek(32'h9000+y*64+x*2)};
                if({ram.peek(32'h9001+(y+8)*64+(x+16)*2),ram.peek(32'h9000+(y+8)*64+(x+16)*2)}!==value[15:0])
                    $fatal(1,"Copy after posted fill read stale pixels x=%0d y=%0d",x,y);
            end
            // 批次内填充写响应出错：后续命令停止，批次报AXI错误。
            inject_bresp=2;run_list(LIST_BASE+640,4,3);inject_bresp=0;
            run_list(LIST_BASE+640,1,0);
            $display("RECT_LIST_PREFETCH used=%0d copy_overlap_cycles=%0d",prefetch_used,prefetch_copy_overlap);
        end
        if(max_copy_burst!=16 || !merged_copy_bursts || copy_bursts>=copy_writes) $fatal(1,"write merging was not exercised");
        if(!write_stall_checks) $fatal(1,"Write backpressure was not exercised");
        if(CONTINUOUS_READ && max_background_run<16) $fatal(1,"未覆盖完整16拍连续背景接收");
        if(!overlap_read_write || !overlap_read_response)
            $fatal(1,"读写重叠未覆盖 read_write=%0d read_response=%0d",overlap_read_write,overlap_read_response);
        $display("COPY_OVERLAP read_with_write_cycles=%0d read_with_pending_b_cycles=%0d",overlap_read_write,overlap_read_response);
        $display("COPY_BACKGROUND_PIPELINE continuous=%0d late_error=%0d max_run=%0d",CONTINUOUS_READ,LATE_READ_ERROR,max_background_run);
        $display("COPY_PASS rect_list=%0d cases=%0d read_beats=%0d write_beats=%0d copy_write_beats=%0d copy_write_bursts=%0d max_copy_burst=%0d stall_checks=%0d",RECT_LIST_MODE,count,total_reads,total_writes,copy_writes,copy_bursts,max_copy_burst,write_stall_checks);
        $display("COPY_PERF perf_model=%0d read_queue=%0d peak_reads=%0d alpha_cases=%0d alpha_command_cycles=%0d copy_cases=%0d copy_command_cycles=%0d",PERF_MODEL,READ_QUEUE,ram.peak_reads_in_flight,alpha_cases,alpha_cycles,copy_cases,copy_cycles);
        $display("COPY_SOURCE_REQUESTS bursts=%0d",total_source_bursts);
        done=1; $finish;
    end
    initial begin #50000000; $fatal(1,"复制测试超时 case=%0d",case_index); end
endmodule
`default_nettype wire
