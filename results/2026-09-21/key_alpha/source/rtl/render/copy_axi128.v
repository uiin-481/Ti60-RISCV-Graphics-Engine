`default_nettype none
`include "engine_regs.vh"

// 复制、颜色键和全局Alpha共用块缓冲；每块最多8像素，先读取再写入。
// 窄读只请求有效RGB565像素；128位写拍通过WSTRB保护邻接字节。
module copy_axi128 (
    input wire clk, rst_n, cmd_valid,
    input wire [31:0] cmd_src, cmd_dst, cmd_width, cmd_height, cmd_src_stride, cmd_dst_stride,
    input wire cmd_reverse,
    input wire cmd_blend, cmd_use_key,
    input wire [7:0] cmd_alpha,
    input wire [15:0] cmd_key,
    output reg done, output reg [31:0] result,
    output wire [3:0] m_axi_arid, output wire [27:0] m_axi_araddr,
    output wire [7:0] m_axi_arlen, output wire [2:0] m_axi_arsize,
    output wire [1:0] m_axi_arburst, output wire m_axi_arvalid,
    input wire m_axi_arready, input wire [127:0] m_axi_rdata,
    input wire [3:0] m_axi_rid, input wire [1:0] m_axi_rresp,
    input wire m_axi_rvalid, m_axi_rlast, output wire m_axi_rready,
    output wire [3:0] m_axi_awid, output wire [27:0] m_axi_awaddr,
    output wire [7:0] m_axi_awlen, output wire [2:0] m_axi_awsize,
    output wire [1:0] m_axi_awburst, output wire m_axi_awvalid,
    input wire m_axi_awready, output wire [127:0] m_axi_wdata,
    output wire [15:0] m_axi_wstrb, output wire m_axi_wvalid, m_axi_wlast,
    input wire m_axi_wready, input wire [3:0] m_axi_bid,
    input wire [1:0] m_axi_bresp, input wire m_axi_bvalid, output wire m_axi_bready
);
    localparam IDLE=0, PLAN=1, AR=2, READ=3, AW=4, WRITE=5, RESPONSE=6,
               DECIDE=7, DST_PLAN=8, DST_AR=9, DST_READ=10, ADVANCE=11;
    reg [3:0] state;
    reg [31:0] src_row, dst_row, src_stride, dst_stride, width, rows_left, pixels_left;
    reg reverse;
    reg [31:0] read_start, write_start;
    reg [3:0] pixels, read_index;
    reg [127:0] buffer_data;
    reg read_failed;
    reg blend, use_key;
    reg [7:0] alpha;
    reg [15:0] key, write_mask;
    // 正向游标为下一像素，反向游标为尚未复制区的排他末地址。
    wire [31:0] src_cursor = reverse ? src_row + (pixels_left << 1) : src_row + ((width-pixels_left) << 1);
    wire [31:0] dst_cursor = reverse ? dst_row + (pixels_left << 1) : dst_row + ((width-pixels_left) << 1);
    wire [31:0] dst_room = reverse ? (dst_cursor[3:0] == 0 ? 8 : {28'b0,dst_cursor[3:0]} >> 1) :
                                                  (32'd16 - {28'b0,dst_cursor[3:0]}) >> 1;
    wire [31:0] src_room = reverse ? (src_cursor[11:0] == 0 ? 2048 : {20'b0,src_cursor[11:0]} >> 1) :
                                                  (32'd4096 - {20'b0,src_cursor[11:0]}) >> 1;
    wire [31:0] part = pixels_left < dst_room ? pixels_left : dst_room;
    wire [31:0] planned = part < src_room ? part : src_room;
    wire [31:0] read_address = read_start + {27'b0,read_index,1'b0};
    wire [4:0] write_lane = {1'b0,write_start[3:0]} + {read_index,1'b0};
    wire [31:0] dst_read_address=write_start+{27'b0,read_index,1'b0};
    wire [15:0] source_pixel=m_axi_rdata[read_address[3:0]*8 +: 16];
    wire [15:0] mixed_pixel;
    blend_rgb565 mixer (
        .src(buffer_data[write_lane*8 +: 16]),
        .dst(m_axi_rdata[dst_read_address[3:0]*8 +: 16]), .alpha(alpha), .pixel(mixed_pixel)
    );
    wire [47:0] src_last_row = (cmd_height[15:0]-16'd1) * cmd_src_stride;
    wire [47:0] dst_last_row = (cmd_height[15:0]-16'd1) * cmd_dst_stride;
    assign m_axi_arid=0;
    assign m_axi_araddr=(state==DST_AR || state==DST_READ) ? dst_read_address[27:0] : read_start[27:0];
    assign m_axi_arlen=(state==DST_AR || state==DST_READ) ? 8'd0 : {4'b0,pixels}-8'd1;
    assign m_axi_arsize=1;
    assign m_axi_arburst=1;
    assign m_axi_arvalid=state==AR || state==DST_AR;
    assign m_axi_rready=state==READ || state==DST_READ;
    assign m_axi_awid=0;
    assign m_axi_awaddr={write_start[27:4],4'b0};
    assign m_axi_awlen=0;
    assign m_axi_awsize=4;
    assign m_axi_awburst=1;
    assign m_axi_awvalid=state==AW;
    assign m_axi_wdata=buffer_data;
    assign m_axi_wstrb=write_mask;
    assign m_axi_wvalid=state==WRITE;
    assign m_axi_wlast=1;
    assign m_axi_bready=state==RESPONSE;

    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            state<=IDLE; done<=0; result<=0; src_row<=0; dst_row<=0;
            src_stride<=0; dst_stride<=0; width<=0; rows_left<=0; pixels_left<=0;
            reverse<=0; read_start<=0; write_start<=0; pixels<=0; read_index<=0;
            buffer_data<=0; read_failed<=0;
            blend<=0; use_key<=0; alpha<=0; key<=0; write_mask<=0;
        end else begin
            done<=0;
            case (state)
                IDLE: if (cmd_valid) begin
                    src_row<=cmd_src + (cmd_reverse ? src_last_row[31:0] : 0);
                    dst_row<=cmd_dst + (cmd_reverse ? dst_last_row[31:0] : 0);
                    src_stride<=cmd_src_stride; dst_stride<=cmd_dst_stride;
                    width<=cmd_width; rows_left<=cmd_height; pixels_left<=cmd_width;
                    reverse<=cmd_reverse; state<=PLAN;
                    blend<=cmd_blend; use_key<=cmd_use_key; alpha<=cmd_alpha; key<=cmd_key;
                end
                PLAN: begin
                    pixels<=planned[3:0]; read_index<=0; buffer_data<=0; read_failed<=0;
                    write_mask<=0;
                    read_start<=reverse ? src_cursor-(planned<<1) : src_cursor;
                    write_start<=reverse ? dst_cursor-(planned<<1) : dst_cursor;
                    state<=AR;
                end
                AR: if (m_axi_arready) state<=READ;
                READ: if (m_axi_rvalid) begin
                    if (m_axi_rresp!=0 || m_axi_rid!=0 || m_axi_rlast!=(read_index==pixels-1)) read_failed<=1;
                    buffer_data[write_lane*8 +: 16]<=source_pixel;
                    if (!use_key || source_pixel!=key) write_mask[write_lane +: 2]<=2'b11;
                    // 错误拍之后仍排空已接收的突发；没有发出本块写请求。
                    if (m_axi_rlast) begin
                        if (read_failed || m_axi_rresp!=0 || m_axi_rid!=0 || read_index!=pixels-1) begin
                            result<=`ENGINE_RESULT_AXI_ERROR; done<=1; state<=IDLE;
                        end else state<=DECIDE;
                    end else if (read_index < pixels-1) read_index<=read_index+1'b1;
                end
                DECIDE: begin
                    read_index<=0;
                    if (write_mask==0) state<=ADVANCE;
                    else if (blend && alpha!=255) state<=DST_PLAN;
                    else state<=AW;
                end
                DST_PLAN: begin
                    if (read_index==pixels) state<=AW;
                    else if (write_mask[write_lane]) begin read_failed<=0; state<=DST_AR; end
                    else read_index<=read_index+1'b1;
                end
                DST_AR: if (m_axi_arready) state<=DST_READ;
                DST_READ: if (m_axi_rvalid) begin
                    if (m_axi_rresp!=0 || m_axi_rid!=0 || !m_axi_rlast) read_failed<=1;
                    if (m_axi_rlast) begin
                        if (read_failed || m_axi_rresp!=0 || m_axi_rid!=0) begin
                            result<=`ENGINE_RESULT_AXI_ERROR; done<=1; state<=IDLE;
                        end else begin
                            buffer_data[write_lane*8 +: 16]<=mixed_pixel;
                            read_index<=read_index+1'b1; state<=DST_PLAN;
                        end
                    end
                end
                AW: if (m_axi_awready) state<=WRITE;
                WRITE: if (m_axi_wready) state<=RESPONSE;
                RESPONSE: if (m_axi_bvalid) begin
                    if (m_axi_bid!=0 || m_axi_bresp!=0) begin
                        result<=`ENGINE_RESULT_AXI_ERROR; done<=1; state<=IDLE;
                    end else state<=ADVANCE;
                end
                ADVANCE: begin
                    if (pixels_left>pixels) begin
                        pixels_left<=pixels_left-pixels; state<=PLAN;
                    end else if (rows_left>1) begin
                        src_row<=reverse ? src_row-src_stride : src_row+src_stride;
                        dst_row<=reverse ? dst_row-dst_stride : dst_row+dst_stride;
                        rows_left<=rows_left-1; pixels_left<=width; state<=PLAN;
                    end else begin result<=0; done<=1; state<=IDLE; end
                end
                default: state<=IDLE;
            endcase
        end
    end
endmodule
`default_nettype wire
