`timescale 1ns/1ps
`default_nettype none
`include "engine_regs.vh"

module engine_tb;
    reg clk=0;
    always #5 clk=~clk;
    reg rst_n=0, psel=0, penable=0, pwrite=0;
    reg [15:0] paddr=0;
    reg [31:0] pwdata=0;
    wire pready, pslverr;
    wire [31:0] prdata;
    wire [3:0] awid;
    wire [27:0] awaddr;
    wire [7:0] awlen;
    wire [2:0] awsize;
    wire [1:0] awburst;
    wire awvalid, wvalid, wlast, bready;
    wire [127:0] wdata;
    wire [15:0] wstrb;
    reg awready=0, wready=0, bvalid=0;
    reg [1:0] bresp=0;
    reg [3:0] bid=0;
    reg [7:0] memory [0:65535];
    reg [7:0] expected [0:65535];
    reg active=0, pending=0, hold_response=0;
    reg [1:0] inject_response=0;
    integer address=0, count=0, length=0, delay_count=0;
    integer cycle=0, bursts=0, writes=0, responses=0;
    reg [31:0] random_state=32'h20260920;
    reg [31:0] seed_value;
    integer i, j, f, expected_handle, scanned, case_count=0, start_bursts;
    integer expected_case_count;
    reg [31:0] op, dst, width, height, stride, color, base, limit, expected_result;
    reg [31:0] value, token, old_completed;
    reg done=0;
    reg [44:0] saved_aw;
    reg [144:0] saved_w;
    reg stalled_aw=0, stalled_w=0;
    reg write_fault_seen=0, fault_held_aw=0;
    string expected_file;

    Engine dut(
        .display_pressure(1'b0),
        .clk(clk), .rst_n(rst_n), .paddr(paddr), .psel(psel), .penable(penable),
        .pwrite(pwrite), .pwdata(pwdata), .pready(pready), .prdata(prdata), .pslverr(pslverr),
        .m_axi_arid(), .m_axi_araddr(), .m_axi_arlen(), .m_axi_arsize(), .m_axi_arburst(),
        .m_axi_arvalid(), .m_axi_arready(1'b0), .m_axi_rdata(128'b0), .m_axi_rid(4'b0),
        .m_axi_rresp(2'b0), .m_axi_rvalid(1'b0), .m_axi_rlast(1'b0), .m_axi_rready(),
        .m_axi_awid(awid), .m_axi_awaddr(awaddr), .m_axi_awlen(awlen),
        .m_axi_awsize(awsize), .m_axi_awburst(awburst),
        .m_axi_awvalid(awvalid), .m_axi_awready(awready), .m_axi_wdata(wdata),
        .m_axi_wstrb(wstrb), .m_axi_wlast(wlast), .m_axi_wvalid(wvalid),
        .m_axi_wready(wready), .m_axi_bid(bid), .m_axi_bresp(bresp),
        .m_axi_bvalid(bvalid), .m_axi_bready(bready)
    );

    task automatic apb_write(input [15:0] a, input [31:0] d, input bit error_expected=0);
        integer access_cycles;
        @(negedge clk); paddr=a; pwdata=d; pwrite=1; psel=1; penable=0;
        @(negedge clk); penable=1;
        access_cycles=0;
        do begin @(posedge clk); access_cycles++; if(access_cycles>128) $fatal(1,"APB_TIMEOUT"); end while(!pready);
        if ( pslverr !== error_expected) $fatal(1,"APB_WRITE %h err=%b expected=%b",a,pslverr,error_expected);
        @(negedge clk); psel=0; penable=0; pwrite=0;
    endtask

    task automatic apb_read(input [15:0] a, output [31:0] d);
        integer access_cycles;
        @(negedge clk); paddr=a; pwrite=0; psel=1; penable=0;
        @(negedge clk); penable=1;
        access_cycles=0;
        do begin @(posedge clk); access_cycles++; if(access_cycles>128) $fatal(1,"APB_TIMEOUT"); end while(!pready);
        if ( pslverr) $fatal(1,"APB_READ %h",a);
        d=prdata;
        @(negedge clk); psel=0; penable=0;
    endtask

    task automatic configure(input [31:0] o, a, w, h, s, c, lo, hi);
        apb_write(`ENGINE_REG_WINDOW_BASE,lo); apb_write(`ENGINE_REG_WINDOW_LIMIT,hi);
        apb_write(`ENGINE_REG_OP,o); apb_write(`ENGINE_REG_DST,a);
        apb_write(`ENGINE_REG_WIDTH,w); apb_write(`ENGINE_REG_HEIGHT,h);
        apb_write(`ENGINE_REG_DST_SURFACE_WIDTH,w); apb_write(`ENGINE_REG_DST_SURFACE_HEIGHT,h);
        apb_write(`ENGINE_REG_DST_X,0); apb_write(`ENGINE_REG_DST_Y,0);
        apb_write(`ENGINE_REG_DST_STRIDE,s); apb_write(`ENGINE_REG_COLOR,c);
    endtask

    task automatic wait_complete(input [31:0] expected_code);
        reg [31:0] local_token, local_done, local_result;
        integer timeout;
        apb_read(`ENGINE_REG_ACCEPTED,local_token);
        local_done=~local_token;
        timeout=0;
        while (local_done != local_token && timeout < 20000) begin
            apb_read(`ENGINE_REG_COMPLETED,local_done);
            timeout=timeout+1;
        end
        if (local_done != local_token) $fatal(1,"COMMAND_TIMEOUT");
        apb_read(`ENGINE_REG_RESULT,local_result);
        if (local_result != expected_code) $fatal(1,"RESULT got=%d expected=%d",local_result,expected_code);
        if (active || pending || bvalid) $fatal(1,"EARLY_COMPLETION");
    endtask

    // 单在途AXI内存模型；地址、数据和响应分别随机停顿。
    always @(negedge clk) begin
        if (!rst_n) begin awready=0; wready=0; end
        else begin
            random_state={random_state[30:0],random_state[31]^random_state[21]^random_state[1]^random_state[0]};
            awready=!active && !pending && !bvalid && random_state[0];
            wready=active && random_state[3];
        end
    end

    always @(posedge clk) begin
        if (!rst_n) begin
            active<=0; pending<=0; bvalid<=0; bresp<=0; bid<=0;
            stalled_aw<=0; stalled_w<=0;
            write_fault_seen<=0; fault_held_aw<=0;
        end else begin
            cycle=cycle+1;
            if (stalled_aw && (!awvalid || {awaddr,awlen,awid,awsize,awburst} !== saved_aw)) $fatal(1,"AW_UNSTABLE");
            if (stalled_w && (!wvalid || {wdata,wstrb,wlast} !== saved_w)) $fatal(1,"W_UNSTABLE");
            stalled_aw<=awvalid && !awready;
            stalled_w<=wvalid && !wready;
            saved_aw<={awaddr,awlen,awid,awsize,awburst};
            saved_w<={wdata,wstrb,wlast};
            // An AW already asserted when the error arrives cannot be
            // withdrawn. It must drain, but no later request may be issued.
            if(inject_response==0) write_fault_seen<=0;
            else if(bvalid && bready && bresp!=0 && !write_fault_seen) begin
                write_fault_seen<=1; fault_held_aw<=awvalid;
            end else if(write_fault_seen && awvalid && awready) begin
                if(!fault_held_aw) $fatal(1,"NEW_REQUEST_AFTER_ERROR");
                fault_held_aw<=0;
            end
            if (awvalid && awready) begin
                if (active || pending || bvalid) $fatal(1,"MULTIPLE_OUTSTANDING");
                if (awsize!=4 || awburst!=1 || awid!=0 || awaddr[3:0]!=0 || awlen>15)
                    $fatal(1,"BAD_AXI_ADDRESS");
                if ((awaddr%4096) + (awlen+1)*16 > 4096) $fatal(1,"CROSS_4K");
                if (awaddr+(awlen+1)*16 > 65536) $fatal(1,"BUS_OUT_OF_MEMORY");
                address=awaddr; length=awlen+1; count=0; active<=1; bursts=bursts+1;
            end
            if (wvalid && wready) begin
                if (!active || wlast != (count==length-1) || wstrb==0) $fatal(1,"BAD_AXI_DATA");
                for (integer k=0;k<16;k=k+1)
                    if (wstrb[k]) memory[address+count*16+k]=wdata[k*8+:8];
                writes=writes+1; count=count+1;
                if (count==length) begin
                    active<=0; pending<=1; delay_count=3+random_state[7:4];
                end
            end
            if (pending && !hold_response) begin
                if (delay_count==0) begin pending<=0; bvalid<=1; bresp<=inject_response; end
                else delay_count=delay_count-1;
            end
            if (bvalid && bready) begin bvalid<=0; responses=responses+1; end
        end
    end

    initial begin
        if ($value$plusargs("SEED=%d",seed_value)) random_state=seed_value;
        if (!$value$plusargs("CASES=%d",expected_case_count) || expected_case_count<=0)
            $fatal(1,"CASE_COUNT_MISSING");
        repeat(5) @(negedge clk);
        rst_n=1;
        apb_read(`ENGINE_REG_ID,value);
        if (value != `ENGINE_ID_VALUE) $fatal(1,"BAD_ID");
        apb_write(`ENGINE_REG_ID,0,1);
        apb_write(16'h0001,0,1);
        apb_write(`ENGINE_REG_COLOR,32'h10000,1);
        apb_write(`ENGINE_REG_SUBMIT,0,1);
        f=$fopen("build/fixtures/cases.txt","r");
        if (!f) $fatal(1,"FIXTURES_MISSING");
        scanned=$fscanf(f,"%h %h %h %h %h %h %h %h %h\n",op,dst,width,height,stride,color,base,limit,expected_result);
        while(scanned==9) begin
            for(i=0;i<65536;i=i+1) begin memory[i]=8'ha5; expected[i]=8'ha5; end
            expected_file=$sformatf("build/fixtures/expected_%0d.mem",case_count);
            expected_handle=$fopen(expected_file,"r");
            if (!expected_handle) $fatal(1,"EXPECTED_FILE_MISSING %s",expected_file);
            $fclose(expected_handle);
            $readmemh(expected_file,expected);
            configure(op,dst,width,height,stride,color,base,limit);
            start_bursts=bursts;
            repeat(10) @(negedge clk);
            if (bursts!=start_bursts) $fatal(1,"EXECUTED_BEFORE_SUBMIT");
            apb_write(`ENGINE_REG_SUBMIT,1);
            wait_complete(expected_result);
            if ((expected_result!=0 || width==0 || height==0) && bursts!=start_bursts)
                $fatal(1,"INVALID_COMMAND_ISSUED_TRAFFIC");
            for(i=0;i<65536;i=i+1)
                if(memory[i] !== expected[i]) $fatal(1,"MEMORY_DIFF case=%0d address=%h got=%h expected=%h",case_count,i,memory[i],expected[i]);
            case_count=case_count+1;
            scanned=$fscanf(f,"%h %h %h %h %h %h %h %h %h\n",op,dst,width,height,stride,color,base,limit,expected_result);
        end
        $fclose(f);
        if (case_count!=expected_case_count) $fatal(1,"INCOMPLETE_CASES %d",case_count);

        // 保持B响应未返回，检查原子快照、顺序排队和禁止过早完成。
        for(i=0;i<65536;i=i+1) memory[i]=8'ha5;
        configure(1,'h102,3,1,6,'h1234,'h100,'he000);
        apb_read(`ENGINE_REG_COMPLETED,old_completed);
        hold_response=1;
        apb_write(`ENGINE_REG_SUBMIT,1);
        apb_read(`ENGINE_REG_ACCEPTED,token);
        apb_write(`ENGINE_REG_DST,'h200);
        apb_write(`ENGINE_REG_COLOR,'hffff);
        apb_write(`ENGINE_REG_SUBMIT,1);
        apb_write(`ENGINE_REG_WINDOW_LIMIT,'h300,1);
        repeat(80) @(negedge clk);
        apb_read(`ENGINE_REG_COMPLETED,value);
        if (value!=old_completed) $fatal(1,"DONE_WITHOUT_BRESP");
        apb_read(`ENGINE_REG_ACCEPTED,value);
        if (value!=token+1) $fatal(1,"QUEUED_SUBMIT_LOST");
        hold_response=0;
        wait_complete(0);
        for(i=0;i<65536;i=i+1) begin
            if(i>='h102 && i<'h108) begin
                if(memory[i] !== (i%2 ? 8'h12 : 8'h34)) $fatal(1,"SNAPSHOT_CHANGED");
            end else if(i>='h200 && i<'h206) begin
                if(memory[i]!==8'hff) $fatal(1,"QUEUED_SNAPSHOT_CHANGED");
            end else if(memory[i]!==8'ha5) $fatal(1,"SNAPSHOT_OVERRUN");
        end

        // Fill all eight slots while B is withheld, reject the ninth without
        // advancing its token, then reuse the ring after head/tail wrap.
        for(j=0;j<2;j=j+1) begin
            configure(1,'h400,1,1,2,0,'h100,'he000);
            apb_read(`ENGINE_REG_ACCEPTED,old_completed);
            hold_response=1;
            for(i=0;i<8;i=i+1) begin
                apb_write(`ENGINE_REG_DST,'h400+2*i);
                apb_write(`ENGINE_REG_COLOR,'h100*j+i);
                apb_write(`ENGINE_REG_SUBMIT,1);
            end
            apb_read(`ENGINE_REG_QUEUE_LEVEL,value);
            if(value!=8) $fatal(1,"FULL_QUEUE_LEVEL");
            apb_write(`ENGINE_REG_SUBMIT,1,1);
            apb_read(`ENGINE_REG_ACCEPTED,value);
            if(value!=old_completed+8) $fatal(1,"FULL_QUEUE_TOKEN");
            hold_response=0;
            wait_complete(0);
            for(i=0;i<8;i=i+1)
                if({memory['h401+2*i],memory['h400+2*i]}!==16'h100*j+i)
                    $fatal(1,"QUEUE_RING_SNAPSHOT");
        end

        configure(1,'h100,300,1,600,'h4321,'h100,'he000);
        inject_response=2;
        start_bursts=bursts;
        apb_write(`ENGINE_REG_SUBMIT,1);
        wait_complete(3);
        if(bursts<start_bursts+1 || bursts>start_bursts+2) $fatal(1,"CONTINUED_AFTER_ERROR");
        inject_response=0;

        // 系统复位同时复位主口和内存模型，不模拟不安全的单边AXI中止。
        configure(1,'h100,300,1,600,1,'h100,'he000);
        hold_response=1;
        apb_write(`ENGINE_REG_SUBMIT,1);
        wait(pending);
        @(negedge clk); rst_n=0;
        repeat(5) @(negedge clk);
        hold_response=0; rst_n=1;
        apb_read(`ENGINE_REG_COMPLETED,value);
        if(value!=0) $fatal(1,"RESET_SEQUENCE");
        configure(1,'h100,1,1,2,'hbeef,'h100,'he000);
        apb_write(`ENGINE_REG_SUBMIT,1);
        wait_complete(0);
        $display("PASS cases=%0d bursts=%0d beats=%0d responses=%0d cycles=%0d",case_count,bursts,writes,responses,cycle);
        done=1;
        #1; $finish;
    end
    initial begin
        #100000000;
        if (!done) $fatal(1,"GLOBAL_TIMEOUT");
    end
endmodule
`default_nettype wire
