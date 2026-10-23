`timescale 1ns/1ps
`default_nettype none

// 单AXI从端行为内存。稀疏字节数组支持测试256MiB窗口顶端，不模拟DDR时序。
module axi128_memory #(parameter LOAD_PROGRAM = 0, parameter READ_STEP_BYTES = 0,
    parameter CONTINUOUS_READ = 0, parameter LATE_READ_ERROR = 0) (
    input wire clk, rst_n,
    input wire awvalid, output wire awready,
    input wire [27:0] awaddr, input wire [3:0] awid,
    input wire [7:0] awlen, input wire [2:0] awsize,
    input wire [1:0] awburst, input wire awlock,
    input wire [3:0] awcache, awqos, input wire [2:0] awprot,
    input wire wvalid, wlast, output wire wready,
    input wire [127:0] wdata, input wire [15:0] wstrb,
    output reg bvalid, input wire bready,
    output reg [3:0] bid, output reg [1:0] bresp,
    input wire arvalid, output wire arready,
    input wire [27:0] araddr, input wire [3:0] arid,
    input wire [7:0] arlen, input wire [2:0] arsize,
    input wire [1:0] arburst, input wire arlock,
    input wire [3:0] arcache, arqos, input wire [2:0] arprot,
    output reg rvalid, rlast, input wire rready,
    output reg [127:0] rdata, output reg [3:0] rid, output reg [1:0] rresp,
    input wire [1:0] inject_bresp, inject_rresp,
    input wire inject_bad_bid, inject_bad_rid,
    input wire pause_aw, pause_w, pause_ar, pause_r
);
    byte unsigned memory [bit [27:0]];
    reg [7:0] program_bytes [0:65535];
    initial if (LOAD_PROGRAM) begin
        $readmemh("memory.hex", program_bytes);
        for (integer i = 0; i < 65536; i++) memory[i] = program_bytes[i];
    end
    function automatic [7:0] peek(input bit [27:0] address);
        return memory.exists(address) ? memory[address] : 8'b0;
    endfunction

    reg writing, reading;
    integer write_address, write_left, write_step, response_delay;
    integer read_address, read_left, read_step;
    integer read_total;
    reg [1:0] saved_rresp;
    reg [3:0] saved_rid;
    integer writes = 0, reads = 0, write_bursts = 0, read_bursts = 0;
    reg [31:0] random_state = 32'h7a63f591;
    assign awready = rst_n && !writing && !bvalid && response_delay == 0 && random_state[0] && !pause_aw;
    assign wready = rst_n && writing && random_state[2] && !pause_w;
    assign arready = rst_n && !reading && !rvalid && random_state[4] && !pause_ar;

    always @(posedge clk) begin
        random_state <= {random_state[30:0], random_state[31] ^ random_state[21] ^ random_state[1] ^ random_state[0]};
        if (!rst_n) begin
            writing <= 0; reading <= 0; bvalid <= 0; rvalid <= 0; rlast <= 0;
            bid <= 0; bresp <= 0; rid <= 0; rresp <= 0; rdata <= 0;
            write_address <= 0; write_left <= 0; write_step <= 0; response_delay <= 0;
            read_address <= 0; read_left <= 0; read_step <= 0;
            read_total <= 0; saved_rresp <= 0; saved_rid <= 0;
        end else begin
            if (awvalid && awready) begin
                if (awid != 0 || awburst != 1 || awsize > 4 || awlock ||
                    (awaddr & (4095 & ~((1 << awsize) - 1))) + ((int'(awlen) + 1) << awsize) > 4096)
                    $fatal(1, "DDR收到非法AW addr=%x", awaddr);
                writing <= 1; write_address <= awaddr;
                write_left <= int'(awlen) + 1; write_step <= 1 << awsize;
                bid <= inject_bad_bid ? 4'hf : awid; bresp <= inject_bresp;
                write_bursts <= write_bursts + 1;
            end
            if (wvalid && wready) begin
                if (wlast !== (write_left == 1)) $fatal(1, "DDR收到错误WLAST");
                for (integer lane = 0; lane < 16; lane++) begin
                    if (wstrb[lane]) begin
                        if ((write_address & ~15) + lane < write_address ||
                            (write_address & ~15) + lane >= (write_address & ~(write_step - 1)) + write_step)
                            $fatal(1, "WSTRB超出本拍字节范围");
                        memory[(write_address & ~15) + lane] = wdata[lane*8 +: 8];
                    end
                end
                writes <= writes + 1;
                write_address <= (write_address & ~(write_step - 1)) + write_step;
                write_left <= write_left - 1;
                if (write_left == 1) begin writing <= 0; response_delay <= 3; end
            end
            if (response_delay > 0) begin
                response_delay <= response_delay - 1;
                if (response_delay == 1) bvalid <= 1;
            end
            if (bvalid && bready) bvalid <= 0;
            if (arvalid && arready) begin
                if (arid != 0 || arburst != 1 || arsize > 4 || arlock ||
                    (araddr & (4095 & ~((1 << arsize) - 1))) + ((int'(arlen) + 1) << arsize) > 4096)
                    $fatal(1, "DDR收到非法AR addr=%x", araddr);
                reading <= 1; read_address <= araddr; read_left <= int'(arlen) + 1;
                read_total <= int'(arlen) + 1;
                read_step <= READ_STEP_BYTES ? READ_STEP_BYTES : 1 << arsize;
                rid <= inject_bad_rid ? 4'hf : arid;
                rresp <= inject_rresp; read_bursts <= read_bursts + 1;
                saved_rid <= inject_bad_rid ? 4'hf : arid; saved_rresp <= inject_rresp;
            end
            if (reading && !rvalid && (CONTINUOUS_READ || random_state[5]) && !pause_r) begin
                for (integer lane = 0; lane < 16; lane++)
                    rdata[lane*8 +: 8] <= peek((read_address & ~15) + lane);
                rvalid <= 1; rlast <= (read_left == 1);
                // 长突发的末拍才报错，检查之前已进入混合流水的数据不会提前写到DDR。
                rresp <= LATE_READ_ERROR && read_total>=8 && read_left>1 ? 0 : saved_rresp;
                rid <= LATE_READ_ERROR && read_total>=8 && read_left>1 ? 0 : saved_rid;
            end
            if (rvalid && rready) begin
                rvalid <= 0; reads <= reads + 1;
                read_address <= (read_address & ~(read_step - 1)) + read_step;
                read_left <= read_left - 1;
                if (read_left == 1) reading <= 0;
                else if(CONTINUOUS_READ && !pause_r) begin
                    for (integer lane = 0; lane < 16; lane++)
                        rdata[lane*8 +: 8] <= peek((((read_address & ~(read_step-1))+read_step) & ~15)+lane);
                    rvalid <= 1; rlast <= (read_left == 2);
                    rresp <= LATE_READ_ERROR && read_total>=8 && read_left>2 ? 0 : saved_rresp;
                    rid <= LATE_READ_ERROR && read_total>=8 && read_left>2 ? 0 : saved_rid;
                end
            end
        end
    end
endmodule
`default_nettype wire
