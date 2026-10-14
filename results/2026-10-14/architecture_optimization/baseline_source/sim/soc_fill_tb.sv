`timescale 1ns/1ps
`default_nettype none

// 真实Sapphire CPU和Engine经共享互连访问一个AXI行为内存从端。
module soc_fill_tb #(parameter CORE_CLOCK_HZ=100000000);
    localparam READ_PORTS=2;
    reg clk = 0;
    always #(500000000.0/CORE_CLOCK_HZ) clk = ~clk;
    reg reset = 1;
    wire cpu_reset, memory_reset, uart_tx;
    wire [15:0] paddr;
    wire psel, penable, pwrite, pready, pslverr;
    wire [31:0] pwdata, prdata;
    localparam LOAD_PROGRAM = 1;
    wire rst_n = !memory_reset && !cpu_reset;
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

    EfxSapphireSoc cpu (
        .io_systemClk(clk), .io_memoryClk(clk), .io_asyncReset(reset),
        .io_systemReset(cpu_reset), .io_memoryReset(memory_reset),
        .system_uart_0_io_txd(uart_tx), .system_uart_0_io_rxd(1'b1),
        .io_apbSlave_0_PADDR(paddr), .io_apbSlave_0_PSEL(psel),
        .io_apbSlave_0_PENABLE(penable), .io_apbSlave_0_PWRITE(pwrite),
        .io_apbSlave_0_PWDATA(pwdata), .io_apbSlave_0_PRDATA(prdata),
        .io_apbSlave_0_PREADY(pready), .io_apbSlave_0_PSLVERROR(pslverr),
        .io_ddrA_aw_valid(awvalid[0]), .io_ddrA_aw_ready(awready[0]),
        .io_ddrA_aw_payload_addr(awaddr[0]), .io_ddrA_aw_payload_id(awid[0]),
        .io_ddrA_aw_payload_len(awlen[0]), .io_ddrA_aw_payload_size(awsize[0]),
        .io_ddrA_aw_payload_burst(awburst[0]),
        .io_ddrA_w_valid(wvalid[0]), .io_ddrA_w_ready(wready[0]),
        .io_ddrA_w_payload_data(wdata[0]), .io_ddrA_w_payload_strb(wstrb[0]),
        .io_ddrA_w_payload_last(wlast[0]), .io_ddrA_b_valid(bvalid[0]),
        .io_ddrA_b_ready(bready[0]), .io_ddrA_b_payload_resp(bresp[0]),
        .io_ddrA_b_payload_id(bid[0]),
        .io_ddrA_ar_valid(arvalid[0]), .io_ddrA_ar_ready(arready[0]),
        .io_ddrA_ar_payload_addr(araddr[0]), .io_ddrA_ar_payload_id(arid[0]),
        .io_ddrA_ar_payload_len(arlen[0]), .io_ddrA_ar_payload_size(arsize[0]),
        .io_ddrA_ar_payload_burst(arburst[0]),
        .io_ddrA_r_valid(rvalid[0]), .io_ddrA_r_ready(rready[0]),
        .io_ddrA_r_payload_data(rdata[0]), .io_ddrA_r_payload_id(rid[0]),
        .io_ddrA_r_payload_resp(rresp[0]), .io_ddrA_r_payload_last(rlast[0]),
        // 未使用的外设输入全部明确赋值，禁止悬空输入进入CPU模型。
        .jtagCtrl_tck(1'b0), .jtagCtrl_tdi(1'b0), .jtagCtrl_enable(1'b0),
        .jtagCtrl_capture(1'b0), .jtagCtrl_shift(1'b0),
        .jtagCtrl_update(1'b0), .jtagCtrl_reset(1'b0),
        .system_gpio_0_io_read(4'b0), .userInterruptA(1'b0),
        .system_i2c_0_io_scl_read(1'b1), .system_i2c_0_io_sda_read(1'b1),
        .system_spi_0_io_data_0_read(1'b1), .system_spi_0_io_data_1_read(1'b1),
        .system_spi_0_io_data_2_read(1'b1), .system_spi_0_io_data_3_read(1'b1),
        .axiAInterrupt(1'b0), .axiA_awready(1'b0), .axiA_wready(1'b0),
        .axiA_bvalid(1'b0), .axiA_bid(8'b0), .axiA_bresp(2'b0),
        .axiA_arready(1'b0), .axiA_rvalid(1'b0), .axiA_rlast(1'b0),
        .axiA_rdata(32'b0), .axiA_rid(8'b0), .axiA_rresp(2'b0),
        .io_ddrMasters_0_clk(clk), .io_ddrMasters_0_ar_valid(1'b0),
        .io_ddrMasters_0_ar_payload_prot(3'b0), .io_ddrMasters_0_ar_payload_qos(4'b0),
        .io_ddrMasters_0_ar_payload_cache(4'b0), .io_ddrMasters_0_ar_payload_lock(1'b0),
        .io_ddrMasters_0_ar_payload_burst(2'b01), .io_ddrMasters_0_ar_payload_size(3'b010),
        .io_ddrMasters_0_ar_payload_len(8'b0), .io_ddrMasters_0_ar_payload_region(4'b0),
        .io_ddrMasters_0_ar_payload_id(4'b0), .io_ddrMasters_0_ar_payload_addr(32'b0),
        .io_ddrMasters_0_r_ready(1'b1), .io_ddrMasters_0_aw_valid(1'b0),
        .io_ddrMasters_0_aw_payload_prot(3'b0), .io_ddrMasters_0_aw_payload_qos(4'b0),
        .io_ddrMasters_0_aw_payload_cache(4'b0), .io_ddrMasters_0_aw_payload_lock(1'b0),
        .io_ddrMasters_0_aw_payload_burst(2'b01), .io_ddrMasters_0_aw_payload_size(3'b010),
        .io_ddrMasters_0_aw_payload_len(8'b0), .io_ddrMasters_0_aw_payload_region(4'b0),
        .io_ddrMasters_0_aw_payload_id(4'b0), .io_ddrMasters_0_aw_payload_addr(32'b0),
        .io_ddrMasters_0_w_valid(1'b0), .io_ddrMasters_0_w_payload_last(1'b0),
        .io_ddrMasters_0_w_payload_strb(4'b0), .io_ddrMasters_0_w_payload_data(32'b0),
        .io_ddrMasters_0_b_ready(1'b1),
        // 这些输出在本用例中不消费，显式留空以便发现新增或漏接端口。
        .jtagCtrl_tdo(), .io_ddrA_aw_payload_region(), .io_ddrA_aw_payload_lock(awlock[0]),
        .io_ddrA_aw_payload_cache(awcache[0]), .io_ddrA_aw_payload_qos(awqos[0]), .io_ddrA_aw_payload_prot(awprot[0]),
        .io_ddrA_ar_payload_region(), .io_ddrA_ar_payload_lock(arlock[0]), .io_ddrA_ar_payload_cache(arcache[0]),
        .io_ddrA_ar_payload_qos(arqos[0]), .io_ddrA_ar_payload_prot(arprot[0]),
        .io_ddrMasters_0_aw_ready(), .io_ddrMasters_0_w_ready(), .io_ddrMasters_0_b_valid(),
        .io_ddrMasters_0_b_payload_id(), .io_ddrMasters_0_b_payload_resp(),
        .io_ddrMasters_0_ar_ready(), .io_ddrMasters_0_r_valid(), .io_ddrMasters_0_r_payload_data(),
        .io_ddrMasters_0_r_payload_id(), .io_ddrMasters_0_r_payload_resp(),
        .io_ddrMasters_0_r_payload_last(), .io_ddrMasters_0_reset(),
        .axiA_awvalid(), .axiA_awaddr(), .axiA_awid(), .axiA_awregion(), .axiA_awlen(),
        .axiA_awsize(), .axiA_awburst(), .axiA_awlock(), .axiA_awcache(), .axiA_awqos(),
        .axiA_awprot(), .axiA_wvalid(), .axiA_wdata(), .axiA_wstrb(), .axiA_wlast(),
        .axiA_bready(), .axiA_arvalid(), .axiA_araddr(), .axiA_arid(), .axiA_arregion(),
        .axiA_arlen(), .axiA_arsize(), .axiA_arburst(), .axiA_arlock(), .axiA_arcache(),
        .axiA_arqos(), .axiA_arprot(), .axiA_rready(),
        .system_i2c_0_io_sda_write(), .system_i2c_0_io_scl_write(),
        .system_gpio_0_io_write(), .system_gpio_0_io_writeEnable(),
        .system_spi_0_io_sclk_write(), .system_spi_0_io_data_0_writeEnable(),
        .system_spi_0_io_data_0_write(), .system_spi_0_io_data_1_writeEnable(),
        .system_spi_0_io_data_1_write(), .system_spi_0_io_data_2_writeEnable(),
        .system_spi_0_io_data_2_write(), .system_spi_0_io_data_3_writeEnable(),
        .system_spi_0_io_data_3_write(), .system_spi_0_io_ss()
    );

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
        .m_axi_bvalid(bvalid[1]), .m_axi_bready(bready[1])
    );

    integer cpu_writes = 0, engine_writes = 0, cycles = 0, contention = 0, read_contention = 0, engine_reads = 0;
    initial begin
        #200 reset = 0;
        #20000000 $fatal(1, "SOC仿真超时");
    end
    always @(posedge clk) begin
        cycles <= cycles + 1;
        if (rst_n) begin
            if (rvalid[1] && rready[1]) engine_reads<=engine_reads+1;
            if ((arvalid[0] && arvalid[1]) || (shared_ddr.read_count!=0 && arvalid[!shared_ddr.r_owner[shared_ddr.r_head]]))
                read_contention<=read_contention+1;
            if (wvalid[0] && wready[0]) cpu_writes <= cpu_writes + 1;
            if (wvalid[1] && wready[1]) engine_writes <= engine_writes + 1;
            if ((awvalid[0] && awvalid[1]) ||
                (shared_ddr.write_count != 0 && awvalid[!shared_ddr.w_owner[shared_ddr.w_head]])) contention <= contention + 1;
            if (psel && penable && pready && pslverr) $fatal(1, "CPU的APB访问返回错误 地址%x", paddr);
        end
    end

    // 按串口波特率采样，独立于可配置的CPU时钟。
    reg [7:0] uart_byte;
    string uart_line = "";
    reg done = 0;
    initial forever begin
        @(negedge uart_tx);
        #(500000000.0/115200.0);
        if (uart_tx !== 0) $fatal(1, "UART起始位错误");
        for (integer bit_index = 0; bit_index < 8; bit_index = bit_index + 1) begin
            #(1000000000.0/115200.0); uart_byte[bit_index] = uart_tx;
        end
        #(1000000000.0/115200.0);
        if (uart_tx !== 1) $fatal(1, "UART停止位错误");
        if (uart_byte == 10) begin
            $display("CPU_UART: %s", uart_line);
            if (uart_line.len() >= 15 && uart_line.substr(0,14) == "SOC_RENDER_FAIL") $fatal(1, "CPU报告校验失败");
            if (uart_line.len() >= 15 && uart_line.substr(0,14) == "SOC_RENDER_PASS") begin
                for (integer offset = 0; offset < 4096; offset = offset + 2) begin
                    if (offset >= 18 && (offset - 18) / 96 < 7 && (offset - 18) % 96 < 70) begin
                        if ({ram.peek(32768+offset+1), ram.peek(32768+offset)} !== 16'h39e7)
                            $fatal(1, "独立像素检查失败 offset=%0d", offset);
                    end else if ({ram.peek(32768+offset+1), ram.peek(32768+offset)} !== 16'ha55a)
                        $fatal(1, "哨兵检查失败 offset=%0d", offset);
                end
                // 两次32x8非对齐复制各读88拍（首尾16位，中段128位）；
                // KEY素材、ALPHA素材和背景各读一拍，共179拍。
                if (engine.accepted != 5 || engine.completed != 5 || engine.last_result != 0 || engine_writes != 117 || contention == 0 || read_contention == 0 || engine_reads != 2*88+3)
                    $fatal(1, "命令执行证据不完整");
                for (integer i = 0; i < 64; i++)
                    if ({ram.peek(28'h9013+2*i), ram.peek(28'h9012+2*i)} !== (16'h6200+i))
                        $fatal(1, "CPU并发写区错误 i=%0d", i);
                for (integer i=0;i<2048;i++) begin
                    integer x,y,px,py;
                    reg [15:0] wanted;
                    wanted=16'ha55a;
                    if (i*2>=6) begin
                        x=((i*2-6)%120)/2; y=(i*2-6)/120;
                        if (x<48 && y<12) begin
                            px=x; py=y;
                            if (x>=3 && x<35 && y>=1 && y<9) begin px=x-3; py=y-1; end
                            if (px<32 && py<8) wanted=16'h5800 ^ ((py+2)*64+px+5);
                        end
                    end
                    if ({ram.peek(28'hb001+2*i),ram.peek(28'hb000+2*i)}!==wanted)
                        $fatal(1,"复制/重叠独立回读错误 i=%0d",i);
                end
                for (integer i=0;i<32;i++) begin
                    integer x,red,green,blue;
                    reg [15:0] wanted;
                    wanted=16'ha55a;
                    if (i>=8 && i<16 && (i&1)) begin
                        x=i-8;
                        red=(31*127+127)/255;
                        green=(63*128+127)/255;
                        blue=((31-x)*128+x*127+127)/255;
                        wanted=(red<<11)|(green<<5)|blue;
                    end
                    if ({ram.peek(28'he101+2*i),ram.peek(28'he100+2*i)}!==wanted)
                        $fatal(1,"颜色键/Alpha图层独立回读错误 i=%0d",i);
                end
                $display("SOC_PASS cycles=%0d reads=%0d cpu_write_beats=%0d engine_write_beats=%0d contention_cycles=%0d engine_read_beats=%0d read_contention_cycles=%0d", cycles, ram.reads, cpu_writes, engine_writes, contention, engine_reads, read_contention);
                done = 1; $finish;
            end
            uart_line = "";
        end else uart_line = {uart_line, uart_byte};
    end
endmodule
`default_nettype wire
