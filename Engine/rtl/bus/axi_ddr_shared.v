`default_nettype none

// 两个写主口与READ_PORTS个读主口共享DDR；每方向4项有序请求队列。
// 接收时轮询；AW/W/B和AR/R分别推进。下游统一ID=0，依AXI同ID顺序恢复原ID。
module axi_ddr_shared #(parameter READ_PORTS=3) (
    input wire clk, rst_n,
    input wire display_urgent, priority_enable, batch_enable,
    input wire [7:0] batch_quota, display_quota,
    input wire [15:0] max_wait,
    output wire [2:0] read_level, write_level,
    input wire [1:0] s_awvalid, output wire [1:0] s_awready,
    input wire [63:0] s_awaddr, input wire [15:0] s_awid, s_awlen,
    input wire [5:0] s_awsize, input wire [3:0] s_awburst,
    input wire [1:0] s_awlock, input wire [7:0] s_awcache, s_awqos,
    input wire [5:0] s_awprot,
    input wire [1:0] s_wvalid, s_wlast, output wire [1:0] s_wready,
    input wire [255:0] s_wdata, input wire [31:0] s_wstrb,
    output wire [1:0] s_bvalid, input wire [1:0] s_bready,
    output wire [15:0] s_bid, output wire [3:0] s_bresp,
    input wire [READ_PORTS-1:0] s_arvalid, output wire [READ_PORTS-1:0] s_arready,
    input wire [READ_PORTS*32-1:0] s_araddr, input wire [READ_PORTS*8-1:0] s_arid, s_arlen,
    input wire [READ_PORTS*3-1:0] s_arsize, input wire [READ_PORTS*2-1:0] s_arburst,
    input wire [READ_PORTS-1:0] s_arlock, input wire [READ_PORTS*4-1:0] s_arcache, s_arqos,
    input wire [READ_PORTS*3-1:0] s_arprot,
    output wire [READ_PORTS-1:0] s_rvalid, input wire [READ_PORTS-1:0] s_rready,
    output wire [READ_PORTS*128-1:0] s_rdata, output wire [READ_PORTS*8-1:0] s_rid,
    output wire [READ_PORTS*2-1:0] s_rresp, output wire [READ_PORTS-1:0] s_rlast,
    output wire m_awvalid, input wire m_awready,
    output wire [27:0] m_awaddr, output wire [3:0] m_awid,
    output wire [7:0] m_awlen, output wire [2:0] m_awsize,
    output wire [1:0] m_awburst, output wire m_awlock,
    output wire [3:0] m_awcache, m_awqos, output wire [2:0] m_awprot,
    output wire m_wvalid, m_wlast, input wire m_wready,
    output wire [127:0] m_wdata, output wire [15:0] m_wstrb,
    input wire m_bvalid, output wire m_bready,
    input wire [3:0] m_bid, input wire [1:0] m_bresp,
    output wire m_arvalid, input wire m_arready,
    output wire [27:0] m_araddr, output wire [3:0] m_arid,
    output wire [7:0] m_arlen, output wire [2:0] m_arsize,
    output wire [1:0] m_arburst, output wire m_arlock,
    output wire [3:0] m_arcache, m_arqos, output wire [2:0] m_arprot,
    input wire m_rvalid, output wire m_rready,
    input wire [127:0] m_rdata, input wire [3:0] m_rid,
    input wire [1:0] m_rresp, input wire m_rlast
);
    // 当前系统仅产生普通INCR事务；不支持独占、FIXED和WRAP。
    // DDR窗口边界与4KiB页边界对齐。窗口内起点且传输不越页，
    // 同时保证传输不越过DDR窗口；无需再次计算33位全局末地址。
    function request_valid;
        input [31:0] address;
        input [7:0] length;
        input [2:0] size;
        input [1:0] burst;
        input locked;
        reg page_ok;
        begin
            // AXLEN <= 255. Outside the final 256 beats, any length fits.
            // Within them, remaining beats minus one are the inverted low
            // eight beat-address bits: no variable shift or wide addition.
            case(size)
                3'd0: page_ok = !(&address[11:8]) || length <= ~address[7:0];
                3'd1: page_ok = !(&address[11:9]) || length <= ~address[8:1];
                3'd2: page_ok = !(&address[11:10]) || length <= ~address[9:2];
                3'd3: page_ok = !address[11] || length <= ~address[10:3];
                3'd4: page_ok = length <= ~address[11:4];
                default: page_ok = 0;
            endcase
            request_valid = size <= 4 && burst == 1 && !locked &&
                address[31:28] == 0 && page_ok;
        end
    endfunction

    localparam READER_BITS=(READ_PORTS>1) ? $clog2(READ_PORTS) : 1;
    // Queue slots remain owned until the upstream terminal response handshakes.
    // Read: accept -> issue -> retire. Write: accept -> AW -> W -> B capture -> retire.
    reg [1:0] r_tail, r_issue, r_head;
    reg [1:0] w_tail, w_issue, w_data_head, w_capture, w_head;
    reg [2:0] read_count, write_count;
    reg [3:0] rv, ri, rbad, rfailed;
    reg [3:0] wv, wi, wbad, wd, wb, wfailed;
    reg [READER_BITS-1:0] r_owner[0:3];
    reg w_owner[0:3];
    reg [7:0] r_id[0:3], r_len[0:3], w_id[0:3], w_len[0:3];
    reg [8:0] r_left[0:3], w_left[0:3];
    reg [27:0] r_addr[0:3], w_addr[0:3];
    reg [2:0] r_size[0:3], r_prot[0:3], w_size[0:3], w_prot[0:3];
    reg [3:0] r_cache[0:3], r_qos[0:3], w_cache[0:3], w_qos[0:3];
    reg [1:0] w_response[0:3];
    reg next_owner;
    reg [READER_BITS-1:0] next_reader;
    reg [7:0] display_streak;
    wire other_reader=|s_arvalid[1:0];
    wire urgent=READ_PORTS==3 && display_urgent && priority_enable;
    wire display_waiting=s_arvalid[READ_PORTS-1] && READ_PORTS==3;
    wire display_turn=urgent && (display_streak<display_quota || !other_reader);
    wire [READ_PORTS-1:0] read_eligible;
    wire [READ_PORTS*READER_BITS-1:0] read_choices;
    // Each rotation has fixed port indices. No run-time add/wrap or dynamic
    // VALID indexing lies ahead of the request descriptor multiplexer.
    genvar start;
    generate for(start=0;start<READ_PORTS;start=start+1) begin: reader_priority
        assign read_eligible[start]=s_arvalid[start] &&
            !(urgent && start==2 && !display_turn);
        reg [READER_BITS-1:0] choice;
        integer offset;
        always @* begin
            choice=start;
            for(offset=READ_PORTS-1;offset>=0;offset=offset-1)
                if(read_eligible[(start+offset)%READ_PORTS])
                    choice=(start+offset)%READ_PORTS;
        end
        assign read_choices[start*READER_BITS+:READER_BITS]=choice;
    end endgenerate
    wire [READER_BITS-1:0] read_selected=display_turn && display_waiting ? 2 :
        read_choices[next_reader*READER_BITS+:READER_BITS];
    wire selected=s_awvalid[next_owner] ? next_owner : !next_owner;
    assign s_awready=(!rst_n || write_count==4) ? 2'b0 : (2'b01<<selected);
    assign s_arready=(!rst_n || read_count==4) ? {READ_PORTS{1'b0}} :
        ({{(READ_PORTS-1){1'b0}},1'b1}<<read_selected);
    wire take_aw=|(s_awvalid&s_awready);
    wire take_ar=|(s_arvalid&s_arready);

    assign read_level=read_count;
    assign write_level=write_count;
    wire pending_aw=wv[w_issue] && !wi[w_issue] && !wbad[w_issue];
    wire pending_ar=rv[r_issue] && !ri[r_issue] && !rbad[r_issue];
    reg prefer_read, aw_held, ar_held;
    reg [7:0] batch_count;
    reg [15:0] direction_age;
    // An urgent display read also waits for older same-ID responses. Reserve
    // service for a head reader that can accept R, then for the display itself
    // (which has no write dependency). An older reader with RREADY low may
    // need a write to complete, so its writes must keep moving. Already held
    // AW and all accepted W/B traffic remain independent of this admission.
    // Decode the registered queue ownership before the late RREADY arrives.
    // Otherwise Engine response/ID decoding feeds four slot muxes, a reduction
    // and DDR's write-command decoder in one core-clock path.
    (* keep, syn_keep *) wire [READ_PORTS-1:0] read_head_owner;
    genvar service_reader,service_slot;
    generate for(service_reader=0;service_reader<READ_PORTS;service_reader=service_reader+1) begin: read_service_decode
        wire [3:0] slots;
        for(service_slot=0;service_slot<4;service_slot=service_slot+1) begin: slot
            assign slots[service_slot]=(r_head==service_slot) &&
                rv[service_slot] && ri[service_slot] && !rbad[service_slot] &&
                r_owner[service_slot]==service_reader;
        end
        assign read_head_owner[service_reader]=|slots;
    end endgenerate
    wire display_in_service=urgent &&
        ((READ_PORTS==3 && read_head_owner[READ_PORTS-1]) || (|(read_head_owner&s_rready)));
    wire allow_aw=aw_held || (!display_in_service &&
        (!batch_enable || !prefer_read || !pending_ar));
    wire allow_ar=ar_held || urgent || !batch_enable || prefer_read || !pending_aw;
    // Only gate new addresses. An asserted VALID is held until its handshake;
    // accepted W/R/B traffic never waits for a direction turn.
    assign m_awvalid=rst_n && pending_aw && allow_aw;
    assign m_awaddr=w_addr[w_issue]; assign m_awlen=w_len[w_issue]; assign m_awsize=w_size[w_issue];
    assign m_awcache=w_cache[w_issue]; assign m_awqos=w_qos[w_issue]; assign m_awprot=w_prot[w_issue];
    assign m_awid=0; assign m_awburst=1; assign m_awlock=0;
    wire issue_aw=rst_n && wv[w_issue] && !wi[w_issue] && (wbad[w_issue] || (m_awvalid && m_awready));

    wire data_owner=w_owner[w_data_head];
    // A one-beat elastic stage separates master selection from the DDR FIFO
    // input. Drain and refill may happen together, sustaining one beat/cycle.
    reg write_buffer_valid, write_buffer_last;
    reg [127:0] write_buffer_data;
    reg [15:0] write_buffer_strb;
    wire write_buffer_ready=!write_buffer_valid || m_wready;
    assign m_wvalid=rst_n && write_buffer_valid;
    assign m_wdata=write_buffer_data;
    assign m_wstrb=write_buffer_strb;
    assign m_wlast=write_buffer_last;
    // Resolve each queue slot and owner before the late data-done bits arrive.
    // The head comparison selects exactly one slot; no queue/state changes.
    (* keep, syn_keep *) wire [3:0] write_ready_owner0, write_ready_owner1;
    (* keep, syn_keep *) wire [3:0] write_good_owner0, write_good_owner1;
    genvar write_slot;
    generate for(write_slot=0;write_slot<4;write_slot=write_slot+1) begin: write_data_decode
        wire available=(w_data_head==write_slot) && wv[write_slot] && wi[write_slot];
        assign write_ready_owner0[write_slot]=available && !w_owner[write_slot] &&
            (wbad[write_slot] || write_buffer_ready);
        assign write_ready_owner1[write_slot]=available && w_owner[write_slot] &&
            (wbad[write_slot] || write_buffer_ready);
        assign write_good_owner0[write_slot]=available && !w_owner[write_slot] && !wbad[write_slot];
        assign write_good_owner1[write_slot]=available && w_owner[write_slot] && !wbad[write_slot];
    end endgenerate
    assign s_wready={rst_n && (|(write_ready_owner1 & ~wd)),
                     rst_n && (|(write_ready_owner0 & ~wd))};
    wire take_w=|(s_wready & s_wvalid);
    wire write_capture_good=rst_n && write_buffer_ready &&
        ((s_wvalid[0] && (|(write_good_owner0 & ~wd))) ||
         (s_wvalid[1] && (|(write_good_owner1 & ~wd))));
    always @(posedge clk or negedge rst_n) begin
        if(!rst_n) write_buffer_valid<=0;
        else if(write_buffer_ready)
            write_buffer_valid<=write_capture_good;
    end
    always @(posedge clk) if(write_capture_good) begin
        write_buffer_data<=s_wdata[data_owner*128 +: 128];
        write_buffer_strb<=s_wstrb[data_owner*16 +: 16];
        write_buffer_last<=w_left[w_data_head]==1;
    end

    // B responses are buffered per request, freeing DDR to process later writes
    // even while the oldest upstream master is not accepting its response.
    wire capture_active=rst_n && wv[w_capture] && wd[w_capture] && !wb[w_capture];
    assign m_bready=capture_active && !wbad[w_capture];
    wire capture_b=capture_active && (wbad[w_capture] || m_bvalid);
    wire response_valid=rst_n && wv[w_head] && wb[w_head];
    assign s_bvalid=(2'b01<<w_owner[w_head])&{2{response_valid}};
    assign s_bid={2{w_id[w_head]}}; assign s_bresp={2{w_response[w_head]}};
    wire retire_b=response_valid && s_bready[w_owner[w_head]];

    assign m_arvalid=rst_n && pending_ar && allow_ar;
    assign m_araddr=r_addr[r_issue]; assign m_arlen=r_len[r_issue]; assign m_arsize=r_size[r_issue];
    assign m_arcache=r_cache[r_issue]; assign m_arqos=r_qos[r_issue]; assign m_arprot=r_prot[r_issue];
    assign m_arid=0; assign m_arburst=1; assign m_arlock=0;
    wire issue_ar=rst_n && rv[r_issue] && !ri[r_issue] && (rbad[r_issue] || (m_arvalid && m_arready));
    wire read_active=rst_n && rv[r_head] && ri[r_head];
    wire read_valid=read_active && (rbad[r_head] || m_rvalid);
    wire read_last=rbad[r_head] ? r_left[r_head]==1 : m_rlast;
    wire bad_read=m_rid!=0 || m_rlast!=(r_left[r_head]==1) || rfailed[r_head];
    wire [1:0] read_response=rbad[r_head] ? 2'b11 : bad_read ? 2'b10 : m_rresp;
    assign s_rvalid=({{(READ_PORTS-1){1'b0}},1'b1}<<r_owner[r_head])&{READ_PORTS{read_valid}};
    assign s_rid={READ_PORTS{r_id[r_head]}};
    assign s_rdata={READ_PORTS{rbad[r_head] ? 128'b0 : m_rdata}};
    assign s_rresp={READ_PORTS{read_response}}; assign s_rlast={READ_PORTS{read_last}};
    assign m_rready=read_active && !rbad[r_head] && s_rready[r_owner[r_head]];
    wire take_r=read_valid && s_rready[r_owner[r_head]];
    wire retire_r=take_r && read_last;

    always @(posedge clk or negedge rst_n) begin
        if(!rst_n) begin
            display_streak<=0; prefer_read<=1; batch_count<=0; direction_age<=0;
            aw_held<=0; ar_held<=0;
        end else begin
            aw_held<=m_awvalid && !m_awready; ar_held<=m_arvalid && !m_arready;
            if(take_ar) begin
                if(read_selected==2) begin if(display_streak!=255) display_streak<=display_streak+1'b1; end
                else display_streak<=0;
            end
            if(!batch_enable) begin batch_count<=0; direction_age<=0; end
            else if((prefer_read ? pending_aw : pending_ar) &&
                    (batch_count>=batch_quota || direction_age>=max_wait ||
                     !(prefer_read ? pending_ar : pending_aw))) begin
                prefer_read<=!prefer_read; batch_count<=0; direction_age<=0;
            end else begin
                if(prefer_read ? pending_aw : pending_ar) begin
                    if(direction_age!=65535) direction_age<=direction_age+1'b1;
                end else direction_age<=0;
                if(prefer_read ? (m_arvalid && m_arready) : (m_awvalid && m_awready))
                    if(batch_count!=255) batch_count<=batch_count+1'b1;
            end
        end
    end

    always @(posedge clk or negedge rst_n) begin
        if(!rst_n) begin
            r_tail<=0; r_issue<=0; r_head<=0; read_count<=0;
            w_tail<=0; w_issue<=0; w_data_head<=0; w_capture<=0; w_head<=0; write_count<=0;
            rv<=0; ri<=0; rbad<=0; rfailed<=0;
            wv<=0; wi<=0; wbad<=0; wd<=0; wb<=0; wfailed<=0;
            next_owner<=0; next_reader<=0;
        end else begin
            case({take_aw,retire_b})
                2'b10: write_count<=write_count+1'b1;
                2'b01: write_count<=write_count-1'b1;
                default: ;
            endcase
            case({take_ar,retire_r})
                2'b10: read_count<=read_count+1'b1;
                2'b01: read_count<=read_count-1'b1;
                default: ;
            endcase
            if(take_aw) begin
                wv[w_tail]<=1; wi[w_tail]<=0; wd[w_tail]<=0; wb[w_tail]<=0; wfailed[w_tail]<=0;
                wbad[w_tail]<=!request_valid(s_awaddr[selected*32 +: 32],s_awlen[selected*8 +: 8],
                    s_awsize[selected*3 +: 3],s_awburst[selected*2 +: 2],s_awlock[selected]);
                w_owner[w_tail]<=selected; w_id[w_tail]<=s_awid[selected*8 +: 8];
                w_addr[w_tail]<=s_awaddr[selected*32 +: 28]; w_len[w_tail]<=s_awlen[selected*8 +: 8];
                w_left[w_tail]<={1'b0,s_awlen[selected*8 +: 8]}+9'd1;
                w_size[w_tail]<=s_awsize[selected*3 +: 3]; w_prot[w_tail]<=s_awprot[selected*3 +: 3];
                w_cache[w_tail]<=s_awcache[selected*4 +: 4]; w_qos[w_tail]<=s_awqos[selected*4 +: 4];
                w_tail<=w_tail+1'b1; next_owner<=!selected;
            end
            if(issue_aw) begin wi[w_issue]<=1; w_issue<=w_issue+1'b1; end
            if(take_w) begin
                if(s_wlast[data_owner]!=(w_left[w_data_head]==1)) wfailed[w_data_head]<=1;
                w_left[w_data_head]<=w_left[w_data_head]-1'b1;
                if(w_left[w_data_head]==1) begin wd[w_data_head]<=1; w_data_head<=w_data_head+1'b1; end
            end
            if(capture_b) begin
                w_response[w_capture]<=wbad[w_capture] ? 2'b11 :
                    ((m_bid!=0 || wfailed[w_capture]) ? 2'b10 : m_bresp);
                wb[w_capture]<=1; w_capture<=w_capture+1'b1;
            end
            if(retire_b) begin wv[w_head]<=0; w_head<=w_head+1'b1; end
            if(take_ar) begin
                rv[r_tail]<=1; ri[r_tail]<=0; rfailed[r_tail]<=0;
                rbad[r_tail]<=!request_valid(s_araddr[read_selected*32 +: 32],s_arlen[read_selected*8 +: 8],
                    s_arsize[read_selected*3 +: 3],s_arburst[read_selected*2 +: 2],s_arlock[read_selected]);
                r_owner[r_tail]<=read_selected; r_id[r_tail]<=s_arid[read_selected*8 +: 8];
                r_addr[r_tail]<=s_araddr[read_selected*32 +: 28]; r_len[r_tail]<=s_arlen[read_selected*8 +: 8];
                r_left[r_tail]<={1'b0,s_arlen[read_selected*8 +: 8]}+9'd1;
                r_size[r_tail]<=s_arsize[read_selected*3 +: 3]; r_prot[r_tail]<=s_arprot[read_selected*3 +: 3];
                r_cache[r_tail]<=s_arcache[read_selected*4 +: 4]; r_qos[r_tail]<=s_arqos[read_selected*4 +: 4];
                r_tail<=r_tail+1'b1;
                // Urgent display grants must not erase the CPU/Engine turn.
                if(!(urgent && read_selected==2))
                    next_reader<=read_selected==READ_PORTS-1 ? 0 : read_selected+1'b1;
            end
            if(issue_ar) begin ri[r_issue]<=1; r_issue<=r_issue+1'b1; end
            if(take_r) begin
                if(!rbad[r_head] && bad_read) rfailed[r_head]<=1;
                if(r_left[r_head]!=0) r_left[r_head]<=r_left[r_head]-1'b1;
            end
            if(retire_r) begin rv[r_head]<=0; r_head<=r_head+1'b1; end
        end
    end
endmodule
`default_nettype wire
