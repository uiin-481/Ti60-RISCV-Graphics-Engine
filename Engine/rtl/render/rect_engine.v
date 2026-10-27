`default_nettype none
`include "engine_regs.vh"

// 锁存图面和有符号坐标，联合裁剪后派发填充或复制。
module rect_engine (
    input wire clk, rst_n, cmd_valid, output wire cmd_ready,
    input wire [31:0] cmd_op, cmd_src, cmd_dst, cmd_width, cmd_height,
    input wire [31:0] cmd_src_stride, cmd_dst_stride,
    input wire [31:0] cmd_src_surface_width, cmd_src_surface_height, cmd_dst_surface_width, cmd_dst_surface_height,
    input wire [31:0] cmd_src_x, cmd_src_y, cmd_dst_x, cmd_dst_y,
    input wire [15:0] cmd_color, cmd_key,
    input wire [7:0] cmd_alpha, input wire cmd_use_key,
    input wire [31:0] window_base, window_limit, src_window_base, src_window_limit,
    output reg done, output reg [31:0] result,
    output wire pixel_half,
    output wire pixel_read_enable, output wire [3:0] pixel_read_address,
    output wire pixel_read_enable_b, output wire [3:0] pixel_read_address_b,
    output wire [7:0] pixel_write_enable, output wire [31:0] pixel_write_address,
    output wire [127:0] pixel_write_data, input wire [127:0] pixel_read_data, pixel_read_data_b,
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
    localparam IDLE=0, CHECK=1, START=2, RUN=3, CLIP=4, GEOMETRY=5, ADDRESSES=6, ENDPOINTS=7, COORDINATES=8;
    reg [3:0] state;
    reg [31:0] op, src, dst, width, height, src_stride, dst_stride, sw, sh, dw, dh;
    reg signed [32:0] sx, sy, dx, dy;
    reg [31:0] base, limit, sbase, slimit;
    reg [15:0] color, key;
    reg [7:0] alpha;
    reg use_key;
    reg [31:0] clipped_src, clipped_dst;
    reg [15:0] clipped_width, clipped_height;
    reg src_range_bad, dst_range_bad;
    reg reverse;
    reg signed [32:0] left_edge, top_edge, right_edge, bottom_edge;
    reg signed [32:0] left_saved, top_saved, right_saved, bottom_saved;
    reg is_copy;
    wire empty = right_saved<=left_saved || bottom_saved<=top_saved;
    wire signed [32:0] src_column=sx+left_saved, src_line=sy+top_saved;
    wire signed [32:0] dst_column=dx+left_saved, dst_line=dy+top_saved;
    wire [32:0] cw=right_saved-left_saved, ch=bottom_saved-top_saved;
    // 裁剪后坐标及尺寸在CHECK保证不超过16位；地址运算保留完整扩展位。
    reg [47:0] src_offset, dst_offset;
    reg [15:0] sh_minus, dh_minus, ch_minus;
    reg [15:0] src_line_q, dst_line_q, src_column_q, dst_column_q;
    reg [47:0] src_surface_span, dst_surface_span, src_clip_span, dst_clip_span;
    reg [63:0] src_end, dst_end, src_first, dst_first, src_clip_end, dst_clip_end;
    wire overlap=src_first<dst_clip_end && dst_first<src_clip_end;
    wire fill_done, copy_done;
    wire [31:0] fill_result, copy_result;
    assign cmd_ready=state==IDLE;
    always @* begin
        left_edge=0; top_edge=0; right_edge=$signed({1'b0,width}); bottom_edge=$signed({1'b0,height});
        if (-dx>left_edge) left_edge=-dx;
        if (-dy>top_edge) top_edge=-dy;
        if ($signed({1'b0,dw})-dx<right_edge) right_edge=$signed({1'b0,dw})-dx;
        if ($signed({1'b0,dh})-dy<bottom_edge) bottom_edge=$signed({1'b0,dh})-dy;
        if (is_copy) begin
            if (-sx>left_edge) left_edge=-sx;
            if (-sy>top_edge) top_edge=-sy;
            if ($signed({1'b0,sw})-sx<right_edge) right_edge=$signed({1'b0,sw})-sx;
            if ($signed({1'b0,sh})-sy<bottom_edge) bottom_edge=$signed({1'b0,sh})-sy;
        end
    end
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            state<=IDLE; done<=0; result<=0;
            op<=0; is_copy<=0; src<=0; dst<=0; width<=0; height<=0; src_stride<=0; dst_stride<=0;
            sw<=0; sh<=0; dw<=0; dh<=0; sx<=0; sy<=0; dx<=0; dy<=0;
            base<=0; limit<=0; sbase<=0; slimit<=0; color<=0; key<=0; alpha<=255; use_key<=0;
            clipped_src<=0; clipped_dst<=0; clipped_width<=0; clipped_height<=0; reverse<=0;
            src_range_bad<=0; dst_range_bad<=0;
            left_saved<=0; top_saved<=0; right_saved<=0; bottom_saved<=0;
            src_offset<=0; dst_offset<=0; src_surface_span<=0; dst_surface_span<=0;
            sh_minus<=0; dh_minus<=0; ch_minus<=0;
            src_line_q<=0; dst_line_q<=0; src_column_q<=0; dst_column_q<=0;
            src_clip_span<=0; dst_clip_span<=0; src_end<=0; dst_end<=0;
            src_first<=0; dst_first<=0; src_clip_end<=0; dst_clip_end<=0;
        end else begin
            done<=0;
            case (state)
                IDLE: if (cmd_valid) begin
                    op<=cmd_op; src<=cmd_src; dst<=cmd_dst; width<=cmd_width; height<=cmd_height;
                    is_copy<=cmd_op==`ENGINE_OP_COPY || cmd_op==`ENGINE_OP_KEY || cmd_op==`ENGINE_OP_ALPHA;
                    src_stride<=cmd_src_stride; dst_stride<=cmd_dst_stride;
                    sw<=cmd_src_surface_width; sh<=cmd_src_surface_height;
                    dw<=cmd_dst_surface_width; dh<=cmd_dst_surface_height;
                    sh_minus<=cmd_src_surface_height[15:0]-16'd1;
                    dh_minus<=cmd_dst_surface_height[15:0]-16'd1;
                    sx<={cmd_src_x[31],cmd_src_x}; sy<={cmd_src_y[31],cmd_src_y};
                    dx<={cmd_dst_x[31],cmd_dst_x}; dy<={cmd_dst_y[31],cmd_dst_y};
                    base<=window_base; limit<=window_limit; sbase<=src_window_base; slimit<=src_window_limit;
                    key<=cmd_key; alpha<=cmd_alpha; use_key<=cmd_use_key;
                    color<=cmd_color; state<=CLIP;
                end
                CLIP: begin
                    left_saved<=left_edge; top_saved<=top_edge;
                    right_saved<=right_edge; bottom_saved<=bottom_edge;
                    src_surface_span<=sh_minus*src_stride; dst_surface_span<=dh_minus*dst_stride;
                    state<=COORDINATES;
                end
                COORDINATES: begin
                    src_line_q<=src_line[15:0]; dst_line_q<=dst_line[15:0];
                    src_column_q<=src_column[15:0]; dst_column_q<=dst_column[15:0];
                    ch_minus<=ch[15:0]-16'd1;
                    state<=GEOMETRY;
                end
                GEOMETRY: begin
                    if ((op!=`ENGINE_OP_FILL && !is_copy) || (use_key && op!=`ENGINE_OP_ALPHA)) begin
                        result<=`ENGINE_RESULT_BAD_OP; done<=1; state<=IDLE;
                    end else if (width>65535 || height>65535 || dw>65535 || dh>65535 ||
                                 (is_copy && (sw>65535 || sh>65535))) begin
                        result<=`ENGINE_RESULT_BAD_RANGE; done<=1; state<=IDLE;
                    end else if (width==0 || height==0 || empty || (op==`ENGINE_OP_ALPHA && alpha==0)) begin
                        result<=0; done<=1; state<=IDLE;
                    end else begin
                        src_offset<=src_line_q*src_stride; dst_offset<=dst_line_q*dst_stride;
                        src_clip_span<=ch_minus*src_stride; dst_clip_span<=ch_minus*dst_stride;
                        src_end<={32'b0,src}+{16'b0,src_surface_span}+({32'b0,sw}<<1);
                        dst_end<={32'b0,dst}+{16'b0,dst_surface_span}+({32'b0,dw}<<1);
                        state<=ADDRESSES;
                    end
                end
                ADDRESSES: begin
                    src_first<={32'b0,src}+{16'b0,src_offset}+{47'b0,src_column_q,1'b0};
                    dst_first<={32'b0,dst}+{16'b0,dst_offset}+{47'b0,dst_column_q,1'b0};
                    state<=ENDPOINTS;
                end
                ENDPOINTS: begin
                    src_clip_end<=src_first+{16'b0,src_clip_span}+{30'b0,cw,1'b0};
                    dst_clip_end<=dst_first+{16'b0,dst_clip_span}+{30'b0,cw,1'b0};
                    // Geometry is already valid. Capture addresses and dimensions
                    // here; range checks decide dispatch, not wide register enables.
                    clipped_src<=src_first[31:0]; clipped_dst<=dst_first[31:0];
                    clipped_width<=cw[15:0]; clipped_height<=ch[15:0];
                    dst_range_bad<=dst[0] || dst_stride[0] || base>=limit || limit>32'h10000000 || dst<base ||
                        {32'b0,dst_stride}<({32'b0,dw}<<1) || dst_end>{32'b0,limit};
                    src_range_bad<=src[0] || src_stride[0] || sbase>=slimit || slimit>32'h10000000 || src<sbase ||
                        {32'b0,src_stride}<({32'b0,sw}<<1) || src_end>{32'b0,slimit};
                    state<=CHECK;
                end
                CHECK: begin
                    reverse<=overlap && dst_first>src_first;
                    if (dst_range_bad || (is_copy && src_range_bad)) begin
                        result<=`ENGINE_RESULT_BAD_RANGE; done<=1; state<=IDLE;
                    end else if (is_copy && overlap && src_stride!=dst_stride) begin
                        result<=`ENGINE_RESULT_BAD_OVERLAP; done<=1; state<=IDLE;
                    end else begin
                        state<=START;
                    end
                end
                START: state<=RUN;
                RUN: if (is_copy ? copy_done : fill_done) begin
                    result<=is_copy ? copy_result : fill_result; done<=1; state<=IDLE;
                end
            endcase
        end
    end
    wire [3:0] f_awid;
    wire [3:0] c_awid;
    assign m_axi_awid=is_copy ? c_awid : f_awid;
    wire [27:0] f_awaddr;
    wire [27:0] c_awaddr;
    assign m_axi_awaddr=is_copy ? c_awaddr : f_awaddr;
    wire [7:0] f_awlen;
    wire [7:0] c_awlen;
    assign m_axi_awlen=is_copy ? c_awlen : f_awlen;
    wire [2:0] f_awsize;
    wire [2:0] c_awsize;
    assign m_axi_awsize=is_copy ? c_awsize : f_awsize;
    wire [1:0] f_awburst;
    wire [1:0] c_awburst;
    assign m_axi_awburst=is_copy ? c_awburst : f_awburst;
    wire f_awvalid;
    wire c_awvalid;
    assign m_axi_awvalid=is_copy ? c_awvalid : f_awvalid;
    wire [127:0] f_wdata;
    wire [127:0] c_wdata;
    assign m_axi_wdata=is_copy ? c_wdata : f_wdata;
    wire [15:0] f_wstrb;
    wire [15:0] c_wstrb;
    assign m_axi_wstrb=is_copy ? c_wstrb : f_wstrb;
    wire f_wlast;
    wire c_wlast;
    assign m_axi_wlast=is_copy ? c_wlast : f_wlast;
    wire f_wvalid;
    wire c_wvalid;
    assign m_axi_wvalid=is_copy ? c_wvalid : f_wvalid;
    wire f_bready;
    wire c_bready;
    assign m_axi_bready=is_copy ? c_bready : f_bready;
    fill_axi128 u_f (
        .clk(clk),
        .rst_n(rst_n),
        .cmd_valid(state==START && !is_copy),
        .cmd_ready(),
        .cmd_op(`ENGINE_OP_FILL),
        .cmd_dst(clipped_dst),
        .cmd_width({16'b0,clipped_width}),
        .cmd_height({16'b0,clipped_height}),
        .cmd_stride(dst_stride),
        .cmd_color(color),
        .window_base(base),
        .window_limit(limit),
        .done(fill_done),
        .result(fill_result),
        .m_axi_awid(f_awid),
        .m_axi_awaddr(f_awaddr),
        .m_axi_awlen(f_awlen),
        .m_axi_awsize(f_awsize),
        .m_axi_awburst(f_awburst),
        .m_axi_awvalid(f_awvalid),
        .m_axi_wdata(f_wdata),
        .m_axi_wstrb(f_wstrb),
        .m_axi_wlast(f_wlast),
        .m_axi_wvalid(f_wvalid),
        .m_axi_bready(f_bready),
        .m_axi_awready(m_axi_awready),
        .m_axi_wready(m_axi_wready),
        .m_axi_bid(m_axi_bid),
        .m_axi_bresp(m_axi_bresp),
        .m_axi_bvalid(m_axi_bvalid)
    );
    copy_axi128 u_c (
        .clk(clk),
        .rst_n(rst_n),
        .pixel_half(pixel_half),
        .pixel_read_enable(pixel_read_enable), .pixel_read_address(pixel_read_address),
        .pixel_read_enable_b(pixel_read_enable_b), .pixel_read_address_b(pixel_read_address_b),
        .pixel_write_enable(pixel_write_enable), .pixel_write_address(pixel_write_address),
        .pixel_write_data(pixel_write_data), .pixel_read_data(pixel_read_data), .pixel_read_data_b(pixel_read_data_b),
        .cmd_valid(state==START && is_copy),
        .cmd_src(clipped_src),
        .cmd_dst(clipped_dst),
        .src_window_base(sbase), .src_window_limit(slimit),
        .dst_window_base(base), .dst_window_limit(limit),
        .cmd_width({16'b0,clipped_width}),
        .cmd_height({16'b0,clipped_height}),
        .cmd_src_stride(src_stride),
        .cmd_dst_stride(dst_stride),
        .cmd_reverse(reverse),
        .cmd_blend(op==`ENGINE_OP_ALPHA), .cmd_alpha(alpha), .cmd_key(key),
        .cmd_use_key(op==`ENGINE_OP_KEY || (op==`ENGINE_OP_ALPHA && use_key)),
        .done(copy_done),
        .result(copy_result),
        .m_axi_awid(c_awid),
        .m_axi_awaddr(c_awaddr),
        .m_axi_awlen(c_awlen),
        .m_axi_awsize(c_awsize),
        .m_axi_awburst(c_awburst),
        .m_axi_awvalid(c_awvalid),
        .m_axi_wdata(c_wdata),
        .m_axi_wstrb(c_wstrb),
        .m_axi_wlast(c_wlast),
        .m_axi_wvalid(c_wvalid),
        .m_axi_bready(c_bready),
        .m_axi_awready(m_axi_awready),
        .m_axi_wready(m_axi_wready),
        .m_axi_bid(m_axi_bid),
        .m_axi_bresp(m_axi_bresp),
        .m_axi_bvalid(m_axi_bvalid),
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
        .m_axi_rready(m_axi_rready)
    );
endmodule
`default_nettype wire
