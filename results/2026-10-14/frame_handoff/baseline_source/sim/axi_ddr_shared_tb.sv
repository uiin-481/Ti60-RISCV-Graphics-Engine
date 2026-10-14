`timescale 1ns/1ps
`default_nettype none
module axi_ddr_shared_tb;
    localparam READ_PORTS=2;
    reg clk = 0, rst_n = 0;
    always #5 clk = ~clk;
    localparam LOAD_PROGRAM = 0;
    `include "axi_shared_bus.svh"
    byte unsigned expected [bit [27:0]];
    integer checks = 0, grants = 0, contentions = 0, overlap = 0;
    integer forwarded [0:1], read_forwarded [0:1];
    integer last_reader=1, read_contentions=0, last_port=1;
    integer aw_in=0, aw_issue=0, aw_data=0, aw_return=0, aw_beat=0;
    integer ar_in=0, ar_issue=0, ar_return=0;
    integer peak_reads=0, peak_writes=0;
    bit expect_write[0:1], expect_read[0:1];
    typedef struct packed {
        bit forward; bit port_number;
        logic [31:0] address; logic [7:0] length;
        logic [2:0] size,prot; logic [3:0] cache,qos;
    } request_t;
    request_t writes[0:511], reads[0:511];
    logic [144:0] expected_wbeats[$];
    logic [144:0] expected_wbeat;
    reg done=0;

    // Independent accepted-request scoreboards replace the old one-request monitor.
    // Test tasks supply whether each known stimulus is allowed to reach DDR.
    always @(posedge clk) begin
        if(!rst_n) begin
            aw_in=0; aw_issue=0; aw_data=0; aw_return=0; aw_beat=0;
            ar_in=0; ar_issue=0; ar_return=0; last_port=1; last_reader=1;
            expected_wbeats.delete();
        end else begin
            if((awvalid&awready)==3 || bvalid==3 || (arvalid&arready)==3 || rvalid==3)
                $fatal(1,"multiple request grants or response owners");
            for(integer p=0;p<2;p++) begin
                if(awvalid[p] && awready[p]) begin
                    if(awvalid==3) begin
                        if(p==last_port) $fatal(1,"write round robin");
                        contentions++;
                    end
                    writes[aw_in]='{expect_write[p],1'(p),awaddr[p],awlen[p],awsize[p],awprot[p],awcache[p],awqos[p]};
                    aw_in++; last_port=p; grants++;
                end
                if(arvalid[p] && arready[p]) begin
                    if(arvalid==3) begin
                        if(p==last_reader) $fatal(1,"read round robin");
                        read_contentions++;
                    end
                    reads[ar_in]='{expect_read[p],1'(p),araddr[p],arlen[p],arsize[p],arprot[p],arcache[p],arqos[p]};
                    ar_in++; last_reader=p;
                end
                if(bvalid[p] && (aw_return>=aw_in || writes[aw_return].port_number!=p)) $fatal(1,"wrong B owner");
                if(rvalid[p] && (ar_return>=ar_in || reads[ar_return].port_number!=p)) $fatal(1,"wrong R owner");
            end
            while(aw_issue<aw_in && !writes[aw_issue].forward) aw_issue++;
            while(ar_issue<ar_in && !reads[ar_issue].forward) ar_issue++;
            if(m_awvalid && m_awready) begin
                if(aw_issue>=aw_in || m_awaddr!==writes[aw_issue].address || m_awid!=0 ||
                   m_awlen!==writes[aw_issue].length || m_awsize!==writes[aw_issue].size ||
                   m_awcache!==writes[aw_issue].cache || m_awqos!==writes[aw_issue].qos || m_awprot!==writes[aw_issue].prot)
                    $fatal(1,"queued AW changed attributes");
                forwarded[writes[aw_issue].port_number]++; aw_issue++;
            end
            if(m_arvalid && m_arready) begin
                if(ar_issue>=ar_in || m_araddr!==reads[ar_issue].address || m_arid!=0 ||
                   m_arlen!==reads[ar_issue].length || m_arsize!==reads[ar_issue].size ||
                   m_arcache!==reads[ar_issue].cache || m_arqos!==reads[ar_issue].qos || m_arprot!==reads[ar_issue].prot)
                    $fatal(1,"queued AR changed attributes");
                read_forwarded[reads[ar_issue].port_number]++; ar_issue++;
            end
            if(m_wvalid && m_wready) begin
                if(expected_wbeats.size()==0) $fatal(1,"DDR received an unaccepted W beat");
                expected_wbeat=expected_wbeats.pop_front();
                if({m_wdata,m_wstrb,m_wlast}!==expected_wbeat)
                    $fatal(1,"queued W data/strobes/last changed");
            end
            for(integer p=0;p<2;p++) if(wvalid[p] && wready[p]) begin
                if(aw_data>=aw_in || writes[aw_data].port_number!=p) $fatal(1,"wrong W owner");
                if(writes[aw_data].forward)
                    expected_wbeats.push_back({wdata[p],wstrb[p],aw_beat==writes[aw_data].length});
                if(aw_beat==writes[aw_data].length) begin aw_data++; aw_beat=0; end
                else aw_beat++;
            end
            if(|(bvalid&bready)) aw_return++;
            if(|(rvalid&rready&rlast)) ar_return++;
            if(aw_in-aw_return>4 || ar_in-ar_return>4) $fatal(1,"queue exceeded credit bound");
            if(aw_in-aw_return>peak_writes) peak_writes=aw_in-aw_return;
            if(ar_in-ar_return>peak_reads) peak_reads=ar_in-ar_return;
            if(ram.writing && ram.reading) overlap++;
        end
    end

    // 对全部五条下游通道和上游响应检查背压期间稳定性。
    reg hold_aw = 0, hold_w = 0, hold_ar = 0;
    reg [1:0] hold_r=0;
    reg [1:0] hold_b = 0;
    reg [63:0] previous_aw, previous_ar;
    reg [144:0] previous_w;
    reg [138:0] previous_r [0:1];
    reg [9:0] previous_b [0:1];
    wire [63:0] aw_payload = {m_awaddr, m_awid, m_awlen, m_awsize, m_awburst, m_awlock, m_awcache, m_awqos, m_awprot};
    wire [63:0] ar_payload = {m_araddr, m_arid, m_arlen, m_arsize, m_arburst, m_arlock, m_arcache, m_arqos, m_arprot};
    always @(posedge clk) begin
        if (rst_n) begin
            if (hold_aw && (!m_awvalid || aw_payload !== previous_aw)) $fatal(1, "AW停顿不稳定");
            if (hold_w && (!m_wvalid || {m_wdata,m_wstrb,m_wlast} !== previous_w)) $fatal(1, "W停顿不稳定");
            if (hold_ar && (!m_arvalid || ar_payload !== previous_ar)) $fatal(1, "AR停顿不稳定");
            for (integer q=0;q<2;q++) if (hold_r[q] && (!rvalid[q] || {rdata[q],rid[q],rresp[q],rlast[q]} !== previous_r[q])) $fatal(1, "R停顿不稳定");
            for (integer p = 0; p < 2; p++)
                if (hold_b[p] && (!bvalid[p] || {bid[p],bresp[p]} !== previous_b[p])) $fatal(1, "B停顿不稳定");
        end
        hold_aw <= rst_n && m_awvalid && !m_awready; previous_aw <= aw_payload;
        hold_w <= rst_n && m_wvalid && !m_wready; previous_w <= {m_wdata,m_wstrb,m_wlast};
        hold_ar <= rst_n && m_arvalid && !m_arready; previous_ar <= ar_payload;

        for (integer p = 0; p < 2; p++) begin
            hold_r[p]<=rst_n && rvalid[p] && !rready[p]; previous_r[p]<={rdata[p],rid[p],rresp[p],rlast[p]};
            hold_b[p] <= rst_n && bvalid[p] && !bready[p]; previous_b[p] <= {bid[p],bresp[p]};
        end
    end

    task automatic write_request(input integer p, input reg [31:0] address,
        input reg [7:0] id, input integer beats, size, input reg [1:0] burst,
        input reg locked, input reg [1:0] response, input reg reaches_ddr);
        integer old_forwarded, current_address, next_address;
        reg [15:0] mask;
        reg [127:0] data_value;
        begin
            old_forwarded = forwarded[p];
            @(negedge clk);
            awaddr[p] = address; awid[p] = id; awlen[p] = beats-1; awsize[p] = size;
            awburst[p] = burst; awlock[p] = locked;
            awcache[p] = p ? 4'h0 : 4'h3; awqos[p] = p ? 4'h2 : 4'h7; awprot[p] = p ? 3'h0 : 3'h5;
            expect_write[p]=reaches_ddr; awvalid[p] = 1; bready[p] = 0;
            fork
                begin
                    do @(posedge clk); while (!awready[p]);
                    @(negedge clk); awvalid[p] = 0;
                end
                begin
                    // W可以早于AW握手，互连必须保持归属且不能混写。
                    current_address = address;
                    for (integer beat = 0; beat < beats; beat++) begin
                        next_address = (current_address & ~((1 << size)-1)) + (1 << size);
                        mask = 0; data_value = 0;
                        for (integer lane = 0; lane < 16; lane++) begin
                            data_value[lane*8 +: 8] = id + beat*17 + lane;
                            if ((current_address & ~15)+lane >= current_address &&
                                (current_address & ~15)+lane < next_address && (lane+beat+1)%3 != 0) mask[lane] = 1;
                        end
                        wdata[p] = data_value; wstrb[p] = mask; wlast[p] = beat == beats-1; wvalid[p] = 1;
                        do @(posedge clk); while (!wready[p]);
                        if (reaches_ddr)
                            for (integer lane = 0; lane < 16; lane++)
                                if (mask[lane]) expected[(current_address & ~15)+lane] = data_value[lane*8 +: 8];
                        @(negedge clk); wvalid[p] = 0;
                        current_address = next_address;
                        repeat ((beat+p)%3) @(negedge clk);
                    end
                end
            join
            wait (bvalid[p]);
            repeat (4) @(negedge clk);
            if (bid[p] !== id || bresp[p] !== response) $fatal(1, "B返回错误 p=%0d id=%x resp=%x", p, bid[p], bresp[p]);
            bready[p] = 1;
            @(posedge clk); @(negedge clk); bready[p] = 0;
            if (forwarded[p] != old_forwarded + int'(reaches_ddr)) $fatal(1, "错误请求泄漏或合法请求丢失");
            checks++;
        end
    endtask

    task automatic read_request(input integer p, input reg [31:0] address, input reg [7:0] id,
        input integer beats, size, input reg [1:0] burst, input reg locked,
        input reg [1:0] response, input reg reaches_ddr);
        integer old_forwarded, current_address;
        reg [7:0] wanted;
        begin
            old_forwarded = read_forwarded[p];
            @(negedge clk);
            araddr[p] = address; arid[p] = id; arlen[p] = beats-1; arsize[p] = size; arburst[p] = burst;
            arlock[p] = locked; arcache[p] = 3; arqos[p] = 6; arprot[p] = 5; expect_read[p]=reaches_ddr; arvalid[p] = 1; rready[p] = 0;
            do @(posedge clk); while (!arready[p]);
            @(negedge clk); arvalid[p] = 0;
            current_address = address;
            for (integer beat = 0; beat < beats; beat++) begin
                wait (rvalid[p]);
                repeat (3) @(negedge clk);
                if (rid[p] !== id || rresp[p] !== response || rlast[p] !== (beat == beats-1)) $fatal(1, "R响应ID/状态/拍数错误");
                for (integer lane = 0; lane < 16; lane++) begin
                    wanted = 0;
                    if (reaches_ddr && expected.exists((current_address & ~15)+lane)) wanted = expected[(current_address & ~15)+lane];
                    if (rdata[p][lane*8 +: 8] !== wanted) $fatal(1, "读数据错误 addr=%x lane=%0d", current_address, lane);
                end
                rready[p] = 1;
                @(posedge clk); @(negedge clk); rready[p] = 0;
                current_address = (current_address & ~((1 << size)-1)) + (1 << size);
            end
            if (read_forwarded[p] != old_forwarded + int'(reaches_ddr)) $fatal(1, "AR请求泄漏或丢失");
            checks++;
        end
    endtask

    initial begin
        awvalid = 0; wvalid = 0; wlast = 0; bready = 0; awlock = 0;
        arvalid[0] = 0; rready[0] = 0; araddr[0] = 0; arid[0] = 0; arlen[0] = 0; arsize[0] = 4;
        arburst[0] = 1; arlock[0] = 0; arcache[0] = 0; arqos[0] = 0; arprot[0] = 0;
        for (integer p = 0; p < 2; p++) begin
            expect_write[p]=1; expect_read[p]=1; arvalid[p]=0; rready[p]=0; araddr[p]=0; arid[p]=0; arlen[p]=0; arsize[p]=4;
            arburst[p]=1; arlock[p]=0; arcache[p]=0; arqos[p]=0; arprot[p]=0; read_forwarded[p]=0;
            awaddr[p] = 0; awid[p] = 0; awlen[p] = 0; awsize[p] = 4; awburst[p] = 1;
            awcache[p] = 0; awqos[p] = 0; awprot[p] = 0; wdata[p] = 0; wstrb[p] = 0; forwarded[p] = 0;
        end
        repeat (4) @(negedge clk); rst_n = 1;
        fork
            for (integer i = 0; i < 16; i++) write_request(0, 32'h1000+i*128, 8'h80+i, 4, 4, 1, 0, 0, 1);
            for (integer i = 0; i < 16; i++) write_request(1, 32'h3000+i*128, 8'h10+i, 4, 4, 1, 0, 0, 1);
            for (integer i = 0; i < 8; i++) read_request(0, 32'h5000+i*128, 8'he0+i, 8, 4, 1, 0, 0, 1);
            for (integer i = 0; i < 8; i++) read_request(1,32'h6000+i*128,8'h10+i,8,4,1,0,0,1);
        join
        for (integer i = 0; i < 16; i++) begin
            read_request(0, 32'h1000+i*128, 8'hf0+i, 4, 4, 1, 0, 0, 1);
            read_request(0, 32'h3000+i*128, 8'hb0+i, 4, 4, 1, 0, 0, 1);
        end
        // 非对齐首拍、窄传输、4KiB边界、256拍和物理窗口的最后一个字节。
        write_request(0, 32'h6ff2, 8'hab, 7, 1, 1, 0, 0, 1);
        read_request(0, 32'h6ff2, 8'hdb, 7, 1, 1, 0, 0, 1);
        write_request(0, 32'h7fff, 8'hf7, 1, 4, 1, 0, 0, 1);
        read_request(0, 32'h7fff, 8'h87, 1, 4, 1, 0, 0, 1);
        write_request(1, 32'h0fffffff, 8'h03, 1, 0, 1, 0, 0, 1);
        read_request(0, 32'h0fffffff, 8'hff, 1, 0, 1, 0, 0, 1);
        write_request(0, 32'h8000, 8'ha5, 256, 4, 1, 0, 0, 1);
        read_request(0, 32'h8000, 8'hf5, 256, 4, 1, 0, 0, 1);
        // 地址别名、地址回绕、跨页和当前系统不支持的属性均在互连终止。
        write_request(0, 32'h10001000, 8'hf1, 4, 4, 1, 0, 3, 0);
        read_request(0, 32'h10001000, 8'hf2, 4, 4, 1, 0, 3, 0);
        write_request(1, 32'hfffffff0, 8'h01, 2, 4, 1, 0, 3, 0);
        read_request(0, 32'hfffffff0, 8'hf3, 2, 4, 1, 0, 3, 0);
        write_request(0, 32'h0ffffff0, 8'hb1, 2, 4, 1, 0, 3, 0);
        read_request(0, 32'h0ffffff0, 8'hb2, 2, 4, 1, 0, 3, 0);
        write_request(0, 32'h1ff0, 8'hb3, 2, 4, 1, 0, 3, 0);
        read_request(0, 32'h1ff0, 8'hb4, 2, 4, 1, 0, 3, 0);
        for (integer kind = 0; kind < 4; kind++) begin
            write_request(0, 32'h1000, 8'hc0+kind, 4, kind == 3 ? 5 : 4, kind < 2 ? kind*2 : 1, kind == 2, 3, 0);
            read_request(0, 32'h1000, 8'hd0+kind, 4, kind == 3 ? 5 : 4, kind < 2 ? kind*2 : 1, kind == 2, 3, 0);
        end
        for (integer error_code = 2; error_code <= 3; error_code++) begin
            inject_bresp = error_code; inject_rresp = error_code;
            write_request(0, 32'ha000, 8'hb5, 2, 4, 1, 0, error_code, 1);
            read_request(0, 32'ha000, 8'hd5, 2, 4, 1, 0, error_code, 1);
        end
        inject_bresp = 0; inject_rresp = 0; inject_bad_bid = 1; inject_bad_rid = 1;
        write_request(1, 32'ha100, 8'h05, 2, 4, 1, 0, 2, 1);
        read_request(0, 32'ha100, 8'hd6, 2, 4, 1, 0, 2, 1);
        inject_bad_bid = 0; inject_bad_rid = 0;
        // Reset while the new W stage owns a beat and DDR is backpressured.
        @(negedge clk); pause_w=1;
        awaddr[0]=32'hb300; awlen[0]=0; awsize[0]=4; awburst[0]=1; awlock[0]=0; awvalid[0]=1;
        do @(posedge clk); while(!awready[0]);
        @(negedge clk); awvalid[0]=0; wdata[0]=128'hfeed; wstrb[0]=16'hffff; wlast[0]=1; wvalid[0]=1;
        do @(posedge clk); while(!wready[0]);
        @(negedge clk); wvalid[0]=0;
        repeat(4) @(negedge clk);
        if(!m_wvalid || m_wready) $fatal(1,"full W stage reset was not exercised");
        rst_n=0;
        repeat(4) @(negedge clk);
        if(m_wvalid || bvalid) $fatal(1,"W stage survived reset");
        pause_w=0; rst_n=1; checks++;
        write_request(0,32'hb300,8'haf,2,4,1,0,0,1);
        read_request(0,32'hb300,8'hbf,2,4,1,0,0,1);
        // 联动复位取消尚未被DDR接收的地址；随后重新提交。
        @(negedge clk); pause_aw = 1; awvalid[0] = 1; awaddr[0] = 32'hb000;
        awlen[0] = 0; awsize[0] = 4; awburst[0] = 1; awlock[0] = 0;
        wait (m_awvalid); repeat (5) @(negedge clk);
        rst_n = 0; awvalid = 0;
        repeat (4) @(negedge clk); pause_aw = 0; rst_n = 1;
        write_request(0, 32'hb000, 8'ha8, 2, 4, 1, 0, 0, 1);
        read_request(0, 32'hb000, 8'hf8, 2, 4, 1, 0, 0, 1);
        // W中途、B等待接收、R等待接收时联动复位；已写入的字节不会回滚。
        for (integer phase = 0; phase < 3; phase++) begin
            @(negedge clk);
            if (phase < 2) begin
                awaddr[0] = 32'hb100+phase*32; awlen[0] = phase == 0 ? 1 : 0;
                awsize[0] = 4; awburst[0] = 1; awlock[0] = 0; awvalid[0] = 1;
                do @(posedge clk); while (!awready[0]);
                @(negedge clk); awvalid[0] = 0;
                wdata[0] = 128'h40+phase; wstrb[0] = 1; wlast[0] = phase == 1; wvalid[0] = 1;
                do @(posedge clk); while (!wready[0]);
                expected[28'hb100+phase*32] = 8'h40+phase;
                @(negedge clk); wvalid[0] = 0;
                if (phase == 1) wait (bvalid[0]);
            end else begin
                araddr[0] = 32'hb000; arlen[0] = 1; arsize[0] = 4; arburst[0] = 1; arlock[0] = 0; arvalid[0] = 1;
                do @(posedge clk); while (!arready[0]);
                @(negedge clk); arvalid[0] = 0;
                wait (rvalid[0]);
            end
            repeat (4) @(negedge clk); rst_n = 0;
            repeat (4) @(negedge clk);
            if (m_awvalid || m_wvalid || m_arvalid || bvalid || rvalid[0]) $fatal(1, "复位后存在旧事务响应");
            rst_n = 1; checks++;
            write_request(0, 32'hb200+phase*32, 8'hb8+phase, 2, 4, 1, 0, 0, 1);
            read_request(0, 32'hb200+phase*32, 8'he8+phase, 2, 4, 1, 0, 0, 1);
        end
        foreach (expected[address]) if (ram.peek(address) !== expected[address]) $fatal(1, "最终内存比对失败");
        foreach (ram.memory[address]) if (!expected.exists(address)) $fatal(1, "写入未授权字节");
        if(expected_wbeats.size()) $fatal(1,"accepted W beats remained at completion");
        if (contentions == 0 || read_contentions == 0 || overlap == 0 || peak_reads<2 || peak_writes<2) $fatal(1, "未覆盖仲裁竞争或并行读写");
        $display("SHARED_AXI_PASS checks=%0d grants=%0d simultaneous_requests=%0d read_write_overlap=%0d read_contentions=%0d peak_reads=%0d peak_writes=%0d", checks, grants, contentions, overlap, read_contentions,peak_reads,peak_writes);
        done = 1; $finish;
    end
    initial begin #2000000; $fatal(1, "共享AXI测试超时"); end
endmodule
`default_nettype wire
