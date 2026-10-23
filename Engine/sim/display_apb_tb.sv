`timescale 1ns/1ps
`include "display_regs.vh"
module display_apb_tb;
    reg clk=0,rst_n=0,pixel_ce=0;
    always #5 clk=~clk;
    reg [15:0] paddr=0;
    reg [31:0] pwdata=0;
    reg psel=0,penable=0,pwrite=0;
    wire [31:0] prdata,display_data;
    wire pready,pslverr,display_ready,display_error,engine_select,display_select;
    graphics_apb_decode decode(.platform_select(),.platform_data(32'b0),.platform_ready(1'b1),.platform_error(1'b1),.paddr(paddr),.psel(psel),.penable(penable),
        .engine_select(engine_select),.display_select(display_select),.engine_data(32'h12345678),
        .display_data(display_data),.engine_ready(1'b1),.display_ready(display_ready),
        .engine_error(1'b0),.display_error(display_error),.prdata(prdata),.pready(pready),.pslverr(pslverr));
    reg render_busy=0;
    reg [31:0] render_completed=1,render_result=0;
    wire arvalid,rready;
    wire [7:0] arlen;
    reg allow_memory=0,rvalid=0,rlast=0,reading=0;
    integer remaining=0;
    wire arready=allow_memory && !reading && !rvalid;
    // 只需有界响应数据；像素正确性由扫描联合测试和CPU联合测试负责。
    always @(posedge clk) begin
        if (!rst_n) begin reading<=0;rvalid<=0;rlast<=0;remaining<=0;end
        else begin
            if (arvalid && arready) begin reading<=1;remaining<=arlen+1;end
            if (reading && !rvalid) begin rvalid<=1;rlast<=remaining==1;end
            if (rvalid && rready) begin
                rvalid<=0;remaining<=remaining-1;
                if (remaining==1) reading<=0;
            end
        end
    end
    display_apb #(.H_ACTIVE(16),.H_FRONT(8),.H_SYNC(4),.H_BACK(4),
        .V_ACTIVE(2),.V_FRONT(1),.V_SYNC(1),.V_BACK(1),.ALLOW_HALF_HEIGHT(1),.ZOOM2X(1)) dut (
        .clk(clk),.rst_n(rst_n),.pixel_ce(pixel_ce),.paddr({4'b0,paddr[11:0]}),
        .psel(display_select),.penable(penable),.pwrite(pwrite),.pwdata(pwdata),
        .prdata(display_data),.pready(display_ready),.pslverr(display_error),
        .render_busy(render_busy),.render_completed(render_completed),.render_result(render_result),
        .de(),.hsync(),.vsync(),.rgb(),.pixel_x(),.pixel_y(),
        .m_arvalid(arvalid),.m_arready(arready),.m_araddr(),.m_arid(),.m_arlen(arlen),.m_arsize(),.m_arburst(),
        .m_rvalid(rvalid),.m_rlast(rlast),.m_rready(rready),.m_rdata(128'b0),.m_rid(4'b0),.m_rresp(2'b0));
    integer checks=0,wait_cycles=0;
    reg done=0;
    always @(negedge clk) if(rst_n && dut.scanout.zoom!==dut.frame_mode)
        $fatal(1,"Game zoom must follow the visible frame, not the back-buffer height");
    reg [31:0] value,saved_low,saved_high;
    task automatic access(input bit writing,input [15:0] address,input [31:0] data,input bit error_expected=0);
        @(negedge clk);psel=1;penable=0;pwrite=writing;paddr=address;pwdata=data;
        @(negedge clk);penable=1;
        do begin
            @(posedge clk);
            if (!pready) wait_cycles++;
        end while (!pready);
        if (pslverr!==error_expected) $fatal(1,"APB响应错误 address=%x",address);
        value=prdata;checks++;
        @(negedge clk);psel=0;penable=0;pwrite=0;
    endtask
    initial begin
        repeat(4) @(negedge clk);rst_n=1;
        access(0,16'h0000,0);if(value!=32'h12345678) $fatal(1,"Engine区域路由错误");
        access(0,16'h1000,0);if(value!=`DISPLAY_ID_VALUE) $fatal(1,"显示ID错误");
        access(0,16'h100c,0);if(value!=16) $fatal(1,"Default full width changed");
        access(1,16'h100c,16,1);access(0,16'h1010,0);if(value!=2) $fatal(1,"Default full height changed");access(1,16'h1010,3,1);
        access(1,16'h1010,1);access(0,16'h1010,0);if(value!=1) $fatal(1,"Half height selection failed");
        access(1,16'h1020,32'h80000000);
        for(integer addr=16'h106c;addr<=16'h1078;addr=addr+4) begin
            access(0,addr,0); if(value!=0) $fatal(1,"fault snapshot not reset");
            access(1,addr,1,1);
        end
        access(0,16'h1001,0,1);access(0,16'h2000,0,1);access(1,16'h1000,0,1);
        access(1,16'h107c,32'h3000);access(1,16'h1014,32'h1000);access(1,16'h1018,32'h1000);access(1,16'h101c,32'd32);
        access(1,16'h1024,1);
        do access(0,16'h1008,0); while(value & `DISPLAY_STATUS_CONFIG_BUSY);
        if (!(value & `DISPLAY_STATUS_CONFIG_ERROR) || (value & `DISPLAY_STATUS_ENABLED)) $fatal(1,"非法配置结果错误");
        access(1,16'h1018,32'h2000);access(1,16'h1024,1);
        do access(0,16'h1008,0); while(value & `DISPLAY_STATUS_CONFIG_BUSY);
        if(!(value & `DISPLAY_STATUS_ENABLED) || (value & `DISPLAY_STATUS_CONFIG_ERROR)) $fatal(1,"配置重试失败");
        access(1,16'h101c,48,1);access(0,16'h101c,0);if(value!=32) $fatal(1,"运行中配置被修改");
        render_busy=1;access(1,16'h1010,2,1);render_busy=0;
        access(0,16'h1010,0);if(value!=1) $fatal(1,"Busy render changed height");
        access(0,16'h102c,0);if(value!=32'h2020) $fatal(1,"Half-height write window incorrect");
        access(1,16'h1024,1,1);
        access(1,16'h1030,3);access(1,16'h1038,1,1);
        access(1,16'h1030,1);render_busy=1;access(1,16'h1038,1,1);render_busy=0;
        render_result=3;access(1,16'h1038,1,1);render_result=0;
        access(1,16'h1034,32'h80000007);access(1,16'h1038,3,1);
        access(1,16'h1038,1);
        access(0,16'h1028,0);if(value!=32'h3000) $fatal(1,"Third surface unavailable");
        access(1,16'h1038,1,1); // duplicate token
        render_completed=2;access(1,16'h1030,2);access(1,16'h1034,32'h80000008);access(1,16'h1038,1);
        access(0,16'h1008,0);if(value & `DISPLAY_STATUS_BACK_AVAILABLE) $fatal(1,"Queue overallocated surfaces");
        render_completed=3;access(1,16'h1030,3);access(1,16'h1038,1,1);
        access(1,16'h1010,2,1); // Queued frames own the old geometry.
        allow_memory=1;pixel_ce=1;
        wait(dut.front_id==32'h80000007);
        @(negedge clk);allow_memory=0;
        if(dut.underflow_frames!=0) $fatal(1,"Unexpected initial underflow");
        wait(dut.underflow_frames==1);
        @(negedge clk);allow_memory=1;
        // The accepted first image must not be bypassed by the second queued
        // image when its first attempt misses the first-pixel deadline.
        wait(dut.record_count==2);
        access(0,16'h1044,0);if(value!=1) $fatal(1,"First record overwritten");
        access(0,16'h1040,0);if(value!=32'h80000007) $fatal(1,"First frame id changed");
        access(0,16'h1050,0);saved_low=value;access(0,16'h1054,0);saved_high=value;
        repeat(400) @(negedge clk);
        access(0,16'h1050,0);if(value!=saved_low) $fatal(1,"First presentation time changed");
        access(0,16'h1054,0);if(value!=saved_high) $fatal(1,"Time high changed");
        access(1,16'h1080,2,1);access(1,16'h1080,1);
        access(0,16'h1044,0);if(value!=2) $fatal(1,"Second record missing");
        access(0,16'h1040,0);if(value!=32'h80000008) $fatal(1,"Second frame id changed");
        access(0,16'h1050,0);if(value<=saved_low) $fatal(1,"FIFO time ordering changed");
        access(1,16'h1080,2);access(0,16'h1008,0);
        if(value & `DISPLAY_STATUS_PRESENTED_VALID) $fatal(1,"Consumed record remained valid");
        access(1,16'h1080,2,1);
        access(1,16'h1030,32'h80000001);
        render_busy=1;access(1,16'h1038,2,1);render_busy=0;
        render_result=3; // CPU publication is independent of prior Engine errors.
        access(1,16'h1034,32'h80000009);access(1,16'h1038,2);
        access(1,16'h1038,2,1);
        wait(dut.presented_valid && dut.presented_token==32'h80000001);
        access(0,16'h1040,0);if(value!=32'h80000009) $fatal(1,"CPU publication missing");
        access(1,16'h1080,32'h80000001);
        if(dut.underflow_frames!=1 || dut.read_errors!=0) $fatal(1,"First-pixel fault coverage changed");
        access(1,16'h1010,2);
        do access(0,16'h1008,0); while(value & `DISPLAY_STATUS_CONFIG_BUSY);
        access(0,16'h1010,0);if(value!=2 || !dut.enabled) $fatal(1,"Full-height switch failed");
        access(0,16'h1084,0);if(value!=1) $fatal(1,"Staging modified visible geometry");
        access(1,16'h1010,1);
        do access(0,16'h1008,0); while(value & `DISPLAY_STATUS_CONFIG_BUSY);
        access(0,16'h1010,0);if(value!=1 || !dut.enabled) $fatal(1,"Half-height switch failed");
        if(dut.underflow_frames!=1 || dut.read_errors!=0) $fatal(1,"Geometry switch damaged DMA");
        $display("DISPLAY_APB_PASS checks=%0d wait_cycles=%0d first_pixel_underflow=1 fifo_order=preserved geometry_switch=pass",checks,wait_cycles);
        done=1;$finish;
    end
    initial begin #100000; $fatal(1,"APB显示测试超时");end
endmodule
