`default_nettype none
`include "engine_regs.vh"

// 复制、颜色键和全局Alpha共用256字节缓冲；有效连续目标拍合并为最多16拍突发。
// 对齐中段使用128位突发读，首尾按内存字读取并提取有效像素。
// 读取不能越过授权窗口；不足一整字的窗口边界使用单像素单拍。
// 背景读按连续非空目标拍合并；128位写拍通过WSTRB保护邻接字节。
// 工作区分两半：装载状态机在pixel_half一半读源、背景并混合，写出状态机从另一半写DDR，
// 两者并行。写响应只计数，命令结束前收齐；组间不等B。
// 同一命令内，按正/反向遍历保证后组读取的源与背景不落在先组写出的目标字节上，
// 因此后组读取可越过先组未完成的写；跨命令的先写后读由命令末尾收齐B保证。
// 源读由预读器发出：它按与装载器相同的规划顺序逐块发读请求，读数据先进入
// 128拍FIFO，装载器从FIFO取数。无背景读的命令按FIFO额度连续预读，多组读同时在途；
// 需要背景读的命令改为锁步，装载器进入READ后才发出当前块，源读与背景读不重叠。
module copy_axi128 (
    input wire clk, rst_n, cmd_valid,
    input wire [31:0] cmd_src, cmd_dst, cmd_width, cmd_height, cmd_src_stride, cmd_dst_stride,
    input wire [31:0] src_window_base, src_window_limit, dst_window_base, dst_window_limit,
    input wire cmd_reverse,
    input wire cmd_blend, cmd_use_key,
    input wire [7:0] cmd_alpha,
    input wire [15:0] cmd_key,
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
    // A group owns at most 16 destination beats (256 bytes). All source pixels
    // and required background pixels are captured before any group write.
    // Reverse memmove traverses groups/rows backwards, AXI bursts remain INCR.
    // 装载状态机：规划、读源、读背景、混合，完成后在HANDOFF交给写出状态机。
    localparam IDLE=0, PLAN=1, SOURCE_PLAN=2, AR=3, READ=4,
               MIX_PLAN=5, SEGMENT_START=6, DST_AR=7, DST_READ=8,
               BG_DRAIN=10, HANDOFF=11, SEGMENT_END=12, FINISH=13,
               ADVANCE=16, MIX_DRAIN=17, SOURCE_DRAIN=18,
               REVERSE_OFFSET=19,REVERSE_BASE=20,PLAN_LIMIT=21,PLAN_GROUP=22,SOURCE_BOUND=23;
    // 写出状态机：按掩码切分连续拍并发出写突发。
    localparam W_IDLE=0, W_SCAN=1, W_SEGMENT_START=2, W_SEGMENT_END=3, W_AW=4, W_WRITE=5;
    reg [4:0] state;
    reg [2:0] wstate;
    // half：装载所在一半；err：本命令已出现读或写响应错误。
    reg half, err;
    reg [3:0] outstanding;
    reg w_half;
    reg [31:0] w_start;
    reg [4:0] w_beats, w_scan, w_run_start, w_run_end, w_segment_start;
    reg [15:0] w_segment_mask;
    reg [3:0] w_index;
    reg [31:0] src_row, dst_row, src_stride, dst_stride, width, rows_left, pixels_left;
    reg [15:0] last_row;
    reg [31:0] src_last_offset, dst_last_offset;
    reg reverse, blend, use_key, read_failed;
    reg [7:0] alpha;
    reg [15:0] key;
    reg [31:0] read_start, write_start, source_address;
    reg [7:0] pixels, load_index, mix_index, chunk_pixels;
    reg [4:0] chunk_beats, read_index;
    reg read_wide;
    wire [127:0] buffer_q=pixel_read_data;
    // 两半各16字的字节有效位，下标为{半区,字}。
    reg [15:0] masks [0:31];
    // Reduce each word before selecting it. Selecting a whole word and then
    // reducing it creates a long feedback path into the mix counter enable.
    (* keep, syn_keep *) wire [31:0] mask_present;
    generate for(genvar mask_word=0;mask_word<32;mask_word=mask_word+1) begin: mask_summary
        assign mask_present[mask_word]=|masks[mask_word];
    end endgenerate
    reg [4:0] beats;
    reg [4:0] full_beats, segment_start, segment_limit;
    reg [15:0] segment_mask;
    reg [31:0] src_cursor, dst_cursor;
    reg [7:0] planned_q;
    wire [31:0] dst_room=reverse ?
        (dst_cursor[3:0]==0 ? 128 : (240+{28'b0,dst_cursor[3:0]})>>1) :
        (256-{28'b0,dst_cursor[3:0]})>>1;
    wire [31:0] dst_page=reverse ? (dst_cursor[11:0]==0 ? 2048 : {20'b0,dst_cursor[11:0]}>>1) :
        (4096-{20'b0,dst_cursor[11:0]})>>1;
    wire [31:0] src_page=reverse ? (src_cursor[11:0]==0 ? 2048 : {20'b0,src_cursor[11:0]}>>1) :
        (4096-{20'b0,src_cursor[11:0]})>>1;
    wire [31:0] part0=pixels_left<dst_room ? pixels_left : dst_room;
    wire [31:0] part1=part0<dst_page ? part0 : dst_page;
    wire [31:0] planned=part1<src_page ? part1 : src_page;
    wire [31:0] planned_dst=reverse ? dst_cursor-({24'b0,planned_q}<<1) : dst_cursor;
    wire [31:0] planned_beats=({28'b0,planned_dst[3:0]}+({24'b0,planned_q}<<1)+15)>>4;
    wire [31:0] source_next=read_start+{23'b0,load_index,1'b0};
    wire [7:0] source_left=pixels-load_index;
    wire [3:0] source_head=4'd8-{1'b0,source_next[3:1]};
    wire [31:0] source_word={source_next[31:4],4'b0};
    wire source_word_allowed=source_word>=src_window_base && source_word+32'd16<=src_window_limit;
    reg [31:0] source_words_available;
    reg [4:0] source_words_needed;
    wire [8:0] source_span={1'b0,source_left}+{6'b0,source_next[3:1]};
    wire [4:0] source_burst_words=source_words_available<{27'b0,source_words_needed} ?
        source_words_available[4:0] : source_words_needed;
    wire [8:0] source_burst_capacity={1'b0,source_burst_words,3'b0}-{6'b0,source_next[3:1]};
    // A partial first word and a partial last word belong to the same burst.
    // Discard only their unused lanes; do not issue separate DDR requests.
    wire [7:0] source_consumed=read_wide && read_index!=0 ?
        {read_index,3'b0}-{5'b0,source_next[3:1]} : 8'b0;
    wire [7:0] source_remaining=chunk_pixels-source_consumed;
    wire [3:0] source_lanes=read_index==0 ? source_head : 4'd8;
    wire [3:0] source_pixels=read_wide ?
        (source_remaining<{4'b0,source_lanes} ? source_remaining[3:0] : source_lanes) : 4'd1;
    wire [31:0] read_address=source_address+(read_wide ? {23'b0,read_index,4'b0} : {26'b0,read_index,1'b0});
    wire [7:0] store_pixel={5'b0,write_start[3:1]}+load_index+source_consumed;
    // Track the workspace position alongside the logical pixel index. It
    // feeds mask selection directly, without an address-offset adder first.
    reg [7:0] mix_pixel;
    wire [31:0] dst_read_address=write_start+{23'b0,mix_index,1'b0};
    wire [7:0] background_remaining=pixels-mix_index;
    wire [3:0] background_head=4'd8-{1'b0,dst_read_address[3:1]};
    wire [3:0] background_partial=background_remaining<{4'b0,background_head} ? background_remaining[3:0] : background_head;
    wire [31:0] background_word_address={dst_read_address[31:4],4'b0};
    wire background_word_allowed=background_word_address>=dst_window_base && background_word_address+32'd16<=dst_window_limit;
    // 平衡优先编码寻找下一有效拍，空掩码返回区间末端16。
    function [4:0] first_present;
        input [15:0] value;
        reg [7:0] half;
        reg [3:0] quarter;
        reg [1:0] pair;
        reg [3:0] index;
        begin
            index[3]=!(|value[7:0]);
            half=index[3] ? value[15:8] : value[7:0];
            index[2]=!(|half[3:0]);
            quarter=index[2] ? half[7:4] : half[3:0];
            index[1]=!(|quarter[1:0]);
            pair=index[1] ? quarter[3:2] : quarter[1:0];
            index[0]=!pair[0];
            first_present=(|value) ? {1'b0,index} : 5'd16;
        end
    endfunction
    // 背景读与写出各用一个分段器，分别查看装载半区与写出半区的有效位。
    wire [4:0] segment_first=first_present(segment_mask);
    wire [4:0] w_segment_first=first_present(w_segment_mask);
    wire [15:0] load_present=half ? mask_present[31:16] : mask_present[15:0];
    wire [15:0] write_present=w_half ? mask_present[31:16] : mask_present[15:0];
    wire [15:0] background_candidates, write_candidates, segment_stops, w_segment_stops;
    generate for(genvar segment_word=0;segment_word<16;segment_word=segment_word+1) begin: segment_words
        assign background_candidates[segment_word]=load_present[segment_word] &&
            segment_word>={1'b0,mix_pixel[6:3]} && segment_word<full_beats;
        assign segment_stops[segment_word]=segment_word>=segment_first &&
            (segment_word>=segment_limit || !load_present[segment_word]);
        assign write_candidates[segment_word]=write_present[segment_word] &&
            segment_word>=w_scan && segment_word<w_beats;
        assign w_segment_stops[segment_word]=segment_word>=w_segment_first &&
            (segment_word>=w_beats || !write_present[segment_word]);
    end endgenerate
    // ---------------- 源读预读器与读数据FIFO ----------------
    localparam P_IDLE=0, P_PLAN=1, P_PLAN_LIMIT=2, P_PLAN_GROUP=3, P_SOURCE_PLAN=4,
               P_SOURCE_BOUND=5, P_AR=6, P_NEXT=7;
    localparam [8:0] FIFO_DEPTH=9'd128;
    reg [2:0] p_state;
    reg source_valid, bank_write_valid;
    reg [7:0] mix_read_valid, mix_valid0, mix_valid1;
    // p_free：本命令无背景读，可按额度连续预读；p_armed：命令已接收、等待装载器首次规划。
    reg p_free, p_armed, p_arvalid;
    reg [31:0] p_src_row, p_dst_row, p_rows_left, p_pixels_left, p_src_cursor, p_dst_cursor;
    reg [31:0] p_read_start, p_address, p_words_available;
    reg [7:0] p_planned_q, p_pixels, p_load_index, p_chunk_pixels;
    reg [4:0] p_beats, p_words_needed;
    reg p_wide;
    // p_reserved：已发请求但装载器尚未取走的拍数（FIFO额度）；p_inflight：已发请求但尚未收到的拍数。
    reg [8:0] p_reserved, p_inflight;
    // 以下组合逻辑与装载器的PLAN/SOURCE_PLAN/SOURCE_BOUND逐项对应，保证两侧分块完全一致。
    wire [31:0] p_dst_room=reverse ?
        (p_dst_cursor[3:0]==0 ? 128 : (240+{28'b0,p_dst_cursor[3:0]})>>1) :
        (256-{28'b0,p_dst_cursor[3:0]})>>1;
    wire [31:0] p_dst_page=reverse ? (p_dst_cursor[11:0]==0 ? 2048 : {20'b0,p_dst_cursor[11:0]}>>1) :
        (4096-{20'b0,p_dst_cursor[11:0]})>>1;
    wire [31:0] p_src_page=reverse ? (p_src_cursor[11:0]==0 ? 2048 : {20'b0,p_src_cursor[11:0]}>>1) :
        (4096-{20'b0,p_src_cursor[11:0]})>>1;
    wire [31:0] p_part0=p_pixels_left<p_dst_room ? p_pixels_left : p_dst_room;
    wire [31:0] p_part1=p_part0<p_dst_page ? p_part0 : p_dst_page;
    wire [31:0] p_planned=p_part1<p_src_page ? p_part1 : p_src_page;
    wire [31:0] p_source_next=p_read_start+{23'b0,p_load_index,1'b0};
    wire [7:0] p_source_left=p_pixels-p_load_index;
    wire [31:0] p_source_word={p_source_next[31:4],4'b0};
    wire p_source_word_allowed=p_source_word>=src_window_base && p_source_word+32'd16<=src_window_limit;
    wire [8:0] p_source_span={1'b0,p_source_left}+{6'b0,p_source_next[3:1]};
    wire [4:0] p_source_burst_words=p_words_available<{27'b0,p_words_needed} ?
        p_words_available[4:0] : p_words_needed;
    wire [8:0] p_source_burst_capacity={1'b0,p_source_burst_words,3'b0}-{6'b0,p_source_next[3:1]};
    wire p_ar_done=p_arvalid && m_axi_arready;
    // 锁步：装载器已进入READ、本块尚未取数且无任何预读在途时才发当前块。
    reg [4:0] f_issue_index;
    wire p_credit=p_free ? p_reserved+{4'b0,p_beats}<=FIFO_DEPTH :
        state==READ && f_issue_index==0 && p_reserved==0;
    // 读数据FIFO：{错误, 末拍, 数据}。背景读阶段的读数据直接交给混合流水，其余全部入FIFO。
    reg [129:0] f_mem [0:127];
    reg [7:0] f_wr_ptr, f_rd_ptr;
    reg [129:0] f_q;
    reg f_valid_q;
    wire background_phase=state==DST_READ || state==BG_DRAIN;
    wire f_push=m_axi_rvalid && !background_phase && p_inflight!=0;
    wire [7:0] f_count=f_wr_ptr-f_rd_ptr;
    wire f_pop=state==READ && f_issue_index<chunk_beats && f_count!=0;
    wire [127:0] f_data=f_q[127:0];
    wire f_last=f_q[128];
    wire f_bad=f_q[129];
    // 结束条件：写出空闲、写响应收齐、装载流水排空，且预读器停止、在途读全部收回。
    wire finish_ready=state==FINISH && wstate==W_IDLE && outstanding==0 && !source_valid && !bank_write_valid &&
        !mix_read_valid && !mix_valid0 && !mix_valid1 && p_state==P_IDLE && !p_arvalid && p_inflight==0 && !f_valid_q;
    always @(posedge clk) begin
        if(f_push) f_mem[f_wr_ptr[6:0]]<={m_axi_rresp!=0 || m_axi_rid!=0, m_axi_rlast, m_axi_rdata};
        if(f_pop) f_q<=f_mem[f_rd_ptr[6:0]];
    end
    always @(posedge clk or negedge rst_n) begin
        if(!rst_n) begin
            f_wr_ptr<=0; f_rd_ptr<=0; f_valid_q<=0; f_issue_index<=0;
            p_reserved<=0; p_inflight<=0;
        end else begin
            f_valid_q<=f_pop;
            if(f_push) f_wr_ptr<=f_wr_ptr+1'b1;
            // 命令结束时丢弃出错后残留的读数据，下一条命令从空FIFO开始。
            if(finish_ready) begin f_rd_ptr<=f_wr_ptr; p_reserved<=0; end
            else begin
                if(f_pop) f_rd_ptr<=f_rd_ptr+1'b1;
                p_reserved<=p_reserved+(p_ar_done ? {4'b0,p_beats} : 9'd0)-(f_pop ? 9'd1 : 9'd0);
            end
            if(state==SOURCE_PLAN || state==IDLE) f_issue_index<=0;
            else if(f_pop) f_issue_index<=f_issue_index+1'b1;
            p_inflight<=p_inflight+(p_ar_done ? {4'b0,p_beats} : 9'd0)-(f_push ? 9'd1 : 9'd0);
        end
    end
    // 预读规划：起点取自装载器首次进入PLAN时的行地址（反向命令已完成末行换算）。
    // 装载器出错进入FINISH后停止规划；已拉高的ARVALID保持到握手完成。
    wire p_abort=state==FINISH;
    always @(posedge clk or negedge rst_n) begin
        if(!rst_n) begin
            p_state<=P_IDLE; p_free<=0; p_armed<=0; p_arvalid<=0;
            p_src_row<=0; p_dst_row<=0; p_rows_left<=0; p_pixels_left<=0; p_src_cursor<=0; p_dst_cursor<=0;
            p_read_start<=0; p_address<=0; p_words_available<=0;
            p_planned_q<=0; p_pixels<=0; p_load_index<=0; p_chunk_pixels<=0;
            p_beats<=0; p_words_needed<=0; p_wide<=0;
        end else begin
            if(state==IDLE && cmd_valid) begin p_armed<=1; p_free<=!(cmd_blend && cmd_alpha!=255); end
            case(p_state)
                P_IDLE: if(p_armed && state==PLAN) begin
                    p_armed<=0;
                    p_src_row<=src_row; p_dst_row<=dst_row; p_rows_left<=rows_left; p_pixels_left<=pixels_left;
                    p_state<=P_PLAN;
                end
                P_PLAN: begin
                    p_src_cursor<=reverse ? p_src_row+(p_pixels_left<<1) : p_src_row+((width-p_pixels_left)<<1);
                    p_dst_cursor<=reverse ? p_dst_row+(p_pixels_left<<1) : p_dst_row+((width-p_pixels_left)<<1);
                    p_state<=p_abort ? P_IDLE : P_PLAN_LIMIT;
                end
                P_PLAN_LIMIT: begin p_planned_q<=p_planned[7:0]; p_state<=p_abort ? P_IDLE : P_PLAN_GROUP; end
                P_PLAN_GROUP: begin
                    p_pixels<=p_planned_q;
                    p_read_start<=reverse ? p_src_cursor-({24'b0,p_planned_q}<<1) : p_src_cursor;
                    p_load_index<=0;
                    p_state<=p_abort ? P_IDLE : P_SOURCE_PLAN;
                end
                P_SOURCE_PLAN: begin
                    if(p_source_word_allowed) begin
                        p_wide<=1; p_address<=p_source_word;
                        p_words_available<=(src_window_limit-p_source_word)>>4;
                        p_words_needed<=p_source_span>9'd128 ? 5'd16 : (p_source_span+9'd7)>>3;
                        p_state<=p_abort ? P_IDLE : P_SOURCE_BOUND;
                    end else begin
                        p_wide<=0; p_address<=p_source_next; p_beats<=1; p_chunk_pixels<=1;
                        p_state<=p_abort ? P_IDLE : P_AR;
                    end
                end
                P_SOURCE_BOUND: begin
                    p_beats<=p_source_burst_words;
                    p_chunk_pixels<={1'b0,p_source_left}<p_source_burst_capacity ?
                        p_source_left : p_source_burst_capacity[7:0];
                    p_state<=p_abort ? P_IDLE : P_AR;
                end
                P_AR: begin
                    if(p_ar_done) begin p_arvalid<=0; p_state<=P_NEXT; end
                    else if(!p_arvalid && p_abort) p_state<=P_IDLE;
                    else if(!p_arvalid && p_credit) p_arvalid<=1;
                end
                P_NEXT: begin
                    if(p_abort) p_state<=P_IDLE;
                    else if(p_load_index+p_chunk_pixels<p_pixels) begin
                        p_load_index<=p_load_index+p_chunk_pixels; p_state<=P_SOURCE_PLAN;
                    end else if(p_pixels_left>{24'b0,p_pixels}) begin
                        p_pixels_left<=p_pixels_left-{24'b0,p_pixels}; p_state<=P_PLAN;
                    end else if(p_rows_left>1) begin
                        p_src_row<=reverse ? p_src_row-src_stride : p_src_row+src_stride;
                        p_dst_row<=reverse ? p_dst_row-dst_stride : p_dst_row+dst_stride;
                        p_rows_left<=p_rows_left-1; p_pixels_left<=width; p_state<=P_PLAN;
                    end else p_state<=P_IDLE;
                end
                default: p_state<=P_IDLE;
            endcase
        end
    end
`ifdef COPY_PREFETCH_CHECK
    // 仿真核对：预读器发出的每块与装载器随后规划的块必须逐一相同。
    reg [33:0] p_check_queue [$];
    always @(posedge clk) if(rst_n) begin
        if(p_ar_done) p_check_queue.push_back({p_address[27:0],p_beats,p_wide});
        if(state==READ && f_pop && f_issue_index==0) begin
            if(p_check_queue.size()==0) $fatal(1,"预读块缺失");
            else if(p_check_queue.pop_front()!=={source_address[27:0],chunk_beats,read_wide})
                $fatal(1,"预读块与装载块不一致");
        end
        if(finish_ready) p_check_queue.delete();
    end
`endif

    // Capture the bus beat before rotating lanes and distributing writes.
    // Every source beat still enters on consecutive cycles without backpressure.
    reg [127:0] source_data_q;
    reg [7:0] store_pixel_q, source_key_q;
    reg [2:0] source_lane_q;
    reg [3:0] source_pixels_q;
    wire [7:0] source_key_match;
    generate for(genvar key_lane=0;key_lane<8;key_lane=key_lane+1) begin: key_lanes
        assign source_key_match[key_lane]=f_data[key_lane*16 +: 16]==key;
    end endgenerate
    always @(posedge clk or negedge rst_n) begin
        if(!rst_n) begin
            source_valid<=0; bank_write_valid<=0;
            source_data_q<=0; store_pixel_q<=0; source_key_q<=0;
            source_lane_q<=0; source_pixels_q<=0;
        end else begin
            source_valid<=state==READ && f_valid_q;
            bank_write_valid<=source_valid && state!=IDLE;
            if(state==READ && f_valid_q) begin
                source_data_q<=f_data; store_pixel_q<=store_pixel;
                source_key_q<=source_key_match;
                source_lane_q<=read_index==0 ? source_next[3:1] : 3'b0;
                source_pixels_q<=source_pixels;
            end
        end
    end
    reg [127:0] mix_source, mix_background;
    reg [3:0] mix_tag0, mix_tag1, mix_read_tag;
    reg [127:0] mix_read_background;
    wire [7:0] mix_issue;
    wire [127:0] mixed_pixels;
    wire [3:0] background_pixels=read_wide ? background_partial : 4'd1;
    wire [3:0] mix_lane_end={1'b0,dst_read_address[3:1]}+background_pixels;
    wire background_valid=state==DST_READ && m_axi_rvalid && m_axi_rresp==0 &&
        m_axi_rid==0 && m_axi_rlast==(read_index==chunk_beats-1);
    // 一个显存字包含八个RGB565像素；按现有八个像素存储银行并行混合。
    // 首尾不足一字及颜色键仍逐像素产生有效位，禁止写入无效邻接像素。
    generate for(genvar mix_lane=0;mix_lane<8;mix_lane=mix_lane+1) begin: mix_lanes
        assign mix_issue[mix_lane]=background_valid && mix_lane>=dst_read_address[3:1] &&
            mix_lane<mix_lane_end && masks[{half,mix_pixel[6:3]}][mix_lane*2];
        blend_rgb565_pipeline mixer (
            .clk(clk),.enable(mix_valid0[mix_lane]),.src(mix_source[mix_lane*16+:16]),
            .dst(mix_background[mix_lane*16+:16]),.alpha(alpha),.pixel(mixed_pixels[mix_lane*16+:16]));
    end endgenerate
    // 同步存储读取、混合算术和回写分别保留流水级，字索引与有效位同步前进。
    always @(posedge clk or negedge rst_n) begin
        if(!rst_n) begin
            mix_read_valid<=0; mix_valid0<=0; mix_valid1<=0;
            mix_read_tag<=0; mix_read_background<=0;
            mix_source<=0; mix_background<=0; mix_tag0<=0; mix_tag1<=0;
        end else begin
            mix_read_valid<=mix_issue;
            mix_valid0<=state!=IDLE ? mix_read_valid : 8'b0;
            mix_valid1<=state!=IDLE ? mix_valid0 : 8'b0;
            if(|mix_issue) begin
                mix_read_background<=m_axi_rdata;
                mix_read_tag<=mix_pixel[6:3];
            end
            if(|mix_read_valid) begin
                mix_source<=buffer_q;
                mix_background<=mix_read_background;
                mix_tag0<=mix_read_tag;
            end
            if(|mix_valid0) mix_tag1<=mix_tag0;
        end
    end
    // 源读请求来自预读器，背景读请求来自装载器；锁步保证两者不会同时有效。
    wire background_ar=state==DST_AR;
    assign m_axi_arid=0;
    assign m_axi_araddr=background_ar ? source_address[27:0] : p_address[27:0];
    assign m_axi_arlen={3'b0,background_ar ? chunk_beats : p_beats}-8'd1;
    assign m_axi_arsize=(background_ar ? read_wide : p_wide) ? 3'd4 : 3'd1;
    assign m_axi_arburst=1;
    assign m_axi_arvalid=background_ar || p_arvalid;
    // 预读数据有FIFO额度保证，始终接收；背景读阶段由混合流水接收。
    assign m_axi_rready=background_phase || p_inflight!=0;
    assign m_axi_awid=0;
    assign m_axi_awaddr={w_start[27:4],4'b0}+{19'b0,w_run_start,4'b0};
    assign m_axi_awlen={3'b0,w_run_end}-{3'b0,w_run_start}-8'd1;
    assign m_axi_awsize=4;
    assign m_axi_awburst=1;
    // 计数器饱和时暂停发写地址，在途写响应不会溢出。
    assign m_axi_awvalid=wstate==W_AW && outstanding!=4'hf;
    assign m_axi_wdata=pixel_read_data_b;
    assign m_axi_wstrb=masks[{w_half,w_index}];
    assign m_axi_wvalid=wstate==W_WRITE;
    assign m_axi_wlast=({1'b0,w_index}+5'd1)==w_run_end;
    assign m_axi_bready=outstanding!=0;

    // 端口A供装载混合读取源像素；端口B读另一半供写出。
    // Read the next write beat only when the current one transfers, so WDATA stays stable under backpressure.
    assign pixel_half=half;
    assign pixel_read_enable=1'b1;
    assign pixel_read_address=mix_pixel[6:3];
    assign pixel_read_enable_b=wstate!=W_WRITE || m_axi_wready;
    assign pixel_read_address_b=wstate==W_WRITE && m_axi_wready && !m_axi_wlast ? w_index+4'd1 : w_index;
    genvar bank, word_index;
    generate for(bank=0;bank<8;bank=bank+1) begin: pixel_banks
        reg [15:0] store_data_q;
        reg [3:0] store_word_q;
        reg store_enable_q, store_mask_q;
        wire [2:0] pixel_offset=bank-store_pixel_q[2:0];
        wire [2:0] source_lane=source_lane_q+pixel_offset;
        wire load_bank=bank_write_valid && store_enable_q;
        wire mix_bank=mix_valid1[bank];
        wire [3:0] write_word=load_bank ? store_word_q : mix_tag1;
        wire [15:0] write_data=load_bank ? store_data_q : mixed_pixels[bank*16+:16];
        always @(posedge clk) if(source_valid) begin
            store_data_q<=source_data_q[source_lane*16 +: 16];
            store_word_q<=store_pixel_q[6:3]+(bank<store_pixel_q[2:0]);
            store_enable_q<={1'b0,pixel_offset}<source_pixels_q;
            store_mask_q<=!use_key || !source_key_q[source_lane];
        end
        assign pixel_write_enable[bank]=rst_n && state!=IDLE && (load_bank || mix_bank);
        assign pixel_write_address[bank*4+:4]=write_word;
        assign pixel_write_data[bank*16+:16]=write_data;
        // 只清除和写入装载所在一半；另一半由写出状态机读取。
        for(word_index=0;word_index<32;word_index=word_index+1) begin: words
            always @(posedge clk or negedge rst_n) begin
                if(!rst_n) masks[word_index][bank*2 +: 2]<=0;
                else if(state==PLAN && half==(word_index>=16)) masks[word_index][bank*2 +: 2]<=0;
                else if(bank_write_valid && state!=IDLE && store_enable_q &&
                        {half,store_word_q}==word_index && store_mask_q)
                    masks[word_index][bank*2 +: 2]<=2'b11;
            end
        end
    end endgenerate

    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            state<=IDLE; done<=0; result<=0; src_row<=0; dst_row<=0;
            last_row<=0; src_last_offset<=0; dst_last_offset<=0;
            src_cursor<=0; dst_cursor<=0; planned_q<=0;
            src_stride<=0; dst_stride<=0; width<=0; rows_left<=0; pixels_left<=0;
            reverse<=0; blend<=0; use_key<=0; alpha<=0; key<=0; read_failed<=0;
            read_start<=0; write_start<=0; source_address<=0;
            source_words_available<=0; source_words_needed<=0;
            pixels<=0; load_index<=0; mix_index<=0; mix_pixel<=0; chunk_pixels<=0; read_index<=0;
            chunk_beats<=0; read_wide<=0;
            beats<=0; half<=0; err<=0;
            full_beats<=0; segment_start<=0; segment_limit<=0; segment_mask<=0;
        end else begin
            done<=0;
            // 写响应可在装载任意阶段返回；出错后不再交出新组，收齐在途响应后结束。
            if(m_axi_bvalid && m_axi_bready && (m_axi_bid!=0 || m_axi_bresp!=0)) err<=1;
            case(state)
                IDLE: if(cmd_valid) begin
                    err<=0;
                    src_row<=cmd_src; dst_row<=cmd_dst;
                    last_row<=cmd_height[15:0]-16'd1;
                    src_stride<=cmd_src_stride; dst_stride<=cmd_dst_stride;
                    width<=cmd_width; rows_left<=cmd_height; pixels_left<=cmd_width;
                    reverse<=cmd_reverse; blend<=cmd_blend; use_key<=cmd_use_key;
                    alpha<=cmd_alpha; key<=cmd_key; state<=cmd_reverse ? REVERSE_OFFSET : PLAN;
                end
                // Reverse traversal starts on the final row. Keep the row
                // subtraction, multiplication and base addition in separate cycles.
                REVERSE_OFFSET: begin
                    src_last_offset<=last_row*src_stride;
                    dst_last_offset<=last_row*dst_stride;
                    state<=REVERSE_BASE;
                end
                REVERSE_BASE: begin
                    src_row<=src_row+src_last_offset;
                    dst_row<=dst_row+dst_last_offset;
                    state<=PLAN;
                end
                PLAN: begin
                    src_cursor<=reverse ? src_row+(pixels_left<<1) : src_row+((width-pixels_left)<<1);
                    dst_cursor<=reverse ? dst_row+(pixels_left<<1) : dst_row+((width-pixels_left)<<1);
                    state<=PLAN_LIMIT;
                end
                PLAN_LIMIT: begin planned_q<=planned[7:0]; state<=PLAN_GROUP; end
                PLAN_GROUP: begin
                    pixels<=planned_q; beats<=planned_beats[4:0];
                    full_beats<=({5'b0,planned_dst[3:1]}+planned_q)>>3;
                    read_start<=reverse ? src_cursor-({24'b0,planned_q}<<1) : src_cursor;
                    write_start<=planned_dst; load_index<=0; mix_index<=0;
                    mix_pixel<={5'b0,planned_dst[3:1]};
                    state<=SOURCE_PLAN;
                end
                SOURCE_PLAN: begin
                    read_index<=0; read_failed<=0;
                    if(source_word_allowed) begin
                        read_wide<=1; source_address<=source_word;
                        source_words_available<=(src_window_limit-source_word)>>4;
                        source_words_needed<=source_span>9'd128 ? 5'd16 : (source_span+9'd7)>>3;
                        state<=SOURCE_BOUND;
                    end else begin
                        // Physical DDR advances bursts by its 128-bit word.
                        // A partial word therefore uses one addressed RGB565
                        // read per request; narrow multi-beat INCR is invalid
                        // for this controller even though AXI permits it.
                        read_wide<=0; source_address<=source_next;
                        chunk_beats<=1;
                        chunk_pixels<=1;
                        state<=AR;
                    end
                end
                SOURCE_BOUND: begin
                    // PLAN already limits the logical interval to one 4KiB
                    // page. Only complete words inside the source window
                    // may be fetched; a narrow boundary is handled next.
                    chunk_beats<=source_burst_words;
                    chunk_pixels<={1'b0,source_left}<source_burst_capacity ?
                        source_left : source_burst_capacity[7:0];
                    state<=AR;
                end
                // 源读请求由预读器发出，装载器直接从FIFO按拍取数。
                AR: state<=READ;
                READ: if(f_valid_q) begin
                    if(f_bad || f_last!=(read_index==chunk_beats-1)) read_failed<=1;
                    // FIFO只取本块请求的拍数：末拍标志提前或缺失都按读错误结束。
                    if(f_last || read_index==chunk_beats-1) begin
                        if(read_failed || f_bad || !f_last || read_index!=chunk_beats-1) begin
                            err<=1; state<=FINISH;
                        end else state<=SOURCE_DRAIN;
                    end else read_index<=read_index+1'b1;
                end
                SOURCE_DRAIN: if(!source_valid && !bank_write_valid) begin
                    if(load_index+chunk_pixels<pixels) begin
                        load_index<=load_index+chunk_pixels; state<=SOURCE_PLAN;
                    end else if(blend && alpha!=255) state<=MIX_PLAN;
                    else state<=HANDOFF;
                end
                MIX_PLAN: begin
                    if(mix_index==pixels) state<=MIX_DRAIN;
                    else if(dst_read_address[3:0]==0 && background_remaining>=8) begin
                        segment_limit<=full_beats;
                        segment_mask<=background_candidates; state<=SEGMENT_START;
                    end else if(!masks[{half,mix_pixel[6:3]}][mix_pixel[2:0]*2]) begin
                        mix_index<=mix_index+1'b1; mix_pixel<=mix_pixel+1'b1;
                    end
                    else begin
                        source_address<=background_word_allowed ? background_word_address : dst_read_address;
                        read_wide<=background_word_allowed;
                        chunk_beats<=1; read_index<=0; state<=DST_AR;
                    end
                end
                // 背景读分段：起点和终点分别寄存，避免逐拍扫描。
                SEGMENT_START: begin
                    if(segment_first==16) begin
                        mix_pixel<={segment_limit,3'b0};
                        mix_index<={segment_limit,3'b0}-{5'b0,write_start[3:1]};
                        state<=MIX_PLAN;
                    end else begin
                        segment_start<=segment_first; segment_mask<=segment_stops;
                        state<=SEGMENT_END;
                    end
                end
                SEGMENT_END: begin
                    mix_pixel<={segment_start,3'b0};
                    mix_index<={segment_start,3'b0}-{5'b0,write_start[3:1]};
                    source_address<={write_start[31:4],4'b0}+{23'b0,segment_start,4'b0};
                    read_wide<=1; chunk_beats<=segment_first-segment_start;
                    read_index<=0; state<=DST_AR;
                end
                DST_AR: if(m_axi_arready) state<=DST_READ;
                DST_READ: if(m_axi_rvalid) begin
                    if(m_axi_rresp!=0 || m_axi_rid!=0 || m_axi_rlast!=(read_index==chunk_beats-1)) begin
                        if(m_axi_rlast) begin
                            err<=1; state<=FINISH;
                        end else state<=BG_DRAIN;
                    end else begin
                        // 接收、同步读取源字、算术和回写同时推进，后续拍无需等待。
                        mix_index<=mix_index+{4'b0,background_pixels};
                        mix_pixel<=mix_pixel+{4'b0,background_pixels};
                        if(read_index==chunk_beats-1) state<=MIX_PLAN;
                        else read_index<=read_index+1'b1;
                    end
                end
                // 仅在整组背景处理完后排空，确保交出前全部混合结果已落入工作区。
                MIX_DRAIN: if(!mix_read_valid && !mix_valid0 && !mix_valid1) state<=HANDOFF;
                BG_DRAIN: if(m_axi_rvalid && m_axi_rlast) begin
                    err<=1; state<=FINISH;
                end
                // 写出空闲时交出本组并换到另一半；写出仍忙则等待，出错则不再交出。
                HANDOFF: begin
                    if(err) state<=FINISH;
                    else if(wstate==W_IDLE) begin half<=~half; state<=ADVANCE; end
                end
                ADVANCE: begin
                    if(err) state<=FINISH;
                    else if(pixels_left>{24'b0,pixels}) begin pixels_left<=pixels_left-{24'b0,pixels}; state<=PLAN; end
                    else if(rows_left>1) begin
                        src_row<=reverse ? src_row-src_stride : src_row+src_stride;
                        dst_row<=reverse ? dst_row-dst_stride : dst_row+dst_stride;
                        rows_left<=rows_left-1; pixels_left<=width; state<=PLAN;
                    end else state<=FINISH;
                end
                // 写出结束、写响应收齐且装载流水排空后才报告完成。
                FINISH: if(finish_ready) begin
                    result<=err ? `ENGINE_RESULT_AXI_ERROR : 32'd0; done<=1; state<=IDLE;
                end
                default: state<=IDLE;
            endcase
        end
    end

    // 写出状态机。无颜色键时整组一次突发；有颜色键时按连续有效拍分段。
    wire handoff=state==HANDOFF && !err && wstate==W_IDLE;
    always @(posedge clk or negedge rst_n) begin
        if(!rst_n) begin
            wstate<=W_IDLE; w_half<=0; w_start<=0; w_beats<=0; w_scan<=0;
            w_run_start<=0; w_run_end<=0; w_segment_start<=0; w_segment_mask<=0; w_index<=0;
        end else case(wstate)
            W_IDLE: if(handoff) begin
                w_half<=half; w_start<=write_start; w_beats<=beats; w_scan<=0; wstate<=W_SCAN;
            end
            W_SCAN: begin
                // 已出错时不再发新突发；正在进行的突发已在W_WRITE中完成。
                if(err) wstate<=W_IDLE;
                // No color key: all beats exist; edge strobes remain unchanged.
                else if(!use_key) begin w_run_start<=0; w_run_end<=w_beats; w_index<=0; wstate<=W_AW; end
                else begin w_segment_mask<=write_candidates; wstate<=W_SEGMENT_START; end
            end
            W_SEGMENT_START: begin
                if(w_segment_first==16) wstate<=W_IDLE;
                else begin
                    w_segment_start<=w_segment_first; w_segment_mask<=w_segment_stops;
                    wstate<=W_SEGMENT_END;
                end
            end
            W_SEGMENT_END: begin
                w_run_start<=w_segment_start; w_run_end<=w_segment_first;
                w_index<=w_segment_start[3:0]; wstate<=W_AW;
            end
            W_AW: if(m_axi_awvalid && m_axi_awready) wstate<=W_WRITE;
            W_WRITE: if(m_axi_wready) begin
                if(m_axi_wlast) begin
                    if(use_key) begin w_scan<=w_run_end; wstate<=W_SCAN; end
                    else wstate<=W_IDLE;
                end else w_index<=w_index+1'b1;
            end
            default: wstate<=W_IDLE;
        endcase
    end

    // 在途写响应计数：写地址握手加一，写响应握手减一。
    wire aw_done=m_axi_awvalid && m_axi_awready;
    wire b_done=m_axi_bvalid && m_axi_bready;
    always @(posedge clk or negedge rst_n) begin
        if(!rst_n) outstanding<=0;
        else if(aw_done && !b_done) outstanding<=outstanding+1'b1;
        else if(b_done && !aw_done) outstanding<=outstanding-1'b1;
    end
endmodule
`default_nettype wire
