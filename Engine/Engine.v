`default_nettype none
`include "engine_regs.vh"

// 加速器模块顶层；APB3控制与AXI4读写主口，不是带管脚约束的整板顶层。
module Engine (
    input wire clk, input wire rst_n,
    input wire display_pressure,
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
    input wire m_axi_bvalid, output wire m_axi_bready,
    // 帧发布控制使用同一完成状态，不能只根据最后一个W拍发布。
    output wire render_busy,
    output wire [31:0] render_completed, render_result
);

    reg [31:0] op, src, dst, width, height, src_stride, dst_stride, color, key, alpha, use_key, window_base, window_limit, src_window_base, src_window_limit, dst_surface_width, dst_surface_height, src_surface_width, src_surface_height, dst_x, dst_y, src_x, src_y, assets, asset_count, instances, instance_count, tile_headers, tile_refs, ref_count, scene_flags;
    reg [31:0] accepted, completed, last_result, error_token, error_result;
    reg [1:0] cache_control;
    reg [31:0] cache_lock_base, cache_lock_limit;
    reg [15:0] prefetch_budget;
    // Eight complete commands, stored as 31 words each. A 992-bit by 8
    // memory wastes almost all of each physical RAM block's depth.
    reg [31:0] queue [0:255];
    reg enqueueing, fetch_active, fetch_valid;
    reg [4:0] enqueue_word, fetch_word, fetch_tag;
    reg [31:0] queue_q;
    reg [991:0] command;
    reg command_loaded;
    reg [2:0] head, tail;
    reg [3:0] count;
    reg active;
    wire busy = count != 0;
    wire full = count == 8;
    wire transfer = psel && penable;
    reg access_error;
    wire submit_request = transfer && pwrite && paddr == `ENGINE_REG_SUBMIT && !access_error;
    wire submit = submit_request && pready;
    wire clear_error = transfer && pwrite && paddr == `ENGINE_REG_ERROR_CLEAR && !access_error;
    wire invalidate_cache = transfer && pwrite && !access_error &&
        ((paddr == `ENGINE_REG_CACHE_CONTROL && pwdata[2]) ||
         paddr == `ENGINE_REG_CACHE_LOCK_BASE || paddr == `ENGINE_REG_CACHE_LOCK_LIMIT);
    wire fetch = busy && !active && !command_loaded && !fetch_active && !fetch_valid;
    wire launch = busy && !active && command_loaded;
    wire worker_done;
    wire [31:0] worker_result;
    wire [31:0] cache_requests, cache_hits, cache_misses, cache_replacements, cache_prefetches, cache_useful, cache_bytes, pair_cycles;
    // Hold the APB submission until the immutable snapshot is fully stored.
    // The submitting master holds address/data; no later parameter write can
    // change the snapshot while it is being serialized.
    assign pready = !submit_request || (enqueueing && enqueue_word==30);
    assign pslverr = transfer && access_error;
    assign render_busy = busy;
    assign render_completed = completed;
    assign render_result = error_result;

    wire [31:0] q_op = command[0 +: 32];
    wire [31:0] q_src = command[32 +: 32];
    wire [31:0] q_dst = command[64 +: 32];
    wire [31:0] q_width = command[96 +: 32];
    wire [31:0] q_height = command[128 +: 32];
    wire [31:0] q_src_stride = command[160 +: 32];
    wire [31:0] q_dst_stride = command[192 +: 32];
    wire [31:0] q_color = command[224 +: 32];
    wire [31:0] q_key = command[256 +: 32];
    wire [31:0] q_alpha = command[288 +: 32];
    wire [31:0] q_use_key = command[320 +: 32];
    wire [31:0] q_window_base = command[352 +: 32];
    wire [31:0] q_window_limit = command[384 +: 32];
    wire [31:0] q_src_window_base = command[416 +: 32];
    wire [31:0] q_src_window_limit = command[448 +: 32];
    wire [31:0] q_dst_surface_width = command[480 +: 32];
    wire [31:0] q_dst_surface_height = command[512 +: 32];
    wire [31:0] q_src_surface_width = command[544 +: 32];
    wire [31:0] q_src_surface_height = command[576 +: 32];
    wire [31:0] q_dst_x = command[608 +: 32];
    wire [31:0] q_dst_y = command[640 +: 32];
    wire [31:0] q_src_x = command[672 +: 32];
    wire [31:0] q_src_y = command[704 +: 32];
    wire [31:0] q_assets = command[736 +: 32];
    wire [31:0] q_asset_count = command[768 +: 32];
    wire [31:0] q_instances = command[800 +: 32];
    wire [31:0] q_instance_count = command[832 +: 32];
    wire [31:0] q_tile_headers = command[864 +: 32];
    wire [31:0] q_tile_refs = command[896 +: 32];
    wire [31:0] q_ref_count = command[928 +: 32];
    wire [31:0] q_scene_flags = command[960 +: 32];
    wire next_scene = q_op == `ENGINE_OP_BATCH || q_op == `ENGINE_OP_TILED;
    // The accepted command owns the AXI mux until its worker completes.
    // Decode the queue output only at launch, outside the DDR handshake path.
    reg scene;
    always @* begin
        prdata=0; access_error=0;
        case(paddr)
            `ENGINE_REG_ID: prdata=`ENGINE_ID_VALUE;
            `ENGINE_REG_VERSION: prdata=`ENGINE_VERSION_VALUE;
            `ENGINE_REG_CAPS: prdata=4095;
            `ENGINE_REG_TILE_SIZE: prdata=`ENGINE_LAYOUT_TILE_SIZE;
            `ENGINE_REG_STATUS: prdata={30'b0,full,busy};
            `ENGINE_REG_ACCEPTED: prdata=accepted;
            `ENGINE_REG_COMPLETED: prdata=completed;
            `ENGINE_REG_RESULT: prdata=last_result;
            `ENGINE_REG_ERROR_TOKEN: prdata=error_token;
            `ENGINE_REG_ERROR_RESULT: prdata=error_result;
            `ENGINE_REG_ERROR_CLEAR: prdata=0;
            `ENGINE_REG_SUBMIT: prdata=0;
            `ENGINE_REG_QUEUE_LEVEL: prdata={28'b0,count};
            `ENGINE_REG_CACHE_CONTROL: prdata={30'b0,cache_control};
            `ENGINE_REG_CACHE_LOCK_BASE: prdata=cache_lock_base;
            `ENGINE_REG_CACHE_LOCK_LIMIT: prdata=cache_lock_limit;
            `ENGINE_REG_PREFETCH_BUDGET: prdata={16'b0,prefetch_budget};
            `ENGINE_REG_OP: prdata=op;
            `ENGINE_REG_SRC: prdata=src;
            `ENGINE_REG_DST: prdata=dst;
            `ENGINE_REG_WIDTH: prdata=width;
            `ENGINE_REG_HEIGHT: prdata=height;
            `ENGINE_REG_SRC_STRIDE: prdata=src_stride;
            `ENGINE_REG_DST_STRIDE: prdata=dst_stride;
            `ENGINE_REG_COLOR: prdata=color;
            `ENGINE_REG_KEY: prdata=key;
            `ENGINE_REG_ALPHA: prdata=alpha;
            `ENGINE_REG_FLAGS: prdata=use_key;
            `ENGINE_REG_WINDOW_BASE: prdata=window_base;
            `ENGINE_REG_WINDOW_LIMIT: prdata=window_limit;
            `ENGINE_REG_SRC_WINDOW_BASE: prdata=src_window_base;
            `ENGINE_REG_SRC_WINDOW_LIMIT: prdata=src_window_limit;
            `ENGINE_REG_DST_SURFACE_WIDTH: prdata=dst_surface_width;
            `ENGINE_REG_DST_SURFACE_HEIGHT: prdata=dst_surface_height;
            `ENGINE_REG_SRC_SURFACE_WIDTH: prdata=src_surface_width;
            `ENGINE_REG_SRC_SURFACE_HEIGHT: prdata=src_surface_height;
            `ENGINE_REG_DST_X: prdata=dst_x;
            `ENGINE_REG_DST_Y: prdata=dst_y;
            `ENGINE_REG_SRC_X: prdata=src_x;
            `ENGINE_REG_SRC_Y: prdata=src_y;
            `ENGINE_REG_ASSETS: prdata=assets;
            `ENGINE_REG_ASSET_COUNT: prdata=asset_count;
            `ENGINE_REG_INSTANCES: prdata=instances;
            `ENGINE_REG_INSTANCE_COUNT: prdata=instance_count;
            `ENGINE_REG_TILE_HEADERS: prdata=tile_headers;
            `ENGINE_REG_TILE_REFS: prdata=tile_refs;
            `ENGINE_REG_REF_COUNT: prdata=ref_count;
            `ENGINE_REG_SCENE_FLAGS: prdata=scene_flags;
            `ENGINE_REG_CACHE_REQUESTS: prdata=cache_requests;
            `ENGINE_REG_CACHE_HITS: prdata=cache_hits;
            `ENGINE_REG_CACHE_MISSES: prdata=cache_misses;
            `ENGINE_REG_CACHE_REPLACEMENTS: prdata=cache_replacements;
            `ENGINE_REG_CACHE_PREFETCHES: prdata=cache_prefetches;
            `ENGINE_REG_CACHE_USEFUL: prdata=cache_useful;
            `ENGINE_REG_CACHE_BYTES: prdata=cache_bytes;
            `ENGINE_REG_PAIR_CYCLES: prdata=pair_cycles;
            default: access_error=1;
        endcase
        if(pwrite) case(paddr)
            `ENGINE_REG_OP: access_error=0;
            `ENGINE_REG_SRC: access_error=0;
            `ENGINE_REG_DST: access_error=0;
            `ENGINE_REG_WIDTH: access_error=0;
            `ENGINE_REG_HEIGHT: access_error=0;
            `ENGINE_REG_SRC_STRIDE: access_error=0;
            `ENGINE_REG_DST_STRIDE: access_error=0;
            `ENGINE_REG_COLOR: access_error=|pwdata[31:16];
            `ENGINE_REG_KEY: access_error=|pwdata[31:16];
            `ENGINE_REG_ALPHA: access_error=|pwdata[31:8];
            `ENGINE_REG_FLAGS: access_error=|pwdata[31:1];
            `ENGINE_REG_WINDOW_BASE: access_error=busy;
            `ENGINE_REG_WINDOW_LIMIT: access_error=busy;
            `ENGINE_REG_SRC_WINDOW_BASE: access_error=busy;
            `ENGINE_REG_SRC_WINDOW_LIMIT: access_error=busy;
            `ENGINE_REG_DST_SURFACE_WIDTH: access_error=0;
            `ENGINE_REG_DST_SURFACE_HEIGHT: access_error=0;
            `ENGINE_REG_SRC_SURFACE_WIDTH: access_error=0;
            `ENGINE_REG_SRC_SURFACE_HEIGHT: access_error=0;
            `ENGINE_REG_DST_X: access_error=0;
            `ENGINE_REG_DST_Y: access_error=0;
            `ENGINE_REG_SRC_X: access_error=0;
            `ENGINE_REG_SRC_Y: access_error=0;
            `ENGINE_REG_ASSETS: access_error=0;
            `ENGINE_REG_ASSET_COUNT: access_error=0;
            `ENGINE_REG_INSTANCES: access_error=0;
            `ENGINE_REG_INSTANCE_COUNT: access_error=0;
            `ENGINE_REG_TILE_HEADERS: access_error=0;
            `ENGINE_REG_TILE_REFS: access_error=0;
            `ENGINE_REG_REF_COUNT: access_error=0;
            `ENGINE_REG_SCENE_FLAGS: access_error=|pwdata[31:1];
            `ENGINE_REG_SUBMIT: access_error=full || pwdata!=1;
            `ENGINE_REG_ERROR_CLEAR: access_error=busy || pwdata!=1;
            `ENGINE_REG_CACHE_CONTROL: access_error=busy || |pwdata[31:3];
            `ENGINE_REG_CACHE_LOCK_BASE, `ENGINE_REG_CACHE_LOCK_LIMIT: access_error=busy || |pwdata[6:0] || pwdata>32'h10000000;
            `ENGINE_REG_PREFETCH_BUDGET: access_error=busy || |pwdata[31:16];
            default: access_error=1;
        endcase
    end
    wire [991:0] snapshot={scene_flags, ref_count, tile_refs, tile_headers, instance_count, instances, asset_count, assets, src_y, src_x, dst_y, dst_x, src_surface_height, src_surface_width, dst_surface_height, dst_surface_width, src_window_limit, src_window_base, window_limit, window_base, use_key, alpha, key, color, dst_stride, src_stride, height, width, dst, src, op};
    // Independent synchronous ports permit enqueue and dequeue to overlap.
    // Slots remain owned through execution; unused word 31 is never read.
    always @(posedge clk) begin
        if(rst_n && enqueueing) queue[{tail,enqueue_word}]<=snapshot[enqueue_word*32+:32];
        if(fetch_active) queue_q<=queue[{head,fetch_word}];
        if(fetch_valid) command[fetch_tag*32+:32]<=queue_q;
    end
    always @(posedge clk or negedge rst_n) begin
        if(!rst_n) begin
            accepted<=0; completed<=0; last_result<=0; error_token<=0; error_result<=0;
            head<=0; tail<=0; count<=0; active<=0; command_loaded<=0; cache_control<=3; scene<=0;
            enqueueing<=0; enqueue_word<=0; fetch_active<=0; fetch_valid<=0; fetch_word<=0; fetch_tag<=0;
            cache_lock_base<=0; cache_lock_limit<=0; prefetch_budget<=64;
            op<=0;
            src<=0;
            dst<=0;
            width<=0;
            height<=0;
            src_stride<=0;
            dst_stride<=0;
            color<=0;
            key<=0;
            alpha<=255;
            use_key<=0;
            window_base<=0;
            window_limit<=0;
            src_window_base<=0;
            src_window_limit<=0;
            dst_surface_width<=0;
            dst_surface_height<=0;
            src_surface_width<=0;
            src_surface_height<=0;
            dst_x<=0;
            dst_y<=0;
            src_x<=0;
            src_y<=0;
            assets<=0;
            asset_count<=0;
            instances<=0;
            instance_count<=0;
            tile_headers<=0;
            tile_refs<=0;
            ref_count<=0; scene_flags<=0;
        end else begin
            case ({submit,worker_done})
                2'b10: count<=count+1'b1;
                2'b01: count<=count-1'b1;
                default: begin end
            endcase
            if(submit_request && !enqueueing) begin enqueueing<=1; enqueue_word<=0; end
            if(enqueueing) begin
                if(enqueue_word==30) enqueueing<=0;
                else enqueue_word<=enqueue_word+1'b1;
            end
            if(fetch) begin fetch_active<=1; fetch_word<=0; end
            fetch_valid<=fetch_active;
            if(fetch_active) begin
                fetch_tag<=fetch_word;
                if(fetch_word==30) fetch_active<=0;
                else fetch_word<=fetch_word+1'b1;
            end
            if(fetch_valid && fetch_tag==30) command_loaded<=1;
            if(launch) begin active<=1; scene<=next_scene; end
            if(worker_done) begin
                active<=0; command_loaded<=0; head<=head+1'b1; completed<=completed+1'b1;
                last_result<=worker_result;
                if(error_result==0 && worker_result!=0) begin
                    error_token<=completed+1'b1; error_result<=worker_result;
                end
            end
            if(clear_error) begin error_result<=0; error_token<=0; end
            if(submit) begin
                accepted<=accepted+1'b1; tail<=tail+1'b1;

            end
            if(transfer && pready && pwrite && !access_error) case(paddr)
                `ENGINE_REG_OP: op<=pwdata;
                `ENGINE_REG_SRC: src<=pwdata;
                `ENGINE_REG_DST: dst<=pwdata;
                `ENGINE_REG_WIDTH: width<=pwdata;
                `ENGINE_REG_HEIGHT: height<=pwdata;
                `ENGINE_REG_SRC_STRIDE: src_stride<=pwdata;
                `ENGINE_REG_DST_STRIDE: dst_stride<=pwdata;
                `ENGINE_REG_COLOR: color<=pwdata;
                `ENGINE_REG_KEY: key<=pwdata;
                `ENGINE_REG_ALPHA: alpha<=pwdata;
                `ENGINE_REG_FLAGS: use_key<=pwdata;
                `ENGINE_REG_WINDOW_BASE: window_base<=pwdata;
                `ENGINE_REG_WINDOW_LIMIT: window_limit<=pwdata;
                `ENGINE_REG_SRC_WINDOW_BASE: src_window_base<=pwdata;
                `ENGINE_REG_SRC_WINDOW_LIMIT: src_window_limit<=pwdata;
                `ENGINE_REG_DST_SURFACE_WIDTH: dst_surface_width<=pwdata;
                `ENGINE_REG_DST_SURFACE_HEIGHT: dst_surface_height<=pwdata;
                `ENGINE_REG_SRC_SURFACE_WIDTH: src_surface_width<=pwdata;
                `ENGINE_REG_SRC_SURFACE_HEIGHT: src_surface_height<=pwdata;
                `ENGINE_REG_DST_X: dst_x<=pwdata;
                `ENGINE_REG_DST_Y: dst_y<=pwdata;
                `ENGINE_REG_SRC_X: src_x<=pwdata;
                `ENGINE_REG_SRC_Y: src_y<=pwdata;
                `ENGINE_REG_ASSETS: assets<=pwdata;
                `ENGINE_REG_ASSET_COUNT: asset_count<=pwdata;
                `ENGINE_REG_INSTANCES: instances<=pwdata;
                `ENGINE_REG_INSTANCE_COUNT: instance_count<=pwdata;
                `ENGINE_REG_TILE_HEADERS: tile_headers<=pwdata;
                `ENGINE_REG_TILE_REFS: tile_refs<=pwdata;
                `ENGINE_REG_REF_COUNT: ref_count<=pwdata;
                `ENGINE_REG_SCENE_FLAGS: scene_flags<=pwdata;
                `ENGINE_REG_CACHE_CONTROL: cache_control<=pwdata[1:0];
                `ENGINE_REG_CACHE_LOCK_BASE: cache_lock_base<=pwdata;
                `ENGINE_REG_CACHE_LOCK_LIMIT: cache_lock_limit<=pwdata;
                `ENGINE_REG_PREFETCH_BUDGET: prefetch_budget<=pwdata[15:0];
                default: begin end
            endcase
        end
    end
    wire [3:0] r_arid, s_arid;
    assign m_axi_arid=scene ? s_arid : r_arid;
    wire [27:0] r_araddr, s_araddr;
    assign m_axi_araddr=scene ? s_araddr : r_araddr;
    wire [7:0] r_arlen, s_arlen;
    assign m_axi_arlen=scene ? s_arlen : r_arlen;
    wire [2:0] r_arsize, s_arsize;
    assign m_axi_arsize=scene ? s_arsize : r_arsize;
    wire [1:0] r_arburst, s_arburst;
    assign m_axi_arburst=scene ? s_arburst : r_arburst;
    wire r_arvalid, s_arvalid;
    assign m_axi_arvalid=scene ? s_arvalid : r_arvalid;
    wire r_rready, s_rready;
    assign m_axi_rready=scene ? s_rready : r_rready;
    wire [3:0] r_awid, s_awid;
    assign m_axi_awid=scene ? s_awid : r_awid;
    wire [27:0] r_awaddr, s_awaddr;
    assign m_axi_awaddr=scene ? s_awaddr : r_awaddr;
    wire [7:0] r_awlen, s_awlen;
    assign m_axi_awlen=scene ? s_awlen : r_awlen;
    wire [2:0] r_awsize, s_awsize;
    assign m_axi_awsize=scene ? s_awsize : r_awsize;
    wire [1:0] r_awburst, s_awburst;
    assign m_axi_awburst=scene ? s_awburst : r_awburst;
    wire r_awvalid, s_awvalid;
    assign m_axi_awvalid=scene ? s_awvalid : r_awvalid;
    wire [127:0] r_wdata, s_wdata;
    assign m_axi_wdata=scene ? s_wdata : r_wdata;
    wire [15:0] r_wstrb, s_wstrb;
    assign m_axi_wstrb=scene ? s_wstrb : r_wstrb;
    wire r_wlast, s_wlast;
    assign m_axi_wlast=scene ? s_wlast : r_wlast;
    wire r_wvalid, s_wvalid;
    assign m_axi_wvalid=scene ? s_wvalid : r_wvalid;
    wire r_bready, s_bready;
    assign m_axi_bready=scene ? s_bready : r_bready;
    wire rect_done, scene_done;
    wire [31:0] rect_result, scene_result;
    assign worker_done=active && (scene ? scene_done : rect_done);
    assign worker_result=scene ? scene_result : rect_result;
    wire r_pixel_re, s_pixel_re;
    wire [3:0] r_pixel_ra, s_pixel_ra;
    wire [7:0] r_pixel_we, s_pixel_we;
    wire [31:0] r_pixel_wa, s_pixel_wa;
    wire [127:0] r_pixel_wd, s_pixel_wd, pixel_rd, pixel_rd_b;
    wire r_pixel_half, r_pixel_re_b;
    wire [3:0] r_pixel_ra_b;
    // Ownership is latched at launch and changes only between commands.
    // 场景引擎只用端口A的第0半；端口B仅供复制核心写出。
    pixel_workspace pixels (
        .clk(clk), .half(!scene && r_pixel_half),
        .read_enable_b(!scene && r_pixel_re_b), .read_address_b(r_pixel_ra_b), .read_data_b(pixel_rd_b),
        .read_enable(scene ? s_pixel_re : r_pixel_re),
        .read_address(scene ? s_pixel_ra : r_pixel_ra),
        .write_enable(scene ? s_pixel_we : r_pixel_we),
        .write_address(scene ? s_pixel_wa : r_pixel_wa),
        .write_data(scene ? s_pixel_wd : r_pixel_wd), .read_data(pixel_rd));
    rect_batch u_rect (
        .clk(clk),
        .rst_n(rst_n),
        .cmd_valid(launch && !next_scene),
        .cmd_ready(),
        .done(rect_done),
        .result(rect_result),
        .pixel_half(r_pixel_half),
        .pixel_read_enable(r_pixel_re), .pixel_read_address(r_pixel_ra),
        .pixel_read_enable_b(r_pixel_re_b), .pixel_read_address_b(r_pixel_ra_b), .pixel_read_data_b(pixel_rd_b),
        .pixel_write_enable(r_pixel_we), .pixel_write_address(r_pixel_wa),
        .pixel_write_data(r_pixel_wd), .pixel_read_data(pixel_rd),
        .cmd_op(q_op),
        .cmd_src(q_src),
        .cmd_dst(q_dst),
        .cmd_width(q_width),
        .cmd_height(q_height),
        .cmd_src_stride(q_src_stride),
        .cmd_dst_stride(q_dst_stride),
        .cmd_src_surface_width(q_src_surface_width),
        .cmd_src_surface_height(q_src_surface_height),
        .cmd_dst_surface_width(q_dst_surface_width),
        .cmd_dst_surface_height(q_dst_surface_height),
        .cmd_src_x(q_src_x),
        .cmd_src_y(q_src_y),
        .cmd_dst_x(q_dst_x),
        .cmd_dst_y(q_dst_y),
        .cmd_color(q_color[15:0]),
        .cmd_key(q_key[15:0]),
        .cmd_alpha(q_alpha[7:0]),
        .cmd_use_key(q_use_key[0]),
        .window_base(q_window_base),
        .window_limit(q_window_limit),
        .src_window_base(q_src_window_base),
        .src_window_limit(q_src_window_limit),
        .m_axi_arid(r_arid),
        .m_axi_araddr(r_araddr),
        .m_axi_arlen(r_arlen),
        .m_axi_arsize(r_arsize),
        .m_axi_arburst(r_arburst),
        .m_axi_arvalid(r_arvalid),
        .m_axi_rready(r_rready),
        .m_axi_awid(r_awid),
        .m_axi_awaddr(r_awaddr),
        .m_axi_awlen(r_awlen),
        .m_axi_awsize(r_awsize),
        .m_axi_awburst(r_awburst),
        .m_axi_awvalid(r_awvalid),
        .m_axi_wdata(r_wdata),
        .m_axi_wstrb(r_wstrb),
        .m_axi_wlast(r_wlast),
        .m_axi_wvalid(r_wvalid),
        .m_axi_bready(r_bready),
        .m_axi_arready(m_axi_arready && !scene),
        .m_axi_rdata(m_axi_rdata),
        .m_axi_rid(m_axi_rid),
        .m_axi_rresp(m_axi_rresp),
        .m_axi_rvalid(m_axi_rvalid && !scene),
        .m_axi_rlast(m_axi_rlast),
        .m_axi_awready(m_axi_awready && !scene),
        .m_axi_wready(m_axi_wready && !scene),
        .m_axi_bid(m_axi_bid),
        .m_axi_bresp(m_axi_bresp),
        .m_axi_bvalid(m_axi_bvalid && !scene)
    );
    scene_engine u_scene (
        .clk(clk),
        .rst_n(rst_n),
        .cmd_valid(launch && next_scene),
        .cache_enable(cache_control[0]),
        .prefetch_block(display_pressure),.cache_lock_base(cache_lock_base),.cache_lock_limit(cache_lock_limit),
        .prefetch_budget(prefetch_budget),
        .done(scene_done),
        .result(scene_result),
        .pixel_read_enable(s_pixel_re), .pixel_read_address(s_pixel_ra),
        .pixel_write_enable(s_pixel_we), .pixel_write_address(s_pixel_wa),
        .pixel_write_data(s_pixel_wd), .pixel_read_data(pixel_rd),
        .cmd_op(q_op),
        .cmd_dst(q_dst),
        .cmd_dst_stride(q_dst_stride),
        .cmd_dst_surface_width(q_dst_surface_width),
        .cmd_dst_surface_height(q_dst_surface_height),
        .cmd_color(q_color[15:0]),
        .cmd_assets(q_assets),
        .cmd_asset_count(q_asset_count),
        .cmd_instances(q_instances),
        .cmd_instance_count(q_instance_count),
        .cmd_tile_headers(q_tile_headers),
        .cmd_tile_refs(q_tile_refs),
        .cmd_ref_count(q_ref_count),
        .cmd_scene_flags(q_scene_flags),
        .window_base(q_window_base),
        .window_limit(q_window_limit),
        .src_window_base(q_src_window_base),
        .src_window_limit(q_src_window_limit),
        .m_axi_arid(s_arid),
        .m_axi_araddr(s_araddr),
        .m_axi_arlen(s_arlen),
        .m_axi_arsize(s_arsize),
        .m_axi_arburst(s_arburst),
        .m_axi_arvalid(s_arvalid),
        .m_axi_rready(s_rready),
        .m_axi_awid(s_awid),
        .m_axi_awaddr(s_awaddr),
        .m_axi_awlen(s_awlen),
        .m_axi_awsize(s_awsize),
        .m_axi_awburst(s_awburst),
        .m_axi_awvalid(s_awvalid),
        .m_axi_wdata(s_wdata),
        .m_axi_wstrb(s_wstrb),
        .m_axi_wlast(s_wlast),
        .m_axi_wvalid(s_wvalid),
        .m_axi_bready(s_bready),
        .m_axi_arready(m_axi_arready && scene),
        .m_axi_rdata(m_axi_rdata),
        .m_axi_rid(m_axi_rid),
        .m_axi_rresp(m_axi_rresp),
        .m_axi_rvalid(m_axi_rvalid && scene),
        .m_axi_rlast(m_axi_rlast),
        .m_axi_awready(m_axi_awready && scene),
        .m_axi_wready(m_axi_wready && scene),
        .m_axi_bid(m_axi_bid),
        .m_axi_bresp(m_axi_bresp),
        .m_axi_bvalid(m_axi_bvalid && scene),
        .prefetch_enable(cache_control[1]),
        .invalidate_cache(invalidate_cache),
        .cache_requests(cache_requests),
        .cache_hits(cache_hits),
        .cache_misses(cache_misses),
        .cache_replacements(cache_replacements),
        .cache_prefetches(cache_prefetches),
        .cache_useful(cache_useful),
        .cache_bytes(cache_bytes),
        .pair_cycles(pair_cycles)
    );
endmodule
`default_nettype wire
