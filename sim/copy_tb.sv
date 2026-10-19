`timescale 1ns/1ps
`default_nettype none
`include "engine_regs.vh"
module copy_tb;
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
    integer old_bursts, max_copy_burst=0, merged_copy_bursts=0, copy_writes=0, copy_bursts=0;
    reg [31:0] value, token;
    reg done=0;
    string filename;
    reg hold_aw=0, hold_w=0, hold_ar=0;
    reg [39:0] saved_aw;
    reg [42:0] saved_ar;
    reg [144:0] saved_w;
    always @(posedge clk) begin
        if (rst_n) begin
            if (engine.u_rect.u_c.state==engine.u_rect.u_c.SCAN &&
                (engine.u_rect.u_c.mix_valid0 || engine.u_rect.u_c.mix_valid1))
                $fatal(1,"混合流水尚未排空就扫描写出");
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
            if (!((arsize[1]==1 && arlen[1]<=7 && araddr[1][0]==0) ||
                  (arsize[1]==4 && arlen[1]<=15 && araddr[1][3:0]==0))) $fatal(1,"非法像素读请求");
            if ({1'b0,araddr[1][11:0]}+((int'(arlen[1])+1)<<arsize[1])>4096) $fatal(1,"读突发跨4KiB");
            if (araddr[1]>=values[10] && {1'b0,araddr[1]}+((int'(arlen[1])+1)<<arsize[1])<=values[11])
                source_reads+=int'(arlen[1])+1;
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
            for (integer field=0;field<23;field++) apb_write(registers[field],values[field]);
            inject_bresp=values[25][1:0]; inject_bad_bid=values[27][0];
            source_reads=0; background_reads=0;
            old_reads=ram.reads; old_writes=ram.writes; old_bursts=ram.write_bursts;
            if (case_index==count-1) begin
                pause_r=1;
                apb_write(`ENGINE_REG_SUBMIT,1);
                wait(ram.reading);
                @(negedge clk); rst_n=0;
                repeat (5) @(negedge clk); pause_r=0; rst_n=1;
                apb_read(`ENGINE_REG_ACCEPTED,value);
                if (value!=0) $fatal(1,"复位后序号未清除");
                for (integer field=0;field<23;field++) apb_write(registers[field],values[field]);
            end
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
            apb_read(`ENGINE_REG_RESULT,value);
            if (value!==values[23]) $fatal(1,"结果错误 case=%0d got=%0d expected=%0d",case_index,value,values[23]);
            if (values[24] && (ram.reads!=old_reads || ram.writes!=old_writes)) $fatal(1,"空/非法命令产生总线访问");
            if (values[23]==3) begin
                if (ram.reads-old_reads!=source_reads+background_reads) $fatal(1,"错误后未排空已发读取");
                if (ram.writes-old_writes!=(values[32]==32'hffffffff ? (values[25]!=0 || values[27]!=0) : values[32])) $fatal(1,"错误后的写入次数不正确");
            end
            if (values[30]!=32'hffffffff && source_reads!=values[30]) $fatal(1,"源读取量错误 case=%0d",case_index);
            if (values[31]!=32'hffffffff && background_reads!=values[31]) $fatal(1,"不必要或遗漏的背景读 case=%0d got=%0d expected=%0d",case_index,background_reads,values[31]);
            if (values[32]!=32'hffffffff && ram.writes-old_writes!=values[32]) $fatal(1,"写拍数错误 case=%0d",case_index);
            if (ram.writing || ram.reading || m_bvalid || m_rvalid) $fatal(1,"过早报告命令完成");
            for (integer a=0;a<65536;a++)
                if (ram.peek(a)!==expected[a]) $fatal(1,"内存错误 case=%0d addr=%x got=%x expected=%x",case_index,a,ram.peek(a),expected[a]);
            total_reads+=ram.reads-old_reads; total_writes+=ram.writes-old_writes;
            if(values[0]!=1) begin copy_writes+=ram.writes-old_writes; copy_bursts+=ram.write_bursts-old_bursts; end
            if(case_index==count-5 && ram.write_bursts-old_bursts!=3) $fatal(1,"300 pixels should use 16+16+6 beats in 3 bursts");
        end
        if(max_copy_burst!=16 || !merged_copy_bursts || copy_bursts>=copy_writes) $fatal(1,"write merging was not exercised");
        if(!write_stall_checks) $fatal(1,"Write backpressure was not exercised");
        $display("COPY_PASS cases=%0d read_beats=%0d write_beats=%0d copy_write_beats=%0d copy_write_bursts=%0d max_copy_burst=%0d stall_checks=%0d",count,total_reads,total_writes,copy_writes,copy_bursts,max_copy_burst,write_stall_checks);
        done=1; $finish;
    end
    initial begin #50000000; $fatal(1,"复制测试超时 case=%0d",case_index); end
endmodule
`default_nettype wire
