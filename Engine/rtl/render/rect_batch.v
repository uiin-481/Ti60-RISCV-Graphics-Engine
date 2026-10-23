`default_nettype none
`include "engine_regs.vh"

// 整帧读取矩形列表；复用原矩形执行器，完成最后一个写响应后才交接。
module rect_batch (
    input wire clk, rst_n, cmd_valid, output wire cmd_ready,
    input wire [31:0] cmd_op, cmd_src, cmd_dst, cmd_width, cmd_height,
    input wire [31:0] cmd_src_stride, cmd_dst_stride,
    input wire [31:0] cmd_src_surface_width, cmd_src_surface_height, cmd_dst_surface_width, cmd_dst_surface_height,
    input wire [31:0] cmd_src_x, cmd_src_y, cmd_dst_x, cmd_dst_y,
    input wire [15:0] cmd_color, cmd_key,
    input wire [7:0] cmd_alpha, input wire cmd_use_key,
    input wire [31:0] window_base, window_limit, src_window_base, src_window_limit,
    output wire done, output wire [31:0] result,
    output wire pixel_read_enable, output wire [3:0] pixel_read_address,
    output wire [7:0] pixel_write_enable, output wire [31:0] pixel_write_address,
    output wire [127:0] pixel_write_data, input wire [127:0] pixel_read_data,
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
    localparam IDLE=0, CHECK_LIST=1, READ_ADDRESS=2, READ_DATA=3,
               CHECK_COMMAND=4, ISSUE=5, WAIT_RECT=6, FINISH=7;
    reg [2:0] state;
    reg [31:0] list_address, remaining, batch_result;
    reg [32:0] list_end;
    reg [1:0] beat;
    reg read_bad;
    reg [511:0] descriptor;
    reg [31:0] target, target_stride, target_width, target_height;
    reg [31:0] target_base, target_limit, source_base, source_limit;
    wire batch=state!=IDLE;
    wire fetching=state==READ_ADDRESS || state==READ_DATA;
    wire rect_done, rect_ready;
    wire [31:0] rect_result;
    wire [3:0] r_arid;
    wire [27:0] r_araddr;
    wire [7:0] r_arlen;
    wire [2:0] r_arsize;
    wire [1:0] r_arburst;
    wire r_arvalid, r_rready;
    assign cmd_ready=state==IDLE && rect_ready;
    assign done=state==FINISH || (state==IDLE && rect_done);
    assign result=batch ? batch_result : rect_result;
    assign m_axi_arid=fetching ? 4'd4 : r_arid;
    assign m_axi_araddr=fetching ? list_address[27:0] : r_araddr;
    assign m_axi_arlen=fetching ? 8'd3 : r_arlen;
    assign m_axi_arsize=fetching ? 3'd4 : r_arsize;
    assign m_axi_arburst=fetching ? 2'b01 : r_arburst;
    assign m_axi_arvalid=fetching ? state==READ_ADDRESS : r_arvalid;
    assign m_axi_rready=fetching ? state==READ_DATA : r_rready;

    // 四拍只覆盖一个64字节表项，不跨4KiB边界；错误响应也必须排空。
    always @(posedge clk or negedge rst_n) begin
        if(!rst_n) begin
            state<=IDLE;list_address<=0;remaining<=0;list_end<=0;batch_result<=0;
            beat<=0;read_bad<=0;descriptor<=0;
            target<=0;target_stride<=0;target_width<=0;target_height<=0;
            target_base<=0;target_limit<=0;source_base<=0;source_limit<=0;
        end else case(state)
            IDLE: if(cmd_valid && rect_ready && cmd_op==`ENGINE_OP_RECT_LIST) begin
                list_address<=cmd_src;remaining<=cmd_width;
                list_end<={1'b0,cmd_src}+({17'b0,cmd_width[15:0]}<<6);
                target<=cmd_dst;target_stride<=cmd_dst_stride;
                target_width<=cmd_dst_surface_width;target_height<=cmd_dst_surface_height;
                target_base<=window_base;target_limit<=window_limit;
                source_base<=src_window_base;source_limit<=src_window_limit;
                batch_result<=0;state<=CHECK_LIST;
            end
            CHECK_LIST: begin
                if(list_address[5:0]!=0 || remaining==0 || remaining>`ENGINE_LAYOUT_RECT_LIST_MAX ||
                   list_end>33'h010000000 ||
                   (list_address<target_limit && list_end>{1'b0,target_base})) begin
                    batch_result<=`ENGINE_RESULT_BAD_DESCRIPTOR;state<=FINISH;
                end else state<=READ_ADDRESS;
            end
            READ_ADDRESS: if(m_axi_arready) begin beat<=0;read_bad<=0;state<=READ_DATA;end
            READ_DATA: if(m_axi_rvalid) begin
                case(beat)
                    0:descriptor[0+:128]<=m_axi_rdata;
                    1:descriptor[128+:128]<=m_axi_rdata;
                    2:descriptor[256+:128]<=m_axi_rdata;
                    3:descriptor[384+:128]<=m_axi_rdata;
                endcase
                if(m_axi_rid!=4 || m_axi_rresp!=0 || m_axi_rlast!=(beat==3)) read_bad<=1;
                if(m_axi_rlast) state<=CHECK_COMMAND;
                else if(beat!=3) beat<=beat+1'b1;
            end
            CHECK_COMMAND: begin
                if(read_bad) begin batch_result<=`ENGINE_RESULT_AXI_ERROR;state<=FINISH;end
                else if(descriptor[0+:32]<1 || descriptor[0+:32]>4 ||
                        descriptor[33+:31]!=0 ||
                        (descriptor[32] && descriptor[0+:32]!=`ENGINE_OP_ALPHA) ||
                        descriptor[400+:16]!=0 || descriptor[432+:16]!=0 ||
                        descriptor[456+:24]!=0 || descriptor[480+:32]!=0) begin
                    batch_result<=`ENGINE_RESULT_BAD_DESCRIPTOR;state<=FINISH;
                end else state<=ISSUE;
            end
            ISSUE: if(rect_ready) state<=WAIT_RECT;
            WAIT_RECT: if(rect_done) begin
                if(rect_result!=0) begin batch_result<=rect_result;state<=FINISH;end
                else if(remaining==1) state<=FINISH;
                else begin remaining<=remaining-1'b1;list_address<=list_address+64;state<=READ_ADDRESS;end
            end
            FINISH: state<=IDLE;
            default:state<=IDLE;
        endcase
    end

    rect_engine rectangles (
        .clk(clk),
        .rst_n(rst_n),
        .cmd_valid((state==ISSUE) || (state==IDLE && cmd_valid && cmd_op!=`ENGINE_OP_RECT_LIST)),
        .cmd_ready(rect_ready),
        .cmd_op(batch ? descriptor[0+:32] : cmd_op),
        .cmd_src(batch ? descriptor[64+:32] : cmd_src),
        .cmd_dst(batch ? target : cmd_dst),
        .cmd_width(batch ? descriptor[320+:32] : cmd_width),
        .cmd_height(batch ? descriptor[352+:32] : cmd_height),
        .cmd_src_stride(batch ? descriptor[96+:32] : cmd_src_stride),
        .cmd_dst_stride(batch ? target_stride : cmd_dst_stride),
        .cmd_src_surface_width(batch ? descriptor[128+:32] : cmd_src_surface_width),
        .cmd_src_surface_height(batch ? descriptor[160+:32] : cmd_src_surface_height),
        .cmd_dst_surface_width(batch ? target_width : cmd_dst_surface_width),
        .cmd_dst_surface_height(batch ? target_height : cmd_dst_surface_height),
        .cmd_src_x(batch ? descriptor[192+:32] : cmd_src_x),
        .cmd_src_y(batch ? descriptor[224+:32] : cmd_src_y),
        .cmd_dst_x(batch ? descriptor[256+:32] : cmd_dst_x),
        .cmd_dst_y(batch ? descriptor[288+:32] : cmd_dst_y),
        .cmd_color(batch ? descriptor[384+:16] : cmd_color),
        .cmd_key(batch ? descriptor[416+:16] : cmd_key),
        .cmd_alpha(batch ? descriptor[448+:8] : cmd_alpha),
        .cmd_use_key(batch ? descriptor[32] : cmd_use_key),
        .window_base(batch ? target_base : window_base),
        .window_limit(batch ? target_limit : window_limit),
        .src_window_base(batch ? source_base : src_window_base),
        .src_window_limit(batch ? source_limit : src_window_limit),
        .done(rect_done),
        .result(rect_result),
        .pixel_read_enable(pixel_read_enable),
        .pixel_read_address(pixel_read_address),
        .pixel_write_enable(pixel_write_enable),
        .pixel_write_address(pixel_write_address),
        .pixel_write_data(pixel_write_data),
        .pixel_read_data(pixel_read_data),
        .m_axi_arid(r_arid),
        .m_axi_araddr(r_araddr),
        .m_axi_arlen(r_arlen),
        .m_axi_arsize(r_arsize),
        .m_axi_arburst(r_arburst),
        .m_axi_arvalid(r_arvalid),
        .m_axi_arready(m_axi_arready && !fetching),
        .m_axi_rdata(m_axi_rdata),
        .m_axi_rid(m_axi_rid),
        .m_axi_rresp(m_axi_rresp),
        .m_axi_rvalid(m_axi_rvalid && !fetching),
        .m_axi_rlast(m_axi_rlast),
        .m_axi_rready(r_rready),
        .m_axi_awid(m_axi_awid),
        .m_axi_awaddr(m_axi_awaddr),
        .m_axi_awlen(m_axi_awlen),
        .m_axi_awsize(m_axi_awsize),
        .m_axi_awburst(m_axi_awburst),
        .m_axi_awvalid(m_axi_awvalid),
        .m_axi_awready(m_axi_awready),
        .m_axi_wdata(m_axi_wdata),
        .m_axi_wstrb(m_axi_wstrb),
        .m_axi_wvalid(m_axi_wvalid),
        .m_axi_wlast(m_axi_wlast),
        .m_axi_wready(m_axi_wready),
        .m_axi_bid(m_axi_bid),
        .m_axi_bresp(m_axi_bresp),
        .m_axi_bvalid(m_axi_bvalid),
        .m_axi_bready(m_axi_bready)
    );
endmodule
`default_nettype wire
