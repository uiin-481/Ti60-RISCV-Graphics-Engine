`timescale 1ns/1ps
`default_nettype none
module display_cdc_tb;
    reg core_clk=0,pixel_clk=0,core_rst_n=0,pixel_rst_n=0;
    real pixel_half=6.734;
    always #5 core_clk=~core_clk;
    initial begin #1.3; forever #(pixel_half) pixel_clk=~pixel_clk; end
    reg done=0;
    integer apb_count=0,read_count=0;
    reg [15:0] s_paddr=0;
    reg s_psel=0,s_penable=0,s_pwrite=0;
    reg [31:0] s_pwdata=0;
    wire [31:0] s_prdata;
    wire s_pready,s_pslverr;
    reg render_busy=0;
    reg [31:0] render_completed=0,render_result=0;
    wire [15:0] p_paddr;
    wire p_psel,p_penable,p_pwrite,p_pready,p_pslverr,p_render_busy;
    wire [31:0] p_pwdata,p_prdata,p_render_completed,p_render_result;
    reg apb_pause=1;
    assign p_pready=!apb_pause;
    assign p_prdata=p_pwdata ^ p_render_completed ^ p_render_result ^ {15'd0,p_render_busy,p_paddr};
    assign p_pslverr=p_paddr==16'hf000;
    display_apb_cdc control_bridge (.*);
    reg s_arvalid=0,s_rready=0;
    wire s_arready,s_rvalid,s_rlast;
    reg [27:0] s_araddr=0;
    reg [3:0] s_arid=0;
    reg [7:0] s_arlen=0;
    reg [2:0] s_arsize=4;
    reg [1:0] s_arburst=1;
    wire [127:0] s_rdata;
    wire [3:0] s_rid;
    wire [1:0] s_rresp;
    wire m_arvalid,m_arready,m_rvalid,m_rlast,m_rready;
    wire [27:0] m_araddr;
    wire [3:0] m_arid,m_rid;
    wire [7:0] m_arlen;
    wire [2:0] m_arsize;
    wire [1:0] m_arburst,m_rresp;
    wire [127:0] m_rdata;
    reg active=0,read_pause=0;
    reg [27:0] address;
    reg [3:0] id;
    reg [7:0] length,beat;
    integer ticks=0;
    assign m_arready=core_rst_n && !read_pause && !active && ticks%3!=0;
    assign m_rvalid=core_rst_n && active && !read_pause && ticks%4!=0;
    assign m_rdata={4{32'h12340000+{4'd0,address}+{24'd0,beat}}};
    assign m_rid=id;
    assign m_rresp=(id==3 && beat==1) ? 2'b10 : 2'b00;
    assign m_rlast=beat==length;
    display_read_cdc memory_bridge (.*);
    always @(posedge core_clk) begin
        ticks++;
        if (!core_rst_n) begin active<=0; beat<=0; end
        else begin
            if (m_arvalid && m_arready) begin
                if (m_arsize!=4 || m_arburst!=1) $fatal(1,"读请求跨域损坏");
                address<=m_araddr; id<=m_arid; length<=m_arlen; beat<=0; active<=1;
            end
            if (m_rvalid && m_rready) begin
                if (m_rlast) active<=0;
                else beat<=beat+1'b1;
            end
        end
    end
    task apb_transfer(input [15:0] addr,input [31:0] value,input bit error);
        reg [31:0] expected;
        @(negedge core_clk); s_psel=1; s_penable=0; s_pwrite=1; s_paddr=addr; s_pwdata=value;
        render_busy=1; render_completed=32'habcdef01; render_result=32'hdeadbeef;
        expected=value ^ 32'habcdef01 ^ 32'hdeadbeef ^ {15'd0,1'b1,addr};
        @(negedge core_clk); s_penable=1;
        wait(p_penable);
        // 源凭证随后变化，像素域仍须持有本次事务的同一份快照。
        @(negedge core_clk); render_busy=0; render_completed=7; render_result=0;
        repeat(7) begin
            @(posedge pixel_clk); #1;
            if (!p_psel || !p_penable || p_prdata!==expected || s_pready) $fatal(1,"APB等待/快照不稳定");
        end
        @(negedge pixel_clk); apb_pause=0;
        do @(posedge core_clk); while(!s_pready);
        if (s_prdata!==expected || s_pslverr!==error) $fatal(1,"APB响应跨域损坏");
        @(negedge core_clk); s_psel=0; s_penable=0; apb_pause=1; apb_count++;
    endtask
    task read_transfer(input [7:0] len,input [3:0] tid);
        reg [134:0] held;
        @(negedge pixel_clk); s_arvalid=1; s_araddr=28'h2000; s_arid=tid; s_arlen=len;
        do @(posedge pixel_clk); while(!s_arready);
        @(negedge pixel_clk); s_arvalid=0;
        for(integer i=0;i<=len;i++) begin
            wait(s_rvalid); #0.1; held={s_rlast,s_rresp,s_rid,s_rdata};
            if(i==0 && len>15 && (!active || beat==length)) $fatal(1,"跨域返回等待了整个长突发，未流式传输");
            repeat(3) begin
                @(posedge pixel_clk); #0.1;
                if (!s_rvalid || {s_rlast,s_rresp,s_rid,s_rdata}!==held) $fatal(1,"背压期间响应不稳定");
            end
            if (s_rdata!=={4{32'h12340000+{4'd0,s_araddr}+i}} || s_rid!==tid || s_rlast!==(i==len) ||
                s_rresp!==((tid==3 && i==1) ? 2'b10 : 2'b00)) $fatal(1,"跨域数据/顺序/错误响应不一致");
            @(negedge pixel_clk); s_rready=1;
            @(posedge pixel_clk); @(negedge pixel_clk); s_rready=0;
        end
        read_count++;
    endtask
    task reset_both;
        #2 core_rst_n=0; pixel_rst_n=0;
        s_psel=0; s_penable=0; s_arvalid=0; s_rready=0;
        repeat(3) @(negedge core_clk); core_rst_n=1;
        repeat(2) @(negedge pixel_clk); pixel_rst_n=1;
        repeat(6) @(posedge pixel_clk);
        if (s_rvalid || s_pready || p_psel || m_arvalid) $fatal(1,"复位后残留跨域事务");
    endtask
    initial begin
        reset_both();
        apb_transfer(16'h0038,32'h12345678,0);
        apb_transfer(16'hf000,32'h87654321,1);
        read_transfer(0,1); read_transfer(15,3); read_transfer(119,3); read_transfer(255,4);
        // 像素域也可能比系统域快，验证握手不依赖固定时钟比。
        pixel_half=4.3;
        read_transfer(1,2); read_transfer(15,4); read_transfer(119,3); read_transfer(255,4);
        // 同时挂住APB与DDR地址，然后联动复位，旧响应不得污染下一轮。
        @(negedge core_clk); s_psel=1; s_penable=1; read_pause=1;
        @(negedge pixel_clk); s_arvalid=1;
        wait(p_penable && m_arvalid);
        reset_both(); read_pause=0;
        apb_transfer(16'h0068,32'ha5a55a5a,0);
        // 在返回缓冲尚未消费时复位。
        @(negedge pixel_clk); s_arvalid=1; s_arlen=3;
        wait(s_arready); @(posedge pixel_clk); @(negedge pixel_clk); s_arvalid=0;
        wait(s_rvalid); reset_both();
        read_transfer(3,5);
        $display("DISPLAY_CDC_PASS apb=%0d bursts=%0d clock_ratios=2 reset_inflight=2",apb_count,read_count);
        done=1; $finish;
    end
    initial #300000 $fatal(1,"CDC定向检查超时");
endmodule
`default_nettype wire
