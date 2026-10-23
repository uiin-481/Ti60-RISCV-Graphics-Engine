`default_nettype none
// 32 KiB data, 128-byte lines, two interleaved 16 KiB banks. Immutable assets
// use (address, asset id, version, format) tags. A fill publishes its tag only
// after all eight R beats succeed. The other bank remains readable during fill.
module texture_cache (
    input wire clk, rst_n, invalidate, clear_fault, enable, prefetch_enable,
    input wire prefetch_block,
    input wire [31:0] lock_base, lock_limit,
    input wire [15:0] prefetch_budget,
    input wire req_valid, output wire req_ready,
    // Number of consecutive 16-byte words minus one; a request stays in one
    // 128-byte line. The consumer accepts every response until response_last.
    input wire [2:0] req_len,
    input wire [27:0] req_addr, input wire [31:0] req_limit,
    input wire [15:0] req_asset, input wire [31:0] req_version,
    input wire [1:0] req_format,
    output reg response_valid, output reg [127:0] response_data,
    output reg response_error, response_last, output wire idle, output reg fault,
    output wire [27:0] araddr, output wire [7:0] arlen,
    output wire arvalid, input wire arready,
    input wire [127:0] rdata, input wire [1:0] rresp,
    input wire [3:0] rid, input wire rvalid, rlast, output wire rready,
    output reg [31:0] requests, hits, misses, replacements,
    output reg [31:0] prefetches, useful, source_bytes
);
    reg [127:0] bank0 [0:1023], bank1 [0:1023];
    // The two metadata bits fit inside the same four RAM blocks as the tag.
    // Validity stays outside RAM so invalidate still clears every line at once.
    reg [65:0] tags0 [0:127], tags1 [0:127];
    reg [127:0] valid0, valid1;
    reg tag_locked;
    reg [15:0] prefetch_left;
    localparam F_IDLE=0,F_PROBE=1,F_TAG=2,F_DATA=3,F_WAIT=4,F_REPLY=5,F_COMPARE=6;
    localparam L_IDLE=0,L_AR=1,L_READ=2,L_PROBE=3,L_TAG=4,L_COMPARE=5;
    reg [2:0] fs;
    reg [2:0] ls;
    reg [27:0] address, load_address, hint_address;
    reg [63:0] tag, load_tag, hint_tag;
    reg [65:0] tag0_q, tag1_q;
    reg tag_valid, tag_prefetched, miss_pending, hint_pending, replay;
    reg tag_match, prefetch_tag_match, prefetch_locked, prefetch_valid;
    reg load_prefetch, load_cached, load_bad;
    reg prefetch_count_pending;
    reg hit_count_pending, miss_count_pending, useful_count_pending, replacement_count_pending;
    reg [3:0] beat;
    reg [2:0] words_left;
    reg [127:0] data0_q, data1_q;
    reg [31:0] limit;
    wire bank = address[7];
    wire [6:0] index = address[14:8];
    wire [9:0] word_index = {index,address[6:4]};
    wire [9:0] data_read_word=fs==F_TAG ? word_index : word_index+10'd1;
    wire load_bank = load_address[7];
    wire [6:0] load_index = load_address[14:8];
    wire [9:0] load_word = {load_index,beat[2:0]};
    wire blocked_bank = (ls!=L_IDLE && load_bank==bank) || ls==L_PROBE;
    wire [6:0] tag_read_index=ls==L_PROBE ? load_index : index;
    wire tag_read_enable=(fs==F_PROBE && !blocked_bank) || ls==L_PROBE;
    wire [65:0] tag_q=bank ? tag1_q : tag0_q;
    wire [65:0] prefetch_tag_q=load_bank ? tag1_q : tag0_q;
    wire [127:0] data_q=bank ? data1_q : data0_q;
    wire bad_beat = rresp!=0 || rid!=4'd3 || rlast!=(beat==(load_cached ? 7 : 0));
    wire [27:0] next_line = {address[27:7],7'b0}+28'd128;
    wire demand_cache=enable && !tag_locked;
    wire pin_load={4'b0,load_address}>=lock_base &&
        {4'b0,load_address}+32'd128<=lock_limit && lock_limit>lock_base;
    wire prefetch_skip=prefetch_block || prefetch_left==0 ||
        (prefetch_valid && (prefetch_locked || prefetch_tag_match));
    wire publish_tag=ls==L_READ && rvalid && rlast && !load_bad && !bad_beat && load_cached;
    wire consume_prefetch=fs==F_COMPARE && !fault && !blocked_bank &&
        enable && tag_valid && tag_match && tag_prefetched;
    wire foreground_hit=fs==F_COMPARE && !fault && !blocked_bank &&
        enable && tag_valid && tag_match;
    // Read the first word alongside the registered tag comparison. It becomes
    // visible only after that comparison succeeds; misses never expose RAM data.
    wire data_read_enable=(fs==F_TAG && !blocked_bank && enable && tag_valid) ||
        ((foreground_hit || fs==F_DATA) && words_left!=0);
    // A foreground hit and a refill can update different banks concurrently.
    // A filling bank is blocked to foreground requests, so each bank has one writer.
    wire fill0=publish_tag && !load_bank, fill1=publish_tag && load_bank;
    wire [65:0] published_tag={pin_load,load_prefetch,load_tag};
    wire [65:0] consumed_tag={tag_locked,1'b0,tag};
    wire response_end=((foreground_hit || fs==F_DATA) && words_left==0) ||
        (fs==F_REPLY && (words_left==0 || response_error));
    assign req_ready=fs==F_IDLE;
    assign idle=fs==F_IDLE && ls==L_IDLE && !hint_pending;
    assign araddr=load_address;
    assign arlen=load_cached ? 8'd7 : 8'd0;
    assign arvalid=ls==L_AR;
    assign rready=ls==L_READ;

    // One synchronous read port and one fill port per data bank.
    always @(posedge clk) begin
        if(tag_read_enable) begin
            tag0_q<=tags0[tag_read_index];
            tag1_q<=tags1[tag_read_index];
        end
        if(fs==F_TAG) tag_match<=tag_q[63:0]==tag;
        if(ls==L_TAG) begin
            prefetch_tag_match<=prefetch_tag_q[63:0]==load_tag;
            prefetch_locked<=prefetch_tag_q[65];
        end
        // Once a tag matches, this foreground request owns the line until the
        // last word. Refills cannot start in its bank during this stream.
        if(data_read_enable && !bank)
            data0_q<=bank0[data_read_word];
        if(data_read_enable && bank)
            data1_q<=bank1[data_read_word];
        if(ls==L_READ && rvalid && beat<8 && load_cached) begin
            if(load_bank) bank1[load_word]<=rdata;
            else bank0[load_word]<=rdata;
        end
        if(fill0 || (consume_prefetch && !bank))
            tags0[fill0 ? load_index : index]<=fill0 ? published_tag : consumed_tag;
        if(fill1 || (consume_prefetch && bank))
            tags1[fill1 ? load_index : index]<=fill1 ? published_tag : consumed_tag;
    end

    always @(posedge clk or negedge rst_n) begin
        if(!rst_n) begin
            fs<=F_IDLE; ls<=L_IDLE; valid0<=0; valid1<=0; prefetch_valid<=0;
            tag_locked<=0; prefetch_left<=0; response_valid<=0;
            response_data<=0; response_error<=0; response_last<=0; fault<=0; words_left<=0;
            address<=0; tag<=0; tag_valid<=0; tag_prefetched<=0;
            load_address<=0; load_tag<=0; hint_address<=0; hint_tag<=0;
            limit<=0; hint_pending<=0; miss_pending<=0; replay<=0;
            load_prefetch<=0; load_cached<=0; load_bad<=0; beat<=0;
            requests<=0; hits<=0; misses<=0; replacements<=0;
            prefetches<=0; useful<=0; source_bytes<=0;
            prefetch_count_pending<=0;
            hit_count_pending<=0; miss_count_pending<=0;
            useful_count_pending<=0; replacement_count_pending<=0;
        end else begin
            response_valid<=0;
            if(response_end && enable && prefetch_enable && !prefetch_block && prefetch_left!=0 && !response_error &&
               {4'b0,address[27:7],7'b0}+32'd256<=limit) begin
                hint_address<=next_line;
                hint_tag<={tag[63:14],next_line[27:15],1'b0};
                hint_pending<=1;
            end
            // Tag RAM lookup drives one event FF, rather than all 32 counter
            // enables. The count settles while the prefetch is still active.
            prefetch_count_pending<=ls==L_COMPARE && !prefetch_skip;
            if(prefetch_count_pending) prefetches<=prefetches+1'b1;
            hit_count_pending<=0; miss_count_pending<=0;
            useful_count_pending<=0; replacement_count_pending<=0;
            if(hit_count_pending) hits<=hits+1'b1;
            if(miss_count_pending) misses<=misses+1'b1;
            if(useful_count_pending) useful<=useful+1'b1;
            if(replacement_count_pending) replacements<=replacements+1'b1;
            if(foreground_hit || fs==F_DATA) begin
                response_data<=data_q; response_valid<=1;
                response_last<=words_left==0;
                if(!replay) hit_count_pending<=1;
                replay<=0;
                if(words_left!=0) begin
                    address<=address+28'd16; words_left<=words_left-1'b1;
                end
            end
            if(clear_fault) begin fault<=0; prefetch_left<=prefetch_budget; end
            if(invalidate) begin
                valid0<=0; valid1<=0;
                prefetch_valid<=0;
                fault<=0; hint_pending<=0;
                requests<=0; hits<=0; misses<=0; replacements<=0;
                prefetches<=0; useful<=0; source_bytes<=0;
                prefetch_count_pending<=0;
                hit_count_pending<=0; miss_count_pending<=0;
                useful_count_pending<=0; replacement_count_pending<=0;
            end
            case(fs)
                F_IDLE: if(req_valid) begin
                    address<=req_addr;
                    words_left<=req_len;
                    tag<={req_version,req_asset,req_format,req_addr[27:15],1'b0};
                    limit<=req_limit;
                    // Keep the public counters in 16-byte words even though
                    // one lookup now serves multiple consecutive words.
                    requests<=requests+{29'b0,req_len}+32'd1; response_error<=0;
                    fs<=F_PROBE; replay<=0;
                end
                F_PROBE: if(!blocked_bank) begin
                    tag_valid<=bank ? valid1[index] : valid0[index];
                    fs<=F_TAG;
                end
                F_TAG: begin
                    tag_prefetched<=tag_q[64];
                    tag_locked<=tag_q[65] && tag_valid;
                    fs<=blocked_bank ? F_PROBE : F_COMPARE;
                end
                F_COMPARE: begin
                    if(fault) begin response_error<=1; fs<=F_REPLY; end
                    else if(blocked_bank) fs<=F_PROBE;
                    else if(enable && tag_valid && tag_match) begin
                        if(tag_prefetched) begin
                            useful_count_pending<=1;
                        end
                        fs<=words_left==0 ? F_IDLE : F_DATA;
                    end else begin
                        miss_count_pending<=1; miss_pending<=1; fs<=F_WAIT;
                    end
                end
                F_DATA: begin
                    if(words_left==0) fs<=F_IDLE;
                end
                F_WAIT: begin end
                F_REPLY: begin
                    response_valid<=1; response_last<=words_left==0 || response_error;
                    if(words_left==0 || response_error) fs<=F_IDLE;
                    else begin
                        // Disabled-cache and pinned collisions retain bounded
                        // single-word DDR reads, without repeating tag lookup.
                        address<=address+28'd16; words_left<=words_left-1'b1;
                        miss_pending<=1; miss_count_pending<=1; fs<=F_WAIT;
                    end
                end
            endcase
            case(ls)
                L_IDLE: begin
                    if(miss_pending) begin
                        miss_pending<=0; hint_pending<=0;
                        // A colliding cold line is served as one uncached word;
                        // it never evicts a pinned hot line or changes pixels.
                        load_address<=demand_cache ? {address[27:7],7'b0} : {address[27:4],4'b0};
                        load_tag<=tag; load_prefetch<=0; load_cached<=demand_cache;
                        load_bad<=0; beat<=0; ls<=L_AR;
                        if(demand_cache) begin
                            if(bank) begin
                                if(valid1[index]) replacement_count_pending<=1;
                                valid1[index]<=0;
                            end else begin
                                if(valid0[index]) replacement_count_pending<=1;
                                valid0[index]<=0;
                            end
                        end
                    end else if(hint_pending && (prefetch_block || prefetch_left==0)) hint_pending<=0;
                    else if(hint_pending && fs==F_IDLE && !req_valid) begin
                        // A speculative request is serialized with tag lookup;
                        // once launched, foreground hits in the other bank proceed.
                        hint_pending<=0;
                        load_address<=hint_address; load_tag<=hint_tag;
                        load_prefetch<=1; load_cached<=1; load_bad<=0; beat<=0; ls<=L_PROBE;
                    end
                end
                L_PROBE: begin
                    prefetch_valid<=!invalidate && (load_bank ? valid1[load_index] : valid0[load_index]);
                    ls<=L_TAG;
                end
                L_TAG: ls<=L_COMPARE;
                L_COMPARE: begin
                    if(prefetch_skip) ls<=L_IDLE;
                    else begin
                        prefetch_left<=prefetch_left-1'b1;
                        ls<=L_AR;
                        if(load_bank) begin
                            if(valid1[load_index]) replacement_count_pending<=1;
                            valid1[load_index]<=0;
                        end else begin
                            if(valid0[load_index]) replacement_count_pending<=1;
                            valid0[load_index]<=0;
                        end
                    end
                end
                L_AR: if(arready) ls<=L_READ;
                L_READ: if(rvalid) begin
                    source_bytes<=source_bytes+16;
                    load_bad<=load_bad || bad_beat;
                    if(beat<15) beat<=beat+1'b1;
                    if(!load_cached) response_data<=rdata;
                    if(rlast) begin
                        ls<=L_IDLE;
                        if(load_bad || bad_beat) begin
                            fault<=1;
                            if(!load_prefetch) begin response_error<=1; fs<=F_REPLY; end
                        end else if(load_cached) begin
                            if(load_bank) valid1[load_index]<=1;
                            else valid0[load_index]<=1;
                            // A demand refill's returned beat is fetched through
                            // the normal RAM read path without counting another hit.
                            if(!load_prefetch) begin
                                fs<=F_PROBE; replay<=1;
                            end
                        end else if(!load_prefetch) fs<=F_REPLY;
                    end
                end
            endcase
        end
    end
endmodule
`default_nettype wire
