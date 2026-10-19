`default_nettype none
`include "engine_regs.vh"

// 复制、颜色键和全局Alpha共用256字节缓冲；有效连续目标拍合并为最多16拍突发。
// 对齐中段使用128位突发读，首尾窄读严格限制在有效像素内。
// 背景读按连续非空目标拍合并；128位写拍通过WSTRB保护邻接字节。
module copy_axi128 (
    input wire clk, rst_n, cmd_valid,
    input wire [31:0] cmd_src, cmd_dst, cmd_width, cmd_height, cmd_src_stride, cmd_dst_stride,
    input wire cmd_reverse,
    input wire cmd_blend, cmd_use_key,
    input wire [7:0] cmd_alpha,
    input wire [15:0] cmd_key,
    output reg done, output reg [31:0] result,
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
    // A group owns at most 16 destination beats (256 bytes). All source pixels
    // and required background pixels are captured before any group write.
    // Reverse memmove traverses groups/rows backwards, AXI bursts remain INCR.
    localparam IDLE=0, PLAN=1, SOURCE_PLAN=2, AR=3, READ=4,
               MIX_PLAN=5, BG_PLAN=6, DST_AR=7, DST_READ=8,
               MIX_VALUES=9, BG_DRAIN=10, SCAN=11, RUN_END=12,
               AW=13, WRITE=14, RESPONSE=15, ADVANCE=16, MIX_DRAIN=17, SOURCE_DRAIN=18,
               REVERSE_OFFSET=19,REVERSE_BASE=20,PLAN_LIMIT=21,PLAN_GROUP=22;
    reg [4:0] state;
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
    reg [127:0] background_word;
    reg [2:0] background_lane;
    reg [3:0] background_left;
    wire [127:0] buffer_q=pixel_read_data;
    reg [15:0] masks [0:15];
    // Reduce each word before selecting it. Selecting a whole word and then
    // reducing it creates a long feedback path into the mix counter enable.
    (* keep, syn_keep *) wire [15:0] mask_present;
    generate for(genvar mask_word=0;mask_word<16;mask_word=mask_word+1) begin: mask_summary
        assign mask_present[mask_word]=|masks[mask_word];
    end endgenerate
    reg [4:0] beats, scan_index, run_start, run_end;
    reg [3:0] write_index;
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
    wire [3:0] source_narrow=source_left<{4'b0,source_head} ? source_left[3:0] : source_head;
    wire [31:0] read_address=source_address+(read_wide ? {23'b0,read_index,4'b0} : {26'b0,read_index,1'b0});
    wire [7:0] store_pixel={5'b0,write_start[3:1]}+load_index+(read_wide ? {read_index,3'b0} : {3'b0,read_index});
    // Track the workspace position alongside the logical pixel index. It
    // feeds mask selection directly, without an address-offset adder first.
    reg [7:0] mix_pixel;
    wire [31:0] dst_read_address=write_start+{23'b0,mix_index,1'b0};
    wire [7:0] background_remaining=pixels-mix_index;
    wire [3:0] background_head=4'd8-{1'b0,dst_read_address[3:1]};
    wire [3:0] background_narrow=background_remaining<{4'b0,background_head} ? background_remaining[3:0] : background_head;
    wire [8:0] background_run_end={1'b0,mix_index}+{1'b0,chunk_beats,3'b0};
    wire [4:0] background_next_beat={1'b0,mix_pixel[6:3]}+chunk_beats;
    // Capture the bus beat before rotating lanes and distributing writes.
    // Every source beat still enters on consecutive cycles without backpressure.
    reg source_valid, bank_write_valid;
    reg [127:0] source_data_q;
    reg [7:0] store_pixel_q, source_key_q;
    reg [2:0] source_lane_q;
    reg source_wide_q;
    wire [7:0] source_key_match;
    generate for(genvar key_lane=0;key_lane<8;key_lane=key_lane+1) begin: key_lanes
        assign source_key_match[key_lane]=m_axi_rdata[key_lane*16 +: 16]==key;
    end endgenerate
    always @(posedge clk or negedge rst_n) begin
        if(!rst_n) begin
            source_valid<=0; bank_write_valid<=0;
            source_data_q<=0; store_pixel_q<=0; source_key_q<=0;
            source_lane_q<=0; source_wide_q<=0;
        end else begin
            source_valid<=state==READ && m_axi_rvalid;
            bank_write_valid<=source_valid && state!=IDLE;
            if(state==READ && m_axi_rvalid) begin
                source_data_q<=m_axi_rdata; store_pixel_q<=store_pixel;
                source_key_q<=source_key_match;
                source_lane_q<=read_address[3:1]; source_wide_q<=read_wide;
            end
        end
    end
    reg [15:0] mix_source, mix_background;
    reg [6:0] mix_tag0, mix_tag1;
    reg mix_read_valid, mix_valid0, mix_valid1;
    reg [6:0] mix_read_tag;
    reg [15:0] mix_read_background;
    wire mix_issue=state==MIX_VALUES && masks[mix_pixel[6:3]][mix_pixel[2:0]*2];
    wire [15:0] mixed_pixel;
    blend_rgb565_pipeline mixer (
        .clk(clk), .enable(mix_valid0), .src(mix_source),
        .dst(mix_background), .alpha(alpha), .pixel(mixed_pixel));
    // Selection, multiply/add and normalized writeback each have their own
    // cycle. Independent pixels still enter the pipeline every cycle.
    always @(posedge clk or negedge rst_n) begin
        if(!rst_n) begin
            mix_read_valid<=0; mix_valid0<=0; mix_valid1<=0;
            mix_read_tag<=0; mix_read_background<=0;
            mix_source<=0; mix_background<=0; mix_tag0<=0; mix_tag1<=0;
        end else begin
            mix_read_valid<=mix_issue;
            mix_valid0<=mix_read_valid && state!=IDLE;
            mix_valid1<=mix_valid0 && state!=IDLE;
            if(mix_issue) begin
                mix_read_background<=background_word[background_lane*16 +: 16];
                mix_read_tag<=mix_pixel[6:0];
            end
            if(mix_read_valid) begin
                mix_source<=buffer_q[mix_read_tag[2:0]*16 +: 16];
                mix_background<=mix_read_background;
                mix_tag0<=mix_read_tag;
            end
            if(mix_valid0) mix_tag1<=mix_tag0;
        end
    end
    assign m_axi_arid=0;
    assign m_axi_araddr=source_address[27:0];
    assign m_axi_arlen={3'b0,chunk_beats}-8'd1;
    assign m_axi_arsize=read_wide ? 3'd4 : 3'd1;
    assign m_axi_arburst=1;
    assign m_axi_arvalid=state==AR || state==DST_AR;
    assign m_axi_rready=state==READ || state==DST_READ || state==BG_DRAIN;
    assign m_axi_awid=0;
    assign m_axi_awaddr={write_start[27:4],4'b0}+{19'b0,run_start,4'b0};
    assign m_axi_awlen={3'b0,run_end}-{3'b0,run_start}-8'd1;
    assign m_axi_awsize=4;
    assign m_axi_awburst=1;
    assign m_axi_awvalid=state==AW;
    assign m_axi_wdata=buffer_q;
    assign m_axi_wstrb=masks[write_index];
    assign m_axi_wvalid=state==WRITE;
    assign m_axi_wlast=({1'b0,write_index}+5'd1)==run_end;
    assign m_axi_bready=state==RESPONSE;

    // Shared synchronous pixel workspace. Read the next write beat only
    // when the current one transfers, so WDATA stays stable under backpressure.
    wire [3:0] buffer_read_word=state==MIX_VALUES ? mix_pixel[6:3] :
        (state==WRITE && m_axi_wready && !m_axi_wlast ? write_index+4'd1 : write_index);
    assign pixel_read_enable=state!=WRITE || m_axi_wready;
    assign pixel_read_address=buffer_read_word;
    genvar bank, word_index;
    generate for(bank=0;bank<8;bank=bank+1) begin: pixel_banks
        reg [15:0] store_data_q;
        reg [3:0] store_word_q;
        reg store_enable_q, store_mask_q;
        wire [2:0] source_lane=source_wide_q ? bank-store_pixel_q[2:0] : source_lane_q;
        wire load_bank=bank_write_valid && store_enable_q;
        wire mix_bank=mix_valid1 && mix_tag1[2:0]==bank;
        wire [3:0] write_word=load_bank ? store_word_q : mix_tag1[6:3];
        wire [15:0] write_data=load_bank ? store_data_q : mixed_pixel;
        always @(posedge clk) if(source_valid) begin
            store_data_q<=source_data_q[source_lane*16 +: 16];
            store_word_q<=store_pixel_q[6:3]+(source_wide_q && bank<store_pixel_q[2:0]);
            store_enable_q<=source_wide_q || store_pixel_q[2:0]==bank;
            store_mask_q<=!use_key || !source_key_q[source_lane];
        end
        assign pixel_write_enable[bank]=rst_n && state!=IDLE && (load_bank || mix_bank);
        assign pixel_write_address[bank*4+:4]=write_word;
        assign pixel_write_data[bank*16+:16]=write_data;
        for(word_index=0;word_index<16;word_index=word_index+1) begin: words
            always @(posedge clk or negedge rst_n) begin
                if(!rst_n) masks[word_index][bank*2 +: 2]<=0;
                else if(state==PLAN) masks[word_index][bank*2 +: 2]<=0;
                else if(bank_write_valid && state!=IDLE && store_enable_q &&
                        store_word_q==word_index && store_mask_q)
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
            pixels<=0; load_index<=0; mix_index<=0; mix_pixel<=0; chunk_pixels<=0; read_index<=0;
            chunk_beats<=0; read_wide<=0; background_word<=0; background_lane<=0; background_left<=0;
            beats<=0; scan_index<=0; run_start<=0; run_end<=0; write_index<=0;
        end else begin
            done<=0;
            case(state)
                IDLE: if(cmd_valid) begin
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
                    read_start<=reverse ? src_cursor-({24'b0,planned_q}<<1) : src_cursor;
                    write_start<=planned_dst; load_index<=0; mix_index<=0;
                    mix_pixel<={5'b0,planned_dst[3:1]};
                    state<=SOURCE_PLAN;
                end
                SOURCE_PLAN: begin
                    source_address<=source_next;
                    if(source_next[3:0]==0 && source_left>=8) begin
                        read_wide<=1;
                        chunk_beats<=source_left[7:3];
                        chunk_pixels<={source_left[7:3],3'b0};
                    end else begin
                        read_wide<=0;
                        chunk_beats<={1'b0,source_narrow};
                        chunk_pixels<={4'b0,source_narrow};
                    end
                    read_index<=0; read_failed<=0; state<=AR;
                end
                AR: if(m_axi_arready) state<=READ;
                READ: if(m_axi_rvalid) begin
                    if(m_axi_rresp!=0 || m_axi_rid!=0 || m_axi_rlast!=(read_index==chunk_beats-1)) read_failed<=1;
                    if(m_axi_rlast) begin
                        if(read_failed || m_axi_rresp!=0 || m_axi_rid!=0 || read_index!=chunk_beats-1) begin
                            result<=`ENGINE_RESULT_AXI_ERROR; done<=1; state<=IDLE;
                        end else state<=SOURCE_DRAIN;
                    end else if(read_index<chunk_beats-1) read_index<=read_index+1'b1;
                end
                SOURCE_DRAIN: if(!source_valid && !bank_write_valid) begin
                    if(load_index+chunk_pixels<pixels) begin
                        load_index<=load_index+chunk_pixels; state<=SOURCE_PLAN;
                    end else if(blend && alpha!=255) state<=MIX_PLAN;
                    else begin scan_index<=0; state<=SCAN; end
                end
                MIX_PLAN: begin
                    if(mix_index==pixels) begin scan_index<=0; state<=SCAN; end
                    else if(dst_read_address[3:0]==0 && background_remaining>=8) begin
                        if(!mask_present[mix_pixel[6:3]]) begin
                            mix_index<=mix_index+8'd8; mix_pixel<=mix_pixel+8'd8;
                        end
                        else begin
                            source_address<=dst_read_address; read_wide<=1;
                            chunk_beats<=1; read_index<=0; state<=BG_PLAN;
                        end
                    end else if(!masks[mix_pixel[6:3]][mix_pixel[2:0]*2]) begin
                        mix_index<=mix_index+1'b1; mix_pixel<=mix_pixel+1'b1;
                    end
                    else begin
                        source_address<=dst_read_address; read_wide<=0;
                        chunk_beats<={1'b0,background_narrow}; read_index<=0; state<=DST_AR;
                    end
                end
                BG_PLAN: begin
                    if(chunk_beats==16 || background_run_end+9'd8>{1'b0,pixels} ||
                       !mask_present[background_next_beat[3:0]]) state<=DST_AR;
                    else chunk_beats<=chunk_beats+1'b1;
                end
                DST_AR: if(m_axi_arready) state<=DST_READ;
                DST_READ: if(m_axi_rvalid) begin
                    if(m_axi_rresp!=0 || m_axi_rid!=0 || m_axi_rlast!=(read_index==chunk_beats-1)) begin
                        if(m_axi_rlast) begin
                            result<=`ENGINE_RESULT_AXI_ERROR; done<=1; state<=IDLE;
                        end else state<=BG_DRAIN;
                    end else begin
                        background_word<=m_axi_rdata;
                        background_lane<=read_wide ? 3'd0 : read_address[3:1];
                        background_left<=read_wide ? 4'd8 : 4'd1;
                        state<=MIX_VALUES;
                    end
                end
                MIX_VALUES: begin
                    mix_index<=mix_index+1'b1;
                    mix_pixel<=mix_pixel+1'b1;
                    background_lane<=background_lane+1'b1;
                    background_left<=background_left-1'b1;
                    if(background_left==1) begin
                        if(read_index==chunk_beats-1) state<=MIX_DRAIN;
                        else begin read_index<=read_index+1'b1; state<=DST_READ; end
                    end
                end
                // The final writeback can occur on this transition. MIX_PLAN
                // observes the completed buffer on the following cycle.
                MIX_DRAIN: if(!mix_read_valid && !mix_valid0 && !mix_valid1) state<=MIX_PLAN;
                BG_DRAIN: if(m_axi_rvalid && m_axi_rlast) begin
                    result<=`ENGINE_RESULT_AXI_ERROR; done<=1; state<=IDLE;
                end
                SCAN: begin
                    if(scan_index==beats) state<=ADVANCE;
                    else if(!mask_present[scan_index[3:0]]) scan_index<=scan_index+1'b1;
                    else begin run_start<=scan_index; run_end<=scan_index+1'b1; state<=RUN_END; end
                end
                RUN_END: begin
                    if(run_end==beats || !mask_present[run_end[3:0]]) begin write_index<=run_start[3:0]; state<=AW; end
                    else run_end<=run_end+1'b1;
                end
                AW: if(m_axi_awready) state<=WRITE;
                WRITE: if(m_axi_wready) begin
                    if(m_axi_wlast) state<=RESPONSE;
                    else write_index<=write_index+1'b1;
                end
                RESPONSE: if(m_axi_bvalid) begin
                    if(m_axi_bid!=0 || m_axi_bresp!=0) begin result<=`ENGINE_RESULT_AXI_ERROR; done<=1; state<=IDLE; end
                    else begin scan_index<=run_end; state<=SCAN; end
                end
                ADVANCE: begin
                    if(pixels_left>{24'b0,pixels}) begin pixels_left<=pixels_left-{24'b0,pixels}; state<=PLAN; end
                    else if(rows_left>1) begin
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
