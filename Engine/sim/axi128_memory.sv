`timescale 1ns/1ps
`default_nettype none

// 单AXI从端行为内存。稀疏字节数组支持测试256MiB窗口顶端，默认不模拟DDR时序。
// READ_LATENCY/WRITE_LATENCY非零时为性能模型：读突发首拍延迟固定周期；
// 写末拍后经固定周期回B，期间可接收后续写（最多8项在途），用于评估访存重叠。
// READ_QUEUE非零时可同时接受最多READ_QUEUE笔读地址：每笔自被接受起经READ_LATENCY
// 周期后按接受顺序返回，模拟能流水处理读请求的DDR控制器；为0时一次只处理一笔。
module axi128_memory #(parameter LOAD_PROGRAM = 0, parameter READ_STEP_BYTES = 0,
    parameter CONTINUOUS_READ = 0, parameter LATE_READ_ERROR = 0,
    parameter READ_LATENCY = 0, parameter WRITE_LATENCY = 0, parameter READ_QUEUE = 0) (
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
    // 性能模型的写响应队列与读首拍等待。
    longint cycle = 0;
    longint b_due [0:7];
    reg [3:0] b_queue_id [0:7];
    reg [1:0] b_queue_resp [0:7];
    reg [3:0] pending_bid;
    reg [1:0] pending_bresp;
    integer b_head = 0, b_tail = 0, b_count = 0, read_wait = 0;
    // 读请求队列（READ_QUEUE非零时使用）。
    longint r_due [0:15];
    reg [27:0] r_queue_addr [0:15];
    reg [7:0] r_queue_len [0:15];
    reg [2:0] r_queue_size [0:15];
    reg [3:0] r_queue_id [0:15];
    reg [1:0] r_queue_resp [0:15];
    integer r_head = 0, r_tail = 0, r_count = 0, peak_reads_in_flight = 0;
    wire b_room = WRITE_LATENCY ? b_count < 8 : !bvalid && response_delay == 0;
    assign awready = rst_n && !writing && b_room && random_state[0] && !pause_aw;
    assign wready = rst_n && writing && random_state[2] && !pause_w;
    assign arready = rst_n && (READ_QUEUE ? r_count < READ_QUEUE : !reading && !rvalid) &&
                     random_state[4] && !pause_ar;

    always @(posedge clk) begin
        random_state <= {random_state[30:0], random_state[31] ^ random_state[21] ^ random_state[1] ^ random_state[0]};
        cycle <= cycle + 1;
        if (!rst_n) begin
            b_head = 0; b_tail = 0; b_count = 0; read_wait <= 0;
            r_head = 0; r_tail = 0; r_count = 0;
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
                if (WRITE_LATENCY) begin
                    pending_bid <= inject_bad_bid ? 4'hf : awid; pending_bresp <= inject_bresp;
                end else begin
                    bid <= inject_bad_bid ? 4'hf : awid; bresp <= inject_bresp;
                end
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
                if (write_left == 1) begin
                    writing <= 0;
                    if (WRITE_LATENCY) begin
                        b_due[b_tail] = cycle + WRITE_LATENCY; b_queue_id[b_tail] = pending_bid;
                        b_queue_resp[b_tail] = pending_bresp; b_tail = (b_tail + 1) % 8; b_count = b_count + 1;
                    end else response_delay <= 3;
                end
            end
            if (response_delay > 0) begin
                response_delay <= response_delay - 1;
                if (response_delay == 1) bvalid <= 1;
            end
            if (WRITE_LATENCY) begin
                if (bvalid && bready) begin
                    bvalid <= 0; b_head = (b_head + 1) % 8; b_count = b_count - 1;
                end else if (!bvalid && b_count > 0 && cycle >= b_due[b_head]) begin
                    bvalid <= 1; bid <= b_queue_id[b_head]; bresp <= b_queue_resp[b_head];
                end
            end else if (bvalid && bready) bvalid <= 0;
            if (arvalid && arready) begin
                if (arid != 0 || arburst != 1 || arsize > 4 || arlock ||
                    (araddr & (4095 & ~((1 << arsize) - 1))) + ((int'(arlen) + 1) << arsize) > 4096)
                    $fatal(1, "DDR收到非法AR addr=%x", araddr);
                read_bursts <= read_bursts + 1;
                if (READ_QUEUE) begin
                    r_due[r_tail] = cycle + READ_LATENCY; r_queue_addr[r_tail] = araddr;
                    r_queue_len[r_tail] = arlen; r_queue_size[r_tail] = arsize;
                    r_queue_id[r_tail] = inject_bad_rid ? 4'hf : arid; r_queue_resp[r_tail] = inject_rresp;
                    r_tail = (r_tail + 1) % 16; r_count = r_count + 1;
                    if (r_count > peak_reads_in_flight) peak_reads_in_flight = r_count;
                end else begin
                    reading <= 1; read_address <= araddr; read_left <= int'(arlen) + 1;
                    read_total <= int'(arlen) + 1;
                    read_step <= READ_STEP_BYTES ? READ_STEP_BYTES : 1 << arsize;
                    rid <= inject_bad_rid ? 4'hf : arid;
                    rresp <= inject_rresp;
                    saved_rid <= inject_bad_rid ? 4'hf : arid; saved_rresp <= inject_rresp;
                    read_wait <= READ_LATENCY;
                end
            end
            // 队列模式：当前突发结束后取队首，到期才开始返回数据（等待已计入r_due）。
            if (READ_QUEUE && !reading && !rvalid && r_count > 0 && cycle >= r_due[r_head]) begin
                reading <= 1; read_address <= r_queue_addr[r_head];
                read_left <= int'(r_queue_len[r_head]) + 1; read_total <= int'(r_queue_len[r_head]) + 1;
                read_step <= READ_STEP_BYTES ? READ_STEP_BYTES : 1 << r_queue_size[r_head];
                rid <= r_queue_id[r_head]; rresp <= r_queue_resp[r_head];
                saved_rid <= r_queue_id[r_head]; saved_rresp <= r_queue_resp[r_head];
                read_wait <= 0;
                r_head = (r_head + 1) % 16; r_count = r_count - 1;
            end
            if (read_wait > 0) read_wait <= read_wait - 1;
            if (reading && !rvalid && read_wait == 0 && (CONTINUOUS_READ || random_state[5]) && !pause_r) begin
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
