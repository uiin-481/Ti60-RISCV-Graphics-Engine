`default_nettype none
`include "engine_regs.vh"

// RGB565矩形填充：连续行合并为一个区间，最多四个在途突发。
module fill_axi128 (
    input wire clk, input wire rst_n,
    input wire cmd_valid, output wire cmd_ready,
    input wire [31:0] cmd_op, cmd_dst, cmd_width, cmd_height, cmd_stride,
    input wire [15:0] cmd_color,
    input wire [31:0] window_base, window_limit,
    output reg done, output reg [31:0] result,
    output wire [3:0] m_axi_awid,
    output wire [27:0] m_axi_awaddr,
    output wire [7:0] m_axi_awlen,
    output wire [2:0] m_axi_awsize,
    output wire [1:0] m_axi_awburst,
    output wire m_axi_awvalid, input wire m_axi_awready,
    output wire [127:0] m_axi_wdata,
    output reg [15:0] m_axi_wstrb,
    output wire m_axi_wlast, m_axi_wvalid, input wire m_axi_wready,
    input wire [3:0] m_axi_bid, input wire [1:0] m_axi_bresp,
    input wire m_axi_bvalid, output wire m_axi_bready
);
    localparam IDLE=0, CHECK=1, SPAN=2, RANGE=3, PLAN=4, ADDRESS=5, DATA=6, DRAIN=7;
    reg [2:0] state;
    reg [31:0] op, dst, width, height, stride, base, limit;
    reg [15:0] color;
    reg [31:0] row_start, row_end, cursor, rows_left;
    reg [7:0] beats, beat_index;
    reg [2:0] outstanding;
    reg write_failed;
    wire accepted=m_axi_awvalid && m_axi_awready;
    wire responded=m_axi_bvalid && m_axi_bready;
    wire bad_response=responded && (m_axi_bresp!=0 || m_axi_bid!=0);
    wire stop_writes=write_failed || bad_response;
    wire [63:0] row_bytes = {32'b0, width} << 1;
    // 高16位非零的高度在CHECK拒绝，合法范围只需16x32位乘法。
    reg [15:0] height_minus_one;
    reg [47:0] last_row_offset;
    reg [63:0] span_end;
    wire [31:0] remaining_beats = (row_end - cursor + 32'd15) >> 4;
    wire [31:0] boundary_beats = (32'd4096 - {20'b0, cursor[11:0]}) >> 4;
    wire [31:0] capped_beats = remaining_beats > 32'd16 ? 32'd16 : remaining_beats;
    wire [31:0] next_beats = capped_beats > boundary_beats ? boundary_beats : capped_beats;
    wire [31:0] beat_address = cursor + {20'b0, beat_index, 4'b0};
    wire [31:0] burst_end = cursor + {20'b0, beats, 4'b0};
    // Every beat is aligned. Compare its word once, then mask only the edges.
    wire first_word=beat_address[31:4]==row_start[31:4];
    wire end_word=beat_address[31:4]==row_end[31:4];
    integer lane;

    assign cmd_ready = state == IDLE;
    assign m_axi_awid = 4'd0;
    assign m_axi_awaddr = cursor[27:0];
    assign m_axi_awlen = beats - 8'd1;
    assign m_axi_awsize = 3'd4;
    assign m_axi_awburst = 2'b01;
    assign m_axi_awvalid = state == ADDRESS;
    assign m_axi_wdata = {8{color}};
    assign m_axi_wvalid = state == DATA;
    assign m_axi_wlast = beat_index == beats - 8'd1;
    assign m_axi_bready = outstanding != 0;

    always @* begin
        m_axi_wstrb = 16'b0;
        for (lane=0; lane<16; lane=lane+1)
            if ((!first_word || lane>=row_start[3:0]) &&
                (!end_word || lane<row_end[3:0]))
                m_axi_wstrb[lane] = 1'b1;
    end

    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            state <= IDLE;
            done <= 1'b0;
            result <= `ENGINE_RESULT_OK;
            op <= 0; dst <= 0; width <= 0; height <= 0; stride <= 0;
            base <= 0; limit <= 0; color <= 0;
            row_start <= 0; row_end <= 0; cursor <= 0; rows_left <= 0;
            beats <= 1; beat_index <= 0;
            height_minus_one <= 0; last_row_offset <= 0; span_end <= 0;
            outstanding<=0; write_failed<=0;
        end else begin
            done <= 1'b0;
            case ({accepted,responded})
                2'b10: outstanding<=outstanding+1'b1;
                2'b01: outstanding<=outstanding-1'b1;
                default: ;
            endcase
            if(bad_response) write_failed<=1;
            case (state)
                IDLE: if (cmd_valid) begin
                    outstanding<=0; write_failed<=0;
                    // 提交时锁存全部参数，后续影子寄存器写入不影响当前命令。
                    op <= cmd_op; dst <= cmd_dst; width <= cmd_width;
                    height <= cmd_height; stride <= cmd_stride; color <= cmd_color;
                    height_minus_one <= cmd_height[15:0] - 16'd1;
                    base <= window_base; limit <= window_limit;
                    state <= CHECK;
                end
                CHECK: begin
                    if (op != `ENGINE_OP_FILL) begin
                        result <= `ENGINE_RESULT_BAD_OP; done <= 1; state <= IDLE;
                    end else if (width > 65535 || height > 65535) begin
                        result <= `ENGINE_RESULT_BAD_RANGE; done <= 1; state <= IDLE;
                    end else if (width == 0 || height == 0) begin
                        result <= `ENGINE_RESULT_OK; done <= 1; state <= IDLE;
                    end else begin
                        // 地址跨度的乘法、加法和比较分别占一拍。
                        last_row_offset <= height_minus_one * stride;
                        state <= SPAN;
                    end
                end
                SPAN: begin
                    span_end <= {32'b0, dst} + {16'b0, last_row_offset} + row_bytes;
                    state <= RANGE;
                end
                RANGE: begin
                    if (dst[0] || stride[0] || base >= limit ||
                        limit > 32'h10000000 || dst < base ||
                        {32'b0, stride} < row_bytes || span_end > {32'b0, limit}) begin
                        result <= `ENGINE_RESULT_BAD_RANGE; done <= 1; state <= IDLE;
                    end else begin
                        // No row padding: the rectangle is one memory span.
                        // Edge strobes still protect bytes outside that span.
                        row_start <= dst;
                        row_end <= stride == row_bytes[31:0] ? span_end[31:0] : dst + row_bytes[31:0];
                        cursor <= {dst[31:4], 4'b0};
                        rows_left <= stride == row_bytes[31:0] ? 32'd1 : height;
                        state <= PLAN;
                    end
                end
                PLAN: begin
                    // 突发最多16拍，不跨有效区间或4KiB地址边界。
                    if(stop_writes) state<=DRAIN;
                    else if(outstanding<4) begin
                        beats <= next_beats[7:0]; beat_index <= 0; state <= ADDRESS;
                    end
                end
                ADDRESS: if (m_axi_awready) state <= DATA;
                DATA: if (m_axi_wready) begin
                    // The bus owns all transferred data, so the next burst
                    // can start before this burst's B response returns.
                    if (m_axi_wlast) begin
                        if(stop_writes) state<=DRAIN;
                        else if(burst_end<row_end) begin cursor<=burst_end; state<=PLAN; end
                        else if(rows_left>1) begin
                            row_start<=row_start+stride; row_end<=row_end+stride;
                            cursor<=(row_start+stride)&32'hfffffff0;
                            rows_left<=rows_left-1; state<=PLAN;
                        end else state<=DRAIN;
                    end
                    else beat_index <= beat_index + 8'd1;
                end
                DRAIN: if(outstanding==0) begin
                    result<=write_failed ? `ENGINE_RESULT_AXI_ERROR : `ENGINE_RESULT_OK;
                    done<=1; state<=IDLE;
                end
                default: state <= IDLE;
            endcase
        end
    end
endmodule
`default_nettype wire
