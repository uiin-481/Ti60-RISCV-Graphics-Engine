`default_nettype none
`include "engine_regs.vh"
// Ordered immutable RGB565 scenes. BATCH visits each instance's intersecting
// tiles (load, draw, store); TILED clears each tile, draws its stable reference
// list entirely in local RAM, then stores it once, including empty tiles.
module scene_engine (
    input wire clk, rst_n, cmd_valid,
    input wire [31:0] cmd_op, cmd_dst, cmd_dst_stride,
    input wire [31:0] cmd_dst_surface_width, cmd_dst_surface_height,
    input wire [15:0] cmd_color,
    input wire [31:0] cmd_assets, cmd_asset_count, cmd_instances, cmd_instance_count,
    input wire [31:0] cmd_tile_headers, cmd_tile_refs, cmd_ref_count,
    input wire [31:0] cmd_scene_flags,
    input wire [31:0] window_base, window_limit, src_window_base, src_window_limit,
    input wire cache_enable, prefetch_enable, invalidate_cache,
    input wire prefetch_block,
    input wire [31:0] cache_lock_base, cache_lock_limit,
    input wire [15:0] prefetch_budget,
    output reg done, output reg [31:0] result,
    output wire pixel_read_enable, output wire [3:0] pixel_read_address,
    output wire [7:0] pixel_write_enable, output wire [31:0] pixel_write_address,
    output wire [127:0] pixel_write_data, input wire [127:0] pixel_read_data,
    output wire [31:0] cache_requests, cache_hits, cache_misses, cache_replacements,
    output wire [31:0] cache_prefetches, cache_useful, cache_bytes,
    output reg [31:0] pair_cycles,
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
    output wire [15:0] m_axi_wstrb, output wire m_axi_wlast, m_axi_wvalid,
    input wire m_axi_wready, input wire [3:0] m_axi_bid,
    input wire [1:0] m_axi_bresp, input wire m_axi_bvalid, output wire m_axi_bready
);
    localparam integer TILE=`ENGINE_LAYOUT_TILE_SIZE, SHIFT=$clog2(TILE), TILE_WORDS=TILE*TILE/2;
    localparam IDLE=0,CHECK=1,TILE_BEGIN=2,CLEAR=3,HEADER=4,HEADER_GOT=5,
        REF=6,REF_GOT=7,INSTANCE=8,INSTANCE_GOT=9,ASSET0=10,ASSET0_GOT=11,
        ASSET1=12,ASSET1_GOT=13,ASSET_CHECK=14,BOUNDS=15,
        LOAD_START=16,LOAD_GOT=17,LOAD_UNPACK=18,DRAW_SETUP=19,
        ROW_FETCH=20,ROW_GOT=21,DRAW=22,DRAIN=23,NEXT_REF=25,
        WRITE_START=26,WRITE_READ=27,WRITE_AW=29,WRITE_W=30,
        WRITE_NEXT=31,ADVANCE_TILE=32,NEXT_INSTANCE=33,FINISH=34,RD_AR=35,RD_R=36,WRITE_PLAN=37,
        GEOMETRY=38,RANGE_PREP=39,ASSET_PROBE=40,WRITE_BASE=41,
        ASSET_VALIDATE=42,ROW_MULTIPLY=43,ROW_BASE=44,ROW_BEGIN=45,
        TABLE_SPANS=46,TABLE_VALIDATE=47,CLIP_TILE=48;
    reg [5:0] state, read_return;
    reg tiled, preserve;
    reg [31:0] dst, stride, dw, dh, assets, asset_count, instances, instance_count;
    reg [31:0] headers, refs, ref_count, base, limit, sbase, slimit;
    reg [15:0] background;
    reg [31:0] tile_index, instance_index, ref_cursor, refs_left, previous_index, previous_order;
    reg order_valid, ref_valid;
    reg signed [17:0] ix, iy;
    reg [15:0] asset_id, aw, ah, key;
    reg [31:0] asset_address, asset_stride, asset_version, asset_limit;
    reg [1:0] mode;
    reg [7:0] instance_alpha, instance_flags, alpha_default, alpha;
    reg bad_asset;
    reg [15:0] tx, ty, first_tx, last_tx, last_ty;
    reg [2*SHIFT-2:0] clear_index;
    reg [SHIFT-1:0] io_y, row_y;
    reg [SHIFT-4:0] io_block;
    reg [1:0] io_pair;
    reg [SHIFT-2:0] draw_pair;
    reg [SHIFT:0] left_local, right_local, bottom_local;
    reg [31:0] row_first, row_limit, fetch_address;
    wire [127:0] row_source=pixel_read_data;
    reg [1:0] source_pair;
    reg [27:0] read_address;
    reg [127:0] read_data;
    reg [127:0] write_row_q;
    reg write_bank;
    reg [SHIFT-4:0] write_send;
    reg [SHIFT-3:0] write_left, write_beats;
    reg [31:0] write_row_address;
    reg [27:0] write_burst_address;
    reg [2:0] write_pending;
    reg write_failed;
    wire write_accepted=m_axi_awvalid && m_axi_awready;
    wire write_responded=m_axi_bvalid && m_axi_bready;
    wire bad_write=write_responded && (m_axi_bresp!=0 || m_axi_bid!=2);
    reg raw_bad;
    // Immutable command tables: retain a complete four-index beat and a small
    // direct-mapped descriptor RAM. Validity never crosses a command boundary.
    reg ref_line_valid;
    reg [27:0] ref_line_address;
    reg [127:0] ref_line_data;
    wire [31:0] ref_address=refs+ref_cursor*4;
    // Only validated descriptors enter this cache: reserved and alignment bits
    // are zero. Store the 159 meaningful bits and reconstruct the wire format.
    reg [158:0] descriptor_ram [0:31];
    reg [158:0] descriptor_packed_q;
    wire [271:0] descriptor_q={descriptor_packed_q[158:143],96'b0,
        descriptor_packed_q[142:111],descriptor_packed_q[110:103],6'b0,
        descriptor_packed_q[102:25],4'b0,descriptor_packed_q[24:0],7'b0};
    reg [31:0] descriptor_valid;
    reg descriptor_hit;
    reg descriptor_ok_q;
    reg [127:0] descriptor_first, descriptor_second, descriptor_tail;
    reg [SHIFT:0] tile_w, tile_h;
    reg [31:0] columns, rows;
    reg [15:0] last_surface_row;
    reg [31:0] last_instance;
    reg instance_last;
    reg [47:0] dst_span, asset_span;
    reg [63:0] dst_end, asset_end, header_bytes;
    reg [63:0] assets_end, instances_end, headers_end, refs_end, ref_bytes;
    reg [3:0] tables_ok;
    wire descriptor_ok=!(bad_asset || aw==0 || ah==0 || |asset_address[6:0] ||
        |asset_stride[3:0] || asset_stride<{16'b0,aw}*2 || asset_address<sbase ||
        asset_end>slimit || (asset_end>dst && asset_address<dst_end));
    // Prepare the independent column terms while the row multiplier runs.
    // Addition is modulo 2^32; only one addition follows the late product.
    (* keep, syn_keep *) wire [31:0] io_column_address=dst+{15'b0,tx,1'b0}+({{(32-(SHIFT-3)){1'b0}},io_block}<<4);
    wire [31:0] io_address=(ty+{11'b0,io_y})*stride+io_column_address;
    wire [31:0] write_address=write_row_address+(write_send*32'd16);
    wire [31:0] row_blocks=({16'b0,tile_w}+7)>>3;
    wire [31:0] write_page_left=256-{24'b0,write_address[11:4]};
    wire [31:0] row_beats_left=row_blocks-write_send;
    wire [31:0] next_write_beats=row_beats_left<write_page_left ? row_beats_left : write_page_left;
    wire [63:0] header_pair=tile_index[0] ? read_data[127:64] : read_data[63:0];
    wire [31:0] reference_value=read_data[(ref_cursor[1:0]*32)+:32];
    reg signed [17:0] left_edge, right_edge, top_edge, bottom_edge;
    reg signed [17:0] whole_left, whole_right, whole_top, whole_bottom;
    reg signed [17:0] next_whole_left, next_whole_right, next_whole_top, next_whole_bottom;
    reg signed [17:0] clip_left, clip_right, clip_top, clip_bottom;
    // Subtract in the signed coordinate width before entering unsigned address
    // arithmetic. Negative instance coordinates must not be zero-extended.
    wire [17:0] source_line=clip_top-iy, source_left=clip_left-ix, source_right=clip_right-ix;
    reg [15:0] source_line_q, source_left_q, source_right_q;
    reg [31:0] source_row_offset, source_row_address;
    wire [31:0] first_pixel_address=source_row_address+{15'b0,source_left_q,1'b0};
    wire [31:0] end_pixel_address=source_row_address+{15'b0,source_right_q,1'b0};
    always @* begin
        next_whole_left=ix<0 ? 18'sd0 : ix;
        next_whole_top=iy<0 ? 18'sd0 : iy;
        next_whole_right=ix+$signed({2'b0,aw});
        next_whole_bottom=iy+$signed({2'b0,ah});
        if(next_whole_right>$signed({2'b0,dw[15:0]})) next_whole_right=$signed({2'b0,dw[15:0]});
        if(next_whole_bottom>$signed({2'b0,dh[15:0]})) next_whole_bottom=$signed({2'b0,dh[15:0]});
        left_edge=whole_left; right_edge=whole_right; top_edge=whole_top; bottom_edge=whole_bottom;
        if(left_edge<$signed({2'b0,tx})) left_edge=$signed({2'b0,tx});
        if(top_edge<$signed({2'b0,ty})) top_edge=$signed({2'b0,ty});
        if(right_edge>$signed({2'b0,tx})+TILE) right_edge=$signed({2'b0,tx})+TILE;
        if(bottom_edge>$signed({2'b0,ty})+TILE) bottom_edge=$signed({2'b0,ty})+TILE;
    end
    function table_ok;
        input [31:0] address;
        input [63:0] bytes, ending;
        begin
            table_ok=bytes==0 || (address[3:0]==0 && address>=sbase && ending<=slimit &&
                                 (ending<=dst || address>=dst_end));
        end
    endfunction
    task finish;
        input [31:0] code;
        begin result<=code; state<=FINISH; end
    endtask
    task read_beat;
        input [31:0] address;
        input [5:0] resume_state;
        begin read_address<=address[27:0]&28'hffffff0; read_return<=resume_state; raw_bad<=0; state<=RD_AR; end
    endtask

    // Four banks retain the same tile capacity. DRAW selects one pixel pair;
    // clear and store use all eight pixels, matching the 128-bit memory bus.
    // DRAIN still separates successive objects and preserves blend ordering.
    wire [127:0] tile_bank_q;
    reg [1:0] tile_read_lane;
    wire [31:0] tile_q=tile_bank_q[tile_read_lane*32+:32];
    wire [31:0] pair_source=row_source[source_pair*32+:32];
    reg [2*SHIFT-2:0] pair_address;
    reg [1:0] pair_mask;
    reg pair_valid;
    reg pair_stage_valid;
    reg [31:0] pair_src_q, pair_dst_q, pair_stage_bypass;
    reg [1:0] pair_stage_blend;
    reg [2*SHIFT-2:0] pair_stage_address;
    reg pair_write_valid;
    reg [2*SHIFT-2:0] pair_write_address;
    reg [31:0] pair_bypass;
    reg [1:0] pair_blend;
    wire [15:0] blended0, blended1;
    wire keep0=!pair_mask[0] || (mode[0] && pair_source[15:0]==key);
    wire keep1=!pair_mask[1] || (mode[0] && pair_source[31:16]==key);
    // Register the selected RAM lanes before the multiply/add stage. Tags,
    // transparent lanes and opaque bypass pixels travel with the same pair.
    blend_rgb565_pipeline blend0(.clk(clk),.enable(pair_stage_valid && pair_stage_blend[0]),.src(pair_src_q[15:0]),.dst(pair_dst_q[15:0]),.alpha(alpha),.pixel(blended0));
    blend_rgb565_pipeline blend1(.clk(clk),.enable(pair_stage_valid && pair_stage_blend[1]),.src(pair_src_q[31:16]),.dst(pair_dst_q[31:16]),.alpha(alpha),.pixel(blended1));
    wire [31:0] mixed_pair={pair_blend[1] ? blended1 : pair_bypass[31:16],
                            pair_blend[0] ? blended0 : pair_bypass[15:0]};
    localparam PACK_IDLE=0,PACK_FIRST=1,PACK_FEED=2,PACK_WAIT=3;
    reg [1:0] pack_state, write_ready;
    reg empty_tile;
    reg pack_bank;
    reg [SHIFT-1:0] pack_y;
    reg [SHIFT-2:0] pack_pair, pack_read_pair;
    wire pack_more=({1'b0,pack_pair}+4)<row_blocks*4;
    wire pack_read=pack_state==PACK_FIRST || (pack_state==PACK_FEED && pack_more);
    wire [2*SHIFT-2:0] tile_read_address=state==DRAW ? {row_y,draw_pair} : {pack_y,pack_read_pair};
    wire write_row_done=state==WRITE_W && m_axi_wready && write_left==1 && ({1'b0,write_send}+1>=row_blocks);
    wire [SHIFT-4:0] write_read=(state==WRITE_W && m_axi_wready && write_left!=1) ?
        write_send+1'b1 : write_send;
    wire pair_write=pair_write_valid && state!=IDLE && state!=FINISH;
    wire tile_write_enable=state==CLEAR || state==LOAD_UNPACK || pair_write;
    wire [2*SHIFT-2:0] tile_write_address=pair_write ? pair_write_address : state==CLEAR ? clear_index : {io_y,io_block,io_pair};
    wire [31:0] tile_write_data=pair_write ? mixed_pair : state==CLEAR ? {background,background} : read_data[io_pair*32+:32];
    always @(posedge clk) begin
        if(state==DRAW || pack_read) tile_read_lane<=tile_read_address[1:0];
        if(state==ASSET0) descriptor_packed_q<=descriptor_ram[asset_id[4:0]];
        if(state==ASSET_VALIDATE) descriptor_ok_q<=descriptor_ok;
        if(state==ASSET_VALIDATE) begin
            whole_left<=next_whole_left; whole_right<=next_whole_right;
            whole_top<=next_whole_top; whole_bottom<=next_whole_bottom;
        end
        if(state==CLIP_TILE) begin
            clip_left<=left_edge; clip_right<=right_edge;
            clip_top<=top_edge; clip_bottom<=bottom_edge;
        end
        if(state==TILE_BEGIN || state==BOUNDS) begin
            tile_w<=dw-tx>=TILE ? TILE : dw[SHIFT:0]-tx[SHIFT:0];
            tile_h<=dh-ty>=TILE ? TILE : dh[SHIFT:0]-ty[SHIFT:0];
        end
        if(state==ASSET_CHECK && descriptor_ok_q && !descriptor_hit)
            descriptor_ram[asset_id[4:0]]<={asset_id,descriptor_second[31:0],
                descriptor_first[127:120],descriptor_first[113:96],
                descriptor_first[95:64],descriptor_first[63:36],descriptor_first[31:7]};
        // Separate signed clipping, row multiplication, base addition and
        // pixel offsets. The loader starts only after these registers settle.
        if(state==DRAW_SETUP) begin
            source_line_q<=source_line[15:0];
            source_left_q<=source_left[15:0]; source_right_q<=source_right[15:0];
        end
        if(state==ROW_MULTIPLY) source_row_offset<=source_line_q*asset_stride;
        if(state==ROW_BASE) source_row_address<=asset_address+source_row_offset;
    end
    genvar tile_lane;
    generate for(tile_lane=0;tile_lane<4;tile_lane=tile_lane+1) begin: tile_banks
        reg [31:0] words [0:TILE_WORDS/4-1];
        reg [31:0] read_q;
        always @(posedge clk) begin
            if(state==DRAW || pack_read) read_q<=words[tile_read_address[2*SHIFT-2:2]];
            if(tile_write_enable && (state==CLEAR || tile_write_address[1:0]==tile_lane))
                words[tile_write_address[2*SHIFT-2:2]]<=tile_write_data;
        end
        assign tile_bank_q[tile_lane*32+:32]=read_q;
    end endgenerate
    // Pack the next row while AXI drains the current row. A bank stays immutable
    // through all split bursts and is released after its final W handshake.
    // Transferred data is then owned by AXI; B responses drain independently.
    always @(posedge clk or negedge rst_n) begin
        if(!rst_n) begin
            pack_state<=PACK_IDLE; write_ready<=0; pack_bank<=0;
            pack_y<=0; pack_pair<=0; pack_read_pair<=0;
        end else if(empty_tile) begin
            pack_state<=PACK_IDLE; write_ready<=0;
        end else if(state==WRITE_START) begin
            pack_state<=PACK_FIRST; write_ready<=0; pack_bank<=0;
            pack_y<=0; pack_pair<=0; pack_read_pair<=0;
        end else if(state==IDLE || state==FINISH) begin
            pack_state<=PACK_IDLE; write_ready<=0;
        end else begin
            if(write_row_done) write_ready[write_bank]<=0;
            case(pack_state)
                PACK_FIRST: begin pack_pair<=0; pack_read_pair<=4; pack_state<=PACK_FEED; end
                PACK_FEED: begin
                    if(!pack_more) begin write_ready[pack_bank]<=1; pack_state<=PACK_WAIT; end
                    else begin pack_pair<=pack_pair+4; pack_read_pair<=pack_read_pair+4; end
                end
                PACK_WAIT: if({11'b0,pack_y}+1<tile_h && !write_ready[!pack_bank]) begin
                    pack_y<=pack_y+1'b1; pack_bank<=!pack_bank;
                    pack_read_pair<=0; pack_state<=PACK_FIRST;
                end
                default: pack_state<=PACK_IDLE;
            endcase
        end
    end
    // Four independent 32-bit lanes infer synchronous dual-port RAM, instead
    // of a wide register mux. Fetch the next beat as the current beat transfers;
    // hold the output under AXI backpressure. Address setup overlaps AW/PLAN.
    genvar packed_lane;
    generate for(packed_lane=0;packed_lane<4;packed_lane=packed_lane+1) begin: packed_rows
        reg [31:0] words [0:2*TILE/8-1];
        always @(posedge clk) begin
            if(pack_state==PACK_FEED &&
                state!=IDLE && state!=FINISH && state!=WRITE_START)
                words[{pack_bank,pack_pair[SHIFT-2:2]}]<=tile_bank_q[packed_lane*32+:32];
            if(state!=WRITE_W || m_axi_wready)
                write_row_q[packed_lane*32+:32]<=words[{write_bank,write_read}];
        end
    end endgenerate
    always @(posedge clk or negedge rst_n) begin
        if(!rst_n) begin
            pair_valid<=0; source_pair<=0; pair_mask<=0; pair_address<=0; pair_cycles<=0;
            pair_stage_valid<=0; pair_src_q<=0; pair_dst_q<=0;
            pair_stage_address<=0; pair_stage_bypass<=0; pair_stage_blend<=0;
            pair_write_valid<=0; pair_write_address<=0; pair_bypass<=0; pair_blend<=0;
        end
        else begin
            pair_valid<=state==DRAW;
            pair_stage_valid<=pair_valid && !(keep0 && keep1) && state!=IDLE && state!=FINISH;
            pair_write_valid<=pair_stage_valid && state!=IDLE && state!=FINISH;
            if(pair_stage_valid) begin
                pair_write_address<=pair_stage_address;
                pair_bypass<=pair_stage_bypass;
                pair_blend<=pair_stage_blend;
            end
            if(pair_valid) begin
                pair_src_q<=pair_source; pair_dst_q<=tile_q;
                pair_stage_address<=pair_address;
                pair_stage_bypass<={keep1 ? tile_q[31:16] : pair_source[31:16],
                              keep0 ? tile_q[15:0] : pair_source[15:0]};
                pair_stage_blend<={mode[1] && !keep1,mode[1] && !keep0};
            end
            if(invalidate_cache) pair_cycles<=0;
            else if(state==DRAW) pair_cycles<=pair_cycles+1'b1;
            if(state==DRAW) begin
                pair_address<={row_y,draw_pair}; source_pair<=draw_pair[1:0];
                pair_mask[0]<=({draw_pair,1'b0}>=left_local && {draw_pair,1'b0}<right_local);
                pair_mask[1]<=({draw_pair,1'b1}>=left_local && {draw_pair,1'b1}<right_local);
            end
        end
    end

    wire cache_ready, cache_response, cache_last, cache_error, cache_idle, cache_fault;
    wire [127:0] cache_data;
    wire [27:0] cache_araddr;
    wire [7:0] cache_arlen;
    wire cache_arvalid, cache_arready, cache_rready;
    reg [1:0] read_bus_state;
    reg cache_owner;
    wire raw_arready=m_axi_arready && read_bus_state==1 && !cache_owner;
    wire raw_rvalid=m_axi_rvalid && read_bus_state==2 && !cache_owner;
    assign cache_arready=m_axi_arready && read_bus_state==1 && cache_owner;
    // Ownership is already registered after selecting a valid requester.
    // Hold that request through its handshake without decoding the large
    // scene FSM again on the shared-bus arbitration path.
    assign m_axi_arvalid=read_bus_state==1;
    assign m_axi_arid=cache_owner ? 4'd3 : 4'd2;
    assign m_axi_araddr=cache_owner ? cache_araddr : read_address;
    assign m_axi_arlen=cache_owner ? cache_arlen : 8'd0;
    assign m_axi_arsize=4; assign m_axi_arburst=1;
    // Raw reads are single beats and have a dedicated result register. They
    // can always drain, including when a concurrent write error ends a scene.
    assign m_axi_rready=read_bus_state==2 && (!cache_owner || cache_rready);
    always @(posedge clk or negedge rst_n) begin
        if(!rst_n) begin read_bus_state<=0; cache_owner<=0; end
        else case(read_bus_state)
            0: if(state==RD_AR || cache_arvalid) begin
                cache_owner<=state!=RD_AR; read_bus_state<=1;
            end
            1: if(m_axi_arvalid && m_axi_arready) read_bus_state<=2;
            2: if(m_axi_rvalid && m_axi_rready && m_axi_rlast) read_bus_state<=0;
            default: read_bus_state<=0;
        endcase
    end
    reg row_loading, row_wait, load_bank, draw_bank;
    reg [1:0] row_ready, row_visible;
    reg row_first_beat;
    wire [7:0] fetch_visible;
    reg [SHIFT-1:0] load_y;
    wire start_rows=state==ROW_BEGIN;
    wire row_request=row_loading && !row_wait && !row_ready[load_bank] && state!=FINISH;
    wire row_response=row_wait && cache_response;
    wire last_pair=({2'b0,draw_pair}+1)*2>=right_local;
    wire more_rows={1'b0,row_y}+1<bottom_local;
    wire row_consumed=(state==DRAW && last_pair) ||
        (state==ROW_FETCH && row_ready[draw_bank] && !row_visible[draw_bank]);
    task advance_draw_row;
        begin
            if(!more_rows) state<=DRAIN;
            else begin
                row_y<=row_y+1'b1; draw_pair<=left_local[SHIFT-1:1];
                state<=row_ready[!draw_bank] && row_visible[!draw_bank] ? DRAW : ROW_FETCH;
            end
        end
    endtask
    wire [31:0] row_last_address=row_limit-32'd1;
    wire [2:0] fetch_len=(fetch_address[31:7]==row_last_address[31:7] ?
        row_last_address[6:4] : 3'd7)-fetch_address[6:4];
    texture_cache cache (
        .clk(clk),.rst_n(rst_n),.invalidate(invalidate_cache),.clear_fault(cmd_valid),
        .enable(cache_enable),.prefetch_enable(prefetch_enable),
        .prefetch_block(prefetch_block),.lock_base(cache_lock_base),.lock_limit(cache_lock_limit),
        .prefetch_budget(prefetch_budget),
        .req_valid(row_request),.req_ready(cache_ready),.req_len(fetch_len),
        .req_addr(fetch_address[27:0]),.req_limit(asset_limit),
        .req_asset(asset_id),.req_version(asset_version),.req_format(mode),
        .response_valid(cache_response),.response_data(cache_data),.response_error(cache_error),.response_last(cache_last),
        .idle(cache_idle),.fault(cache_fault),.araddr(cache_araddr),.arlen(cache_arlen),
        .arvalid(cache_arvalid),.arready(cache_arready),
        .rdata(m_axi_rdata),.rresp(m_axi_rresp),.rid(m_axi_rid),
        .rvalid(m_axi_rvalid && read_bus_state==2 && cache_owner),.rlast(m_axi_rlast),.rready(cache_rready),
        .requests(cache_requests),.hits(cache_hits),.misses(cache_misses),.replacements(cache_replacements),
        .prefetches(cache_prefetches),.useful(cache_useful),.source_bytes(cache_bytes)
    );
    assign m_axi_awid=2; assign m_axi_awaddr=write_burst_address;
    assign m_axi_awlen=write_beats-1'b1; assign m_axi_awsize=4; assign m_axi_awburst=1;
    assign m_axi_awvalid=state==WRITE_AW;
    assign m_axi_wdata=empty_tile ? {8{background}} : write_row_q;
    genvar write_lane;
    generate for(write_lane=0;write_lane<16;write_lane=write_lane+1) begin: row_mask
        assign m_axi_wstrb[write_lane]=write_send*8+(write_lane/2)<tile_w;
    end endgenerate
    assign m_axi_wlast=write_left==1; assign m_axi_wvalid=state==WRITE_W;
    assign m_axi_bready=write_pending!=0;

    // The loader fills the other row while DRAW consumes the current one.
    // Release after the final synchronous source read. Its data/address are
    // already in the pixel pipeline; the next row touches distinct tile words.
    // Only an object boundary drains writes before another object can blend.
    always @(posedge clk or negedge rst_n) begin
        if(!rst_n) begin
            row_loading<=0; row_wait<=0; load_bank<=0; draw_bank<=0;
            row_ready<=0; row_visible<=0; row_first_beat<=1;
            load_y<=0; row_first<=0; row_limit<=0; fetch_address<=0;
        end else if(start_rows) begin
            row_loading<=1; row_wait<=0; load_bank<=0; draw_bank<=0; row_ready<=0;
            row_visible<=0; row_first_beat<=1;
            load_y<=clip_top-$signed({2'b0,ty});
            row_first<=first_pixel_address; row_limit<=end_pixel_address;
            fetch_address<=first_pixel_address&32'hfffffff0;
        end else begin
            if(row_consumed) begin
                row_ready[draw_bank]<=0;
                if(more_rows) draw_bank<=~draw_bank;
            end
            if(row_request && cache_ready) row_wait<=1;
            if(row_response) begin
                if(cache_last) row_wait<=0;
                row_visible[load_bank]<=(row_first_beat ? 1'b0 : row_visible[load_bank]) | (|fetch_visible);
                row_first_beat<=fetch_address+16>=row_limit;
                if(cache_error) row_loading<=0;
                else if(fetch_address+16<row_limit) fetch_address<=fetch_address+16;
                else begin
                    row_ready[load_bank]<=1;
                    if({1'b0,load_y}+1>=bottom_local) row_loading<=0;
                    else begin
                        load_y<=load_y+1'b1; load_bank<=~load_bank;
                        row_first<=row_first+asset_stride; row_limit<=row_limit+asset_stride;
                        fetch_address<=(row_first+asset_stride)&32'hfffffff0;
                    end
                end
            end
        end
    end
    // The first aligned fetch begins at most seven pixels before left_local;
    // subsequent fetches stop at right_local. Keep that signed local range
    // [-7, TILE-1], rather than eight full-width dynamic partial writes.
    wire signed [SHIFT+1:0] fetch_local=((fetch_address-row_first)>>1)+left_local;
    // Read alongside tile RAM so both operands reach the blend stage together.
    assign pixel_read_enable=state==DRAW;
    assign pixel_read_address={draw_bank,draw_pair[SHIFT-2:2]};
    genvar row_bank;
    generate for(row_bank=0;row_bank<8;row_bank=row_bank+1) begin: source_banks
        wire [2:0] source_lane=row_bank-fetch_local[2:0];
        wire signed [SHIFT+1:0] destination=fetch_local+$signed({1'b0,source_lane});
        assign fetch_visible[row_bank]=destination>=$signed({1'b0,left_local}) &&
            destination<$signed({1'b0,right_local}) && (!mode[0] || cache_data[source_lane*16+:16]!=key);
        assign pixel_write_enable[row_bank]=row_response && !cache_error &&
            destination>=$signed({1'b0,left_local}) && destination<$signed({1'b0,right_local});
        assign pixel_write_address[row_bank*4+:4]={load_bank,destination[SHIFT-1:3]};
        assign pixel_write_data[row_bank*16+:16]=cache_data[source_lane*16+:16];
    end endgenerate
    always @(posedge clk or negedge rst_n) begin
        if(!rst_n) begin
            state<=IDLE; done<=0; result<=0; tiled<=0; preserve<=0; empty_tile<=0;
            dst<=0; stride<=0; dw<=0; dh<=0; assets<=0; asset_count<=0; instances<=0; instance_count<=0;
            headers<=0; refs<=0; ref_count<=0; base<=0; limit<=0; sbase<=0; slimit<=0; background<=0;
            tile_index<=0; instance_index<=0; ref_cursor<=0; refs_left<=0;
            previous_index<=0; previous_order<=0; order_valid<=0; ref_valid<=0;
            ix<=0; iy<=0; asset_id<=0; aw<=0; ah<=0; key<=0; asset_address<=0; asset_stride<=0;
            asset_version<=0; asset_limit<=0; mode<=0; instance_alpha<=0; instance_flags<=0;
            alpha_default<=0; alpha<=0; bad_asset<=0; tx<=0; ty<=0; first_tx<=0; last_tx<=0; last_ty<=0;
            clear_index<=0; io_y<=0; row_y<=0; io_block<=0; io_pair<=0; draw_pair<=0;
            left_local<=0; right_local<=0; bottom_local<=0;
            read_address<=0; read_data<=0; write_send<=0; write_left<=0; write_beats<=0; write_bank<=0;
            write_row_address<=0; write_burst_address<=0;
            write_pending<=0; write_failed<=0;
            raw_bad<=0; read_return<=0;
            columns<=0; rows<=0; dst_span<=0; asset_span<=0; last_surface_row<=0; last_instance<=0; instance_last<=0;
            dst_end<=0; asset_end<=0; header_bytes<=0;
            ref_line_valid<=0; ref_line_address<=0; ref_line_data<=0;
            descriptor_valid<=0; descriptor_hit<=0;
            descriptor_first<=0; descriptor_second<=0; descriptor_tail<=0;
        end else begin
            done<=0;
            case({write_accepted,write_responded})
                2'b10: write_pending<=write_pending+1'b1;
                2'b01: write_pending<=write_pending-1'b1;
                default: ;
            endcase
            if(bad_write) write_failed<=1;
            if(invalidate_cache) begin ref_line_valid<=0; descriptor_valid<=0; end
            // Complete any asserted AW and its W payload before stopping.
            // No new tile starts until all responses from this tile drain.
            if((write_failed || bad_write) && state!=IDLE && state!=FINISH &&
               state!=WRITE_AW && state!=WRITE_W) finish(`ENGINE_RESULT_AXI_ERROR);
            else if(row_response && cache_error) finish(`ENGINE_RESULT_AXI_ERROR);
            else case(state)
                IDLE: if(cmd_valid) begin
                    write_pending<=0; write_failed<=0;
                    empty_tile<=0;
                    tiled<=cmd_op==`ENGINE_OP_TILED; dst<=cmd_dst; stride<=cmd_dst_stride;
                    preserve<=cmd_scene_flags[0];
                    dw<=cmd_dst_surface_width; dh<=cmd_dst_surface_height; background<=cmd_color;
                    last_surface_row<=cmd_dst_surface_height[15:0]-16'd1;
                    assets<=cmd_assets; asset_count<=cmd_asset_count; instances<=cmd_instances;
                    instance_count<=cmd_instance_count; headers<=cmd_tile_headers; refs<=cmd_tile_refs; ref_count<=cmd_ref_count;
                    base<=window_base; limit<=window_limit; sbase<=src_window_base; slimit<=src_window_limit;
                    result<=0; tx<=0; ty<=0; tile_index<=0; instance_index<=0; order_valid<=0; ref_valid<=0;
                    ref_line_valid<=0; descriptor_valid<=0;
                    state<=GEOMETRY;
                end
                // Validate dimensions before narrowing the multiplication operands.
                // Register each arithmetic stage instead of combining geometry,
                // address bounds and descriptor validation in one core cycle.
                GEOMETRY: begin
                    // These derived values are only consumed after validation.
                    // Their clock enables depend on the state, not all range
                    // comparisons. Invalid commands still finish here unchanged.
                    columns<=(dw+TILE-1)>>SHIFT; rows<=(dh+TILE-1)>>SHIFT;
                    dst_span<=last_surface_row*stride;
                    ref_bytes<=({32'b0,ref_count}*4+15)&64'hfffffffffffffff0;
                    if(dw==0 || dh==0 || dw>65535 || dh>65535 || |dst[3:0] || |stride[3:0] || stride<dw*2 ||
                       base>=limit || limit>32'h10000000 || dst<base ||
                       sbase>=slimit || slimit>32'h10000000 || asset_count>65536)
                        finish(`ENGINE_RESULT_BAD_RANGE);
                    else begin
                        state<=RANGE_PREP;
                    end
                end
                RANGE_PREP: begin
                    dst_end<={32'b0,dst}+{16'b0,dst_span}+(({32'b0,dw}*2+15)&64'hfffffffffffffff0);
                    header_bytes<={32'b0,columns}*rows*8;
                    state<=TABLE_SPANS;
                end
                TABLE_SPANS: begin
                    last_instance<=instance_count-1'b1;
                    assets_end<={32'b0,assets}+{32'b0,asset_count}*32;
                    instances_end<={32'b0,instances}+{32'b0,instance_count}*16;
                    headers_end<={32'b0,headers}+((header_bytes+15)&64'hfffffffffffffff0);
                    refs_end<={32'b0,refs}+ref_bytes;
                    state<=TABLE_VALIDATE;
                end
                TABLE_VALIDATE: begin
                    tables_ok[0]<=table_ok(assets,{32'b0,asset_count}*32,assets_end);
                    tables_ok[1]<=table_ok(instances,{32'b0,instance_count}*16,instances_end);
                    tables_ok[2]<=table_ok(headers,header_bytes,headers_end);
                    tables_ok[3]<=table_ok(refs,{32'b0,ref_count}*4,refs_end);
                    state<=CHECK;
                end
                CHECK: begin
                    if(dst_end>limit) finish(`ENGINE_RESULT_BAD_RANGE);
                    else if(!tables_ok[0] || !tables_ok[1] || (tiled && (!tables_ok[2] || !tables_ok[3])))
                        finish(`ENGINE_RESULT_BAD_DESCRIPTOR);
                    else if(tiled) state<=TILE_BEGIN;
                    else if(instance_count==0) finish(0);
                    else state<=INSTANCE;
                end
                TILE_BEGIN: begin clear_index<=0; order_valid<=0; ref_valid<=0; empty_tile<=0; state<=preserve ? BOUNDS : HEADER; end
                CLEAR: if(clear_index==TILE_WORDS-4) state<=REF; else clear_index<=clear_index+4;
                HEADER: read_beat(headers+tile_index*8,HEADER_GOT);
                HEADER_GOT: begin
                    if({32'b0,header_pair[31:0]}+{32'b0,header_pair[63:32]}>ref_count)
                        finish(`ENGINE_RESULT_BAD_DESCRIPTOR);
                    else begin
                        ref_cursor<=header_pair[31:0]; refs_left<=header_pair[63:32];
                        // An empty tile needs only its background. Bypass the
                        // tile-RAM clear and row packer, retaining edge masks.
                        if(header_pair[63:32]==0) begin empty_tile<=!preserve; state<=WRITE_START; end
                        else state<=preserve ? REF : CLEAR;
                    end
                end
                REF: if(ref_line_valid && ref_line_address==(ref_address[27:0]&28'hffffff0)) begin
                    read_data<=ref_line_data; state<=REF_GOT;
                end else read_beat(ref_address,REF_GOT);
                REF_GOT: begin
                    if(reference_value>=instance_count || (ref_valid && reference_value<=previous_index))
                        finish(`ENGINE_RESULT_BAD_DESCRIPTOR);
                    else begin
                        instance_index<=reference_value; previous_index<=reference_value; ref_valid<=1; state<=INSTANCE;
                    end
                end
                INSTANCE: begin
                    instance_last<=instance_index>=last_instance;
                    read_beat(instances+instance_index*16,INSTANCE_GOT);
                end
                INSTANCE_GOT: begin
                    if(read_data[47:32]>=asset_count || |read_data[63:57] ||
                       (order_valid && read_data[95:64]<previous_order)) finish(`ENGINE_RESULT_BAD_DESCRIPTOR);
                    else begin
                        ix<={{2{read_data[15]}},read_data[15:0]}; iy<={{2{read_data[31]}},read_data[31:16]};
                        asset_id<=read_data[47:32]; instance_alpha<=read_data[55:48]; instance_flags<=read_data[63:56];
                        previous_order<=read_data[95:64]; order_valid<=1; state<=ASSET0;
                    end
                end
                ASSET0: state<=ASSET_PROBE;
                ASSET_PROBE: if(descriptor_valid[asset_id[4:0]] && descriptor_q[271:256]==asset_id) begin
                    read_data<=descriptor_q[127:0]; descriptor_tail<=descriptor_q[255:128];
                    descriptor_hit<=1; state<=ASSET0_GOT;
                end else begin
                    descriptor_hit<=0; read_beat(assets+{16'b0,asset_id}*32,ASSET0_GOT);
                end
                ASSET0_GOT: begin
                    descriptor_first<=read_data;
                    asset_address<=read_data[31:0]; asset_stride<=read_data[63:32]; aw<=read_data[79:64]; ah<=read_data[95:80];
                    key<=read_data[111:96]; mode<=read_data[113:112]; alpha_default<=read_data[127:120];
                    bad_asset<=|read_data[119:114]; state<=ASSET1;
                end
                ASSET1: begin
                    asset_span<=ah*asset_stride;
                    if(descriptor_hit) begin read_data<=descriptor_tail; state<=ASSET1_GOT; end
                    else read_beat(assets+{16'b0,asset_id}*32+16,ASSET1_GOT);
                end
                ASSET1_GOT: begin
                    descriptor_second<=read_data;
                    asset_end<={32'b0,asset_address}+(({16'b0,asset_span}+127)&64'hffffffffffffff80);
                    asset_version<=read_data[31:0]; bad_asset<=bad_asset || |read_data[127:32]; state<=ASSET_VALIDATE;
                end
                ASSET_VALIDATE: state<=ASSET_CHECK;
                ASSET_CHECK: begin
                    if(!descriptor_ok_q)
                        finish(`ENGINE_RESULT_BAD_DESCRIPTOR);
                    else begin
                        if(!descriptor_hit) descriptor_valid[asset_id[4:0]]<=1;
                        alpha<=instance_flags[0] ? instance_alpha : alpha_default;
                        asset_limit<=asset_end[31:0];
                        if(whole_right<=whole_left || whole_bottom<=whole_top ||
                           (mode[1] && (instance_flags[0] ? instance_alpha : alpha_default)==0))
                            state<=tiled ? NEXT_REF : NEXT_INSTANCE;
                        else if(tiled) state<=CLIP_TILE;
                        else begin
                            tx<={whole_left[15:SHIFT],{SHIFT{1'b0}}}; first_tx<={whole_left[15:SHIFT],{SHIFT{1'b0}}}; ty<={whole_top[15:SHIFT],{SHIFT{1'b0}}};
                            last_tx<=(whole_right-1)&~(TILE-1); last_ty<=(whole_bottom-1)&~(TILE-1);
                            state<=BOUNDS;
                        end
                    end
                end
                BOUNDS: begin io_y<=0; io_block<=0; state<=LOAD_START; end
                LOAD_START: read_beat(io_address,LOAD_GOT);
                LOAD_GOT: begin io_pair<=0; state<=LOAD_UNPACK; end
                LOAD_UNPACK: begin
                    if(io_pair!=3) io_pair<=io_pair+1'b1;
                    else if(({14'b0,io_block}+1)*8<tile_w) begin io_block<=io_block+1'b1; state<=LOAD_START; end
                    else if({11'b0,io_y}+1<tile_h) begin io_block<=0; io_y<=io_y+1'b1; state<=LOAD_START; end
                    else state<=tiled ? HEADER : CLIP_TILE;
                end
                CLIP_TILE: state<=DRAW_SETUP;
                DRAW_SETUP: begin
                    if(clip_right<=clip_left || clip_bottom<=clip_top || (mode[1] && alpha==0)) state<=tiled ? NEXT_REF : WRITE_START;
                    else begin
                        left_local<=clip_left-$signed({2'b0,tx}); right_local<=clip_right-$signed({2'b0,tx});
                        bottom_local<=clip_bottom-$signed({2'b0,ty}); row_y<=clip_top-$signed({2'b0,ty});
                        state<=ROW_MULTIPLY;
                    end
                end
                ROW_MULTIPLY: state<=ROW_BASE;
                ROW_BASE: state<=ROW_BEGIN;
                ROW_BEGIN: state<=ROW_FETCH;
                ROW_FETCH: if(row_ready[draw_bank]) begin
                    draw_pair<=left_local[SHIFT-1:1];
                    if(row_visible[draw_bank]) state<=DRAW;
                    else advance_draw_row();
                end
                DRAW: if(last_pair) advance_draw_row(); else draw_pair<=draw_pair+1'b1;
                // The final normalized write lands on this transition.
                DRAIN: if(!pair_valid && !pair_stage_valid && !pair_write_valid) state<=tiled ? NEXT_REF : WRITE_START;
                NEXT_REF: begin
                    ref_cursor<=ref_cursor+1; refs_left<=refs_left-1;
                    state<=refs_left==1 ? WRITE_START : REF;
                end
                // Multiply once per tile, then advance rows by stride. Register
                // the burst address before shared AXI validates and accepts it.
                WRITE_START: begin
                    io_y<=0; write_send<=0; write_bank<=0;
                    write_row_address<=ty*stride; state<=WRITE_BASE;
                end
                WRITE_BASE: begin
                    write_row_address<=dst+write_row_address+{15'b0,tx,1'b0}; state<=WRITE_READ;
                end
                WRITE_READ: if(empty_tile || write_ready[write_bank]) state<=WRITE_PLAN;
                WRITE_PLAN: if(write_pending<4) begin
                    write_burst_address<=write_address[27:0];
                    write_left<=next_write_beats[SHIFT-3:0]; write_beats<=next_write_beats[SHIFT-3:0];
                    state<=WRITE_AW;
                end
                WRITE_AW: if(m_axi_awready) state<=WRITE_W;
                WRITE_W: if(m_axi_wready) begin
                    if(write_left==1) state<=WRITE_NEXT;
                    else begin write_left<=write_left-1'b1; write_send<=write_send+1'b1; end
                end
                WRITE_NEXT: begin
                    if({1'b0,write_send}+1<row_blocks) begin write_send<=write_send+1'b1; state<=WRITE_PLAN; end
                    else if({11'b0,io_y}+1<tile_h) begin
                        io_y<=io_y+1'b1; write_send<=0; write_bank<=!write_bank; state<=WRITE_READ;
                        write_row_address<=write_row_address+stride;
                    end
                    else state<=ADVANCE_TILE;
                end
                ADVANCE_TILE: if(write_pending==0) begin
                    if(tiled) begin
                        tile_index<=tile_index+1;
                        if({1'b0,tx}+TILE<dw) begin tx<=tx+TILE; state<=TILE_BEGIN; end
                        else if({1'b0,ty}+TILE<dh) begin tx<=0; ty<=ty+TILE; state<=TILE_BEGIN; end
                        else finish(0);
                    end else begin
                        if(tx<last_tx) begin tx<=tx+TILE; state<=BOUNDS; end
                        else if(ty<last_ty) begin tx<=first_tx; ty<=ty+TILE; state<=BOUNDS; end
                        else state<=NEXT_INSTANCE;
                    end
                end
                NEXT_INSTANCE: if(instance_last) finish(0);
                else begin instance_index<=instance_index+1; state<=INSTANCE; end
                FINISH: if(cache_idle && read_bus_state==0 && write_pending==0) begin
                    if(cache_fault || write_failed) result<=`ENGINE_RESULT_AXI_ERROR;
                    done<=1; state<=IDLE;
                end
                RD_AR: if(raw_arready) state<=RD_R;
                RD_R: if(raw_rvalid) begin
                    raw_bad<=raw_bad || m_axi_rresp!=0 || m_axi_rid!=2 || !m_axi_rlast;
                    if(m_axi_rlast) begin
                        if(raw_bad || m_axi_rresp!=0 || m_axi_rid!=2) finish(`ENGINE_RESULT_AXI_ERROR);
                        else begin
                            read_data<=m_axi_rdata; state<=read_return;
                            if(read_return==REF_GOT) begin
                                ref_line_data<=m_axi_rdata; ref_line_address<=read_address; ref_line_valid<=1;
                            end
                        end
                    end
                end
                default: finish(`ENGINE_RESULT_BAD_OP);
            endcase
        end
    end
endmodule
`default_nettype wire
