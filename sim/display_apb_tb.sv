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
        .V_ACTIVE(2),.V_FRONT(1),.V_SYNC(1),.V_BACK(1)) dut (
        .clk(clk),.rst_n(rst_n),.pixel_ce(pixel_ce),.paddr({4'b0,paddr[11:0]}),
        .psel(display_select),.penable(penable),.pwrite(pwrite),.pwdata(pwdata),
        .prdata(display_data),.pready(display_ready),.pslverr(display_error),
        .render_busy(render_busy),.render_completed(render_completed),.render_result(render_result),
        .de(),.hsync(),.vsync(),.rgb(),.pixel_x(),.pixel_y(),
        .m_arvalid(arvalid),.m_arready(arready),.m_araddr(),.m_arid(),.m_arlen(arlen),.m_arsize(),.m_arburst(),
        .m_rvalid(rvalid),.m_rlast(rlast),.m_rready(rready),.m_rdata(128'b0),.m_rid(4'b0),.m_rresp(2'b0));
    integer checks=0,wait_cycles=0;
    reg done=0;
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
        for(integer addr=16'h106c;addr<=16'h1078;addr=addr+4) begin
            access(0,addr,0); if(value!=0) $fatal(1,"fault snapshot not reset");
            access(1,addr,1,1);
        end
        access(0,16'h1001,0,1);access(0,16'h2000,0,1);access(1,16'h1000,0,1);
        access(1,16'h1014,32'h1000);access(1,16'h1018,32'h1000);access(1,16'h101c,32'd32);
        access(1,16'h1024,1);
        access(0,16'h1008,0);
        if (!(value & `DISPLAY_STATUS_CONFIG_ERROR) || (value & `DISPLAY_STATUS_ENABLED)) $fatal(1,"非法配置结果错误");
        access(1,16'h1018,32'h2000);access(1,16'h1024,1);
        access(0,16'h1008,0);if(!(value & `DISPLAY_STATUS_ENABLED) || (value & `DISPLAY_STATUS_CONFIG_ERROR)) $fatal(1,"配置重试失败");
        access(1,16'h101c,48,1);access(0,16'h101c,0);if(value!=32) $fatal(1,"运行中配置被修改");
        access(1,16'h1024,1,1);
        access(1,16'h1030,3);access(1,16'h1038,1,1);
        access(1,16'h1030,1);render_busy=1;access(1,16'h1038,1,1);render_busy=0;
        render_result=3;access(1,16'h1038,1,1);render_result=0;
        access(1,16'h1034,7);access(1,16'h1038,3,1);
        // 在途旧AR拖住消隐排空；合法发布必须保持APB等待，不能报错或提前完成。
        pixel_ce=1;
        fork
            access(1,16'h1038,1);
            begin repeat(16) @(negedge clk);allow_memory=1;end
        join
        if (!wait_cycles || !dut.publish_pending) $fatal(1,"发布等待/冻结状态错误");
        access(1,16'h1038,1,1);
        render_completed=2;access(1,16'h1030,2);access(1,16'h1038,1,1);
        wait(dut.presented_valid && dut.presented_token==1);
        access(0,16'h1040,0);if(value!=7) $fatal(1,"呈现帧号错误");
        access(0,16'h1050,0);saved_low=value;access(0,16'h1054,0);saved_high=value;
        repeat(400) @(negedge clk);
        access(0,16'h1050,0);if(value!=saved_low) $fatal(1,"重复帧改变首次呈现时间");
        access(0,16'h1054,0);if(value!=saved_high) $fatal(1,"时间高字变化");
        access(0,16'h1064,0);if(value!=1) $fatal(1,"拒绝操作改变已发布令牌");
        access(1,16'h1030,32'h80000001);
        render_busy=1;access(1,16'h1038,2,1);render_busy=0;
        render_result=3; // Prior engine errors do not invalidate CPU-rendered pixels.
        access(1,16'h1034,8);access(1,16'h1038,2);
        access(1,16'h1038,2,1);
        wait(dut.presented_token==32'h80000001);
        access(0,16'h1040,0);if(value!=8) $fatal(1,"CPU publication frame missing");
        access(1,16'h1038,2,1);
        $display("DISPLAY_APB_PASS checks=%0d wait_cycles=%0d",checks,wait_cycles);
        done=1;$finish;
    end
    initial begin #100000; $fatal(1,"APB显示测试超时");end
endmodule
