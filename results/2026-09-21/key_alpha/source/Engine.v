`default_nettype none
`include "engine_regs.vh"

// 加速器模块顶层；APB3控制与AXI4读写主口，不是带管脚约束的整板顶层。
module Engine (
    input wire clk, input wire rst_n,
    input wire [15:0] paddr,
    input wire psel, penable, pwrite,
    input wire [31:0] pwdata,
    output wire pready, output reg [31:0] prdata, output wire pslverr,
    output wire [3:0] m_axi_arid, output wire [27:0] m_axi_araddr,
    output wire [7:0] m_axi_arlen, output wire [2:0] m_axi_arsize,
    output wire [1:0] m_axi_arburst, output wire m_axi_arvalid,
    input wire m_axi_arready, input wire [127:0] m_axi_rdata,
    input wire [3:0] m_axi_rid, input wire [1:0] m_axi_rresp,
    input wire m_axi_rvalid, m_axi_rlast, output wire m_axi_rready,
    output wire [3:0] m_axi_awid,
    output wire [27:0] m_axi_awaddr,
    output wire [7:0] m_axi_awlen,
    output wire [2:0] m_axi_awsize,
    output wire [1:0] m_axi_awburst,
    output wire m_axi_awvalid, input wire m_axi_awready,
    output wire [127:0] m_axi_wdata,
    output wire [15:0] m_axi_wstrb,
    output wire m_axi_wlast, m_axi_wvalid, input wire m_axi_wready,
    input wire [3:0] m_axi_bid, input wire [1:0] m_axi_bresp,
    input wire m_axi_bvalid, output wire m_axi_bready
);
    reg [31:0] op, src, dst, width, height, src_stride, dst_stride;
    reg [15:0] color, key;
    reg [7:0] alpha;
    reg use_key;
    reg [31:0] window_base, window_limit;
    reg [31:0] src_window_base, src_window_limit, dst_surface_width, dst_surface_height, src_surface_width, src_surface_height, dst_x, dst_y, src_x, src_y;
    reg [31:0] accepted, completed, last_result;
    wire worker_ready, worker_done;
    wire [31:0] worker_result;
    wire busy = !worker_ready || worker_done;
    wire transfer = psel && penable;
    reg access_error;
    wire submit = transfer && pwrite && paddr == `ENGINE_REG_SUBMIT && !access_error;
    assign pready = 1'b1;
    assign pslverr = transfer && access_error;

    always @* begin
        prdata = 0;
        access_error = 0;
        case (paddr)
            `ENGINE_REG_ID: prdata = `ENGINE_ID_VALUE;
            `ENGINE_REG_VERSION: prdata = `ENGINE_VERSION_VALUE;
            `ENGINE_REG_CAPS: prdata = 31; // bit0填充、bit1复制、bit2颜色键、bit3Alpha、bit4裁剪。
            `ENGINE_REG_STATUS: prdata = {31'b0, busy};
            `ENGINE_REG_OP: prdata = op;
            `ENGINE_REG_SRC: prdata = src;
            `ENGINE_REG_DST: prdata = dst;
            `ENGINE_REG_WIDTH: prdata = width;
            `ENGINE_REG_HEIGHT: prdata = height;
            `ENGINE_REG_SRC_STRIDE: prdata = src_stride;
            `ENGINE_REG_DST_STRIDE: prdata = dst_stride;
            `ENGINE_REG_COLOR: prdata = {16'b0, color};
            `ENGINE_REG_KEY: prdata = {16'b0,key};
            `ENGINE_REG_ALPHA: prdata = {24'b0,alpha};
            `ENGINE_REG_FLAGS: prdata = {31'b0,use_key};
            `ENGINE_REG_SUBMIT: prdata = 0;
            `ENGINE_REG_ACCEPTED: prdata = accepted;
            `ENGINE_REG_COMPLETED: prdata = completed;
            `ENGINE_REG_RESULT: prdata = last_result;
            `ENGINE_REG_WINDOW_BASE: prdata = window_base;
            `ENGINE_REG_WINDOW_LIMIT: prdata = window_limit;
            `ENGINE_REG_SRC_WINDOW_BASE: prdata = src_window_base;
            `ENGINE_REG_SRC_WINDOW_LIMIT: prdata = src_window_limit;
            `ENGINE_REG_DST_SURFACE_WIDTH: prdata = dst_surface_width;
            `ENGINE_REG_DST_SURFACE_HEIGHT: prdata = dst_surface_height;
            `ENGINE_REG_SRC_SURFACE_WIDTH: prdata = src_surface_width;
            `ENGINE_REG_SRC_SURFACE_HEIGHT: prdata = src_surface_height;
            `ENGINE_REG_DST_X: prdata = dst_x;
            `ENGINE_REG_DST_Y: prdata = dst_y;
            `ENGINE_REG_SRC_X: prdata = src_x;
            `ENGINE_REG_SRC_Y: prdata = src_y;
            default: access_error = 1;
        endcase
        if (pwrite) begin
            case (paddr)
                `ENGINE_REG_OP, `ENGINE_REG_SRC, `ENGINE_REG_DST,
                `ENGINE_REG_WIDTH, `ENGINE_REG_HEIGHT,
                `ENGINE_REG_SRC_STRIDE, `ENGINE_REG_DST_STRIDE: begin end
                `ENGINE_REG_DST_SURFACE_WIDTH, `ENGINE_REG_DST_SURFACE_HEIGHT, `ENGINE_REG_SRC_SURFACE_WIDTH, `ENGINE_REG_SRC_SURFACE_HEIGHT, `ENGINE_REG_DST_X, `ENGINE_REG_DST_Y, `ENGINE_REG_SRC_X, `ENGINE_REG_SRC_Y: begin end
                `ENGINE_REG_COLOR, `ENGINE_REG_KEY: access_error = |pwdata[31:16];
                `ENGINE_REG_ALPHA: access_error = |pwdata[31:8];
                `ENGINE_REG_FLAGS: access_error = |pwdata[31:1];
                `ENGINE_REG_SUBMIT: access_error = busy || pwdata != 1;
                `ENGINE_REG_WINDOW_BASE, `ENGINE_REG_WINDOW_LIMIT, `ENGINE_REG_SRC_WINDOW_BASE, `ENGINE_REG_SRC_WINDOW_LIMIT: access_error = busy;
                default: access_error = 1;
            endcase
        end
    end

    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            key<=0; alpha<=255; use_key<=0;
            op <= 0; src <= 0; dst <= 0; width <= 0; height <= 0;
            src_stride <= 0; dst_stride <= 0; color <= 0;
            window_base <= 0; window_limit <= 0;
            src_window_base <= 0;
            src_window_limit <= 0;
            dst_surface_width <= 0;
            dst_surface_height <= 0;
            src_surface_width <= 0;
            src_surface_height <= 0;
            dst_x <= 0;
            dst_y <= 0;
            src_x <= 0;
            src_y <= 0;
            accepted <= 0; completed <= 0; last_result <= 0;
        end else begin
            if (worker_done) begin
                completed <= accepted;
                last_result <= worker_result;
            end
            if (transfer && pwrite && !access_error) begin
                case (paddr)
                    `ENGINE_REG_OP: op <= pwdata;
                    `ENGINE_REG_SRC: src <= pwdata;
                    `ENGINE_REG_DST: dst <= pwdata;
                    `ENGINE_REG_WIDTH: width <= pwdata;
                    `ENGINE_REG_HEIGHT: height <= pwdata;
                    `ENGINE_REG_SRC_STRIDE: src_stride <= pwdata;
                    `ENGINE_REG_DST_STRIDE: dst_stride <= pwdata;
                    `ENGINE_REG_COLOR: color <= pwdata[15:0];
                    `ENGINE_REG_KEY: key<=pwdata[15:0];
                    `ENGINE_REG_ALPHA: alpha<=pwdata[7:0];
                    `ENGINE_REG_FLAGS: use_key<=pwdata[0];
                    `ENGINE_REG_WINDOW_BASE: window_base <= pwdata;
                    `ENGINE_REG_WINDOW_LIMIT: window_limit <= pwdata;
                    `ENGINE_REG_SRC_WINDOW_BASE: src_window_base <= pwdata;
                    `ENGINE_REG_SRC_WINDOW_LIMIT: src_window_limit <= pwdata;
                    `ENGINE_REG_DST_SURFACE_WIDTH: dst_surface_width <= pwdata;
                    `ENGINE_REG_DST_SURFACE_HEIGHT: dst_surface_height <= pwdata;
                    `ENGINE_REG_SRC_SURFACE_WIDTH: src_surface_width <= pwdata;
                    `ENGINE_REG_SRC_SURFACE_HEIGHT: src_surface_height <= pwdata;
                    `ENGINE_REG_DST_X: dst_x <= pwdata;
                    `ENGINE_REG_DST_Y: dst_y <= pwdata;
                    `ENGINE_REG_SRC_X: src_x <= pwdata;
                    `ENGINE_REG_SRC_Y: src_y <= pwdata;
                    `ENGINE_REG_SUBMIT: accepted <= accepted + 32'd1;
                endcase
            end
        end
    end

    rect_engine u_rect (
        .clk(clk), .rst_n(rst_n), .cmd_valid(submit), .cmd_ready(worker_ready),
        .cmd_op(op), .cmd_src(src), .cmd_dst(dst), .cmd_width(width), .cmd_height(height),
        .cmd_src_stride(src_stride), .cmd_dst_stride(dst_stride), .cmd_color(color), .cmd_key(key), .cmd_alpha(alpha), .cmd_use_key(use_key),
        .cmd_dst_surface_width(dst_surface_width),
        .cmd_dst_surface_height(dst_surface_height),
        .cmd_src_surface_width(src_surface_width),
        .cmd_src_surface_height(src_surface_height),
        .cmd_dst_x(dst_x),
        .cmd_dst_y(dst_y),
        .cmd_src_x(src_x),
        .cmd_src_y(src_y),
        .window_base(window_base), .window_limit(window_limit),
        .src_window_base(src_window_base), .src_window_limit(src_window_limit),
        .m_axi_arid(m_axi_arid),
        .m_axi_araddr(m_axi_araddr),
        .m_axi_arlen(m_axi_arlen),
        .m_axi_arsize(m_axi_arsize),
        .m_axi_arburst(m_axi_arburst),
        .m_axi_arvalid(m_axi_arvalid),
        .m_axi_arready(m_axi_arready),
        .m_axi_rdata(m_axi_rdata),
        .m_axi_rid(m_axi_rid),
        .m_axi_rresp(m_axi_rresp),
        .m_axi_rvalid(m_axi_rvalid),
        .m_axi_rlast(m_axi_rlast),
        .m_axi_rready(m_axi_rready),
        .done(worker_done), .result(worker_result),
        .m_axi_awid(m_axi_awid), .m_axi_awaddr(m_axi_awaddr),
        .m_axi_awlen(m_axi_awlen), .m_axi_awsize(m_axi_awsize),
        .m_axi_awburst(m_axi_awburst), .m_axi_awvalid(m_axi_awvalid),
        .m_axi_awready(m_axi_awready), .m_axi_wdata(m_axi_wdata),
        .m_axi_wstrb(m_axi_wstrb), .m_axi_wlast(m_axi_wlast),
        .m_axi_wvalid(m_axi_wvalid), .m_axi_wready(m_axi_wready),
        .m_axi_bid(m_axi_bid), .m_axi_bresp(m_axi_bresp),
        .m_axi_bvalid(m_axi_bvalid), .m_axi_bready(m_axi_bready)
    );
endmodule
`default_nettype wire
