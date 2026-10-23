`timescale 1ns/1ps
module cache_policy_tb;
    reg clk=0,rst_n=0,done=0;
    always #5 clk=~clk;
    reg invalidate=0,clear_fault=0,enable=1,prefetch_enable=0,prefetch_block=0;
    reg [31:0] lock_base=0,lock_limit=0,req_limit=32'h10000,req_version=1;
    reg [15:0] prefetch_budget=0,req_asset=1;
    reg [1:0] req_format=0;
    reg req_valid=0; reg [27:0] req_addr=0;
    reg [2:0] req_len=0;
    wire req_ready,response_valid,response_error,response_last,idle,fault;
    wire [127:0] response_data,rdata;
    wire [27:0] araddr; wire [7:0] arlen;
    wire arvalid,arready,rvalid,rlast,rready;
    reg [1:0] injected_error=0;
    wire [31:0] requests,hits,misses,replacements,prefetches,useful,source_bytes;
    texture_cache dut(.*,.rresp(injected_error),.rid(4'd3));
    reg stall=0,reading=0;
    reg [27:0] cursor;
    integer remaining=0,transactions=0,checks=0,previous,base_pref;
    integer cycles=0,first_word_cycles=0,hot_latency_min=1000,hot_latency_max=0;
    always @(posedge clk) cycles++;
    assign arready=!stall && !reading;
    assign rvalid=reading;
    assign rlast=remaining==1;
    function automatic [127:0] pattern(input [27:0] address);
        for(integer n=0;n<16;n++) pattern[n*8+:8]=(address+n)^(address>>8);
    endfunction
    assign rdata=pattern(cursor);
    always @(posedge clk) if(rst_n) begin
        if(arvalid && arready) begin
            reading<=1; cursor<=araddr; remaining<=arlen+1; transactions++;
            if((araddr&4095)+(arlen+1)*16>4096) $fatal(1,"4K crossing");
        end
        if(rvalid && rready) begin
            cursor<=cursor+16; remaining<=remaining-1;
            if(rlast) reading<=0;
        end
    end
    task automatic drain;
        @(negedge clk); wait(idle); @(negedge clk);
    endtask
    task automatic command(input bit flush);
        drain(); invalidate=flush; clear_fault=1;
        @(negedge clk); invalidate=0; clear_fault=0;
    endtask
    task automatic fetch(input [27:0] address,input bit error_expected=0);
        @(negedge clk); wait(req_ready); req_addr=address; req_valid=1;
        @(negedge clk); req_valid=0;
        wait(response_valid); @(negedge clk);
        if(!response_last || response_error!==error_expected || (!error_expected && response_data!==pattern(address&28'hffffff0)))
            $fatal(1,"data/error mismatch address=%x",address);
        checks++;
    endtask
    task automatic fetch_stream(input [27:0] address,input integer words,input bit error_expected=0);
        integer received,accepted_cycle;
        @(negedge clk); wait(req_ready);
        req_addr=address; req_len=words-1; req_valid=1;
        @(negedge clk); req_valid=0; received=0; accepted_cycle=cycles;
        do begin
            @(negedge clk);
            if(response_valid) begin
                if(received==0) first_word_cycles=cycles-accepted_cycle;
                if(response_error!==error_expected ||
                   (!error_expected && response_data!==pattern(address+received*16)) ||
                   response_last!==(error_expected || received==words-1))
                    $fatal(1,"stream mismatch address=%x word=%0d/%0d",address,received,words);
                received++;
            end
        end while(!(response_valid && response_last));
        if(received!=(error_expected ? 1 : words)) $fatal(1,"stream length");
        req_len=0; checks++;
    endtask
    initial begin
        repeat(4) @(negedge clk); rst_n=1;
        lock_base='h1000; lock_limit='h1100; command(1);
        fetch('h1000); fetch('h1080); drain(); previous=transactions;
        fetch('h9000); fetch('h9080); drain();
        if(transactions!=previous+2 || source_bytes!=288) $fatal(1,"locked collision must use single-word reads");
        previous=transactions; fetch('h1000); fetch('h1080); drain();
        if(transactions!=previous || replacements!=0) $fatal(1,"pinned line evicted");
        req_version=2; fetch('h1000); drain(); previous=transactions;
        req_version=1; fetch('h1000); drain();
        if(transactions!=previous) $fatal(1,"version collision evicted lock");
        lock_base=0; lock_limit=0; command(1); fetch('h9000); drain();
        if(source_bytes!=128) $fatal(1,"invalidate did not release lock");

        prefetch_enable=1; prefetch_budget=1; command(1);
        fetch('h2000); drain();
        if(prefetches!=1 || source_bytes!=256) $fatal(1,"prefetch allowance");
        previous=transactions; fetch('h2080); drain();
        if(transactions!=previous || useful!=1) $fatal(1,"prefetch not useful");
        fetch('h2100); drain();
        if(prefetches!=1) $fatal(1,"budget exceeded");
        command(0); fetch('h2100); drain();
        if(prefetches!=2) $fatal(1,"budget did not reload");

        prefetch_block=1; command(1); fetch('h3000); drain();
        if(prefetches!=0 || source_bytes!=128) $fatal(1,"pressure did not suppress prefetch");
        prefetch_block=0; fetch('h3000); drain();
        if(prefetches!=1) $fatal(1,"prefetch did not resume");
        command(1); fetch('h3800); stall=1;
        wait(arvalid); @(negedge clk); prefetch_block=1;
        repeat(4) begin @(negedge clk); if(!arvalid || araddr!='h3880) $fatal(1,"withdrawn prefetch AR"); end
        stall=0; drain();
        if(fault || source_bytes!=256) $fatal(1,"inflight prefetch not drained");

        prefetch_block=0; lock_base='h4000; lock_limit='h4080; command(1);
        req_limit='h4080; fetch('h4000); drain();
        req_asset=2; fetch('h3f80); drain();
        previous=transactions; req_asset=1; fetch('h4000); drain();
        if(transactions!=previous) $fatal(1,"prefetch replaced pinned line");
        lock_base=0; lock_limit=0; prefetch_budget=0; command(1);
        fetch('h4000); drain(); if(prefetches!=0) $fatal(1,"zero budget");
        injected_error=2; fetch('h5000,1); drain();
        if(!fault) $fatal(1,"missing error latch");
        injected_error=0; command(0); fetch('h5000); drain();
        if(fault) $fatal(1,"fault recovery");
        // Counters are checked after completed transactions, independently of
        // the internal event pipeline. A conflict must count exactly once.
        prefetch_enable=0; command(1);
        fetch('h1000); fetch('h1000); fetch('h9000); drain();
        if(requests!=3 || misses!=2 || hits!=1 || replacements!=1 || source_bytes!=256)
            $fatal(1,"demand hit/miss/replacement counters");
        command(1); fetch('h9080); drain();
        prefetch_enable=1; prefetch_budget=1; command(0);
        fetch('h1000); drain();
        if(replacements!=1 || prefetches!=1 || requests!=2 || misses!=2)
            $fatal(1,"prefetch replacement counter");
        fetch('h1080); drain();
        if(hits!=1 || useful!=1 || replacements!=1)
            $fatal(1,"prefetched hit counters");
        command(1);
        if(requests || hits || misses || replacements || prefetches || useful || source_bytes)
            $fatal(1,"counter invalidation");
        // Every legal line offset/length, with cold and hot data, exercises the
        // synchronous RAM stream independently of the scene row-loader.
        for(integer offset=0;offset<8;offset++) begin
            for(integer words=1;words<=8-offset;words++) begin
                command(1); fetch_stream('h6000+offset*16,words); drain();
                previous=transactions; fetch_stream('h6000+offset*16,words); drain();
                if(first_word_cycles<hot_latency_min) hot_latency_min=first_word_cycles;
                if(first_word_cycles>hot_latency_max) hot_latency_max=first_word_cycles;
                if(transactions!=previous || requests!=words*2 || hits!=words*2-1 || misses!=1 || source_bytes!=128)
                    $fatal(1,"stream lookup/counters");
            end
        end
        enable=0; command(1); fetch_stream('h6080,8); drain();
        if(source_bytes!=128 || requests!=8 || misses!=8) $fatal(1,"uncached stream");
        enable=1; lock_base='h1000; lock_limit='h1080; command(1);
        fetch_stream('h1000,8); fetch_stream('h9000,8); drain(); previous=transactions;
        fetch_stream('h1000,8); drain();
        if(transactions!=previous || replacements) $fatal(1,"stream evicted pinned line");
        lock_base=0; lock_limit=0; command(1); injected_error=2;
        fetch_stream('h7000,8,1); drain();
        injected_error=0; command(0); fetch_stream('h7000,8); drain();
        if(fault) $fatal(1,"stream error recovery");
        $display("CACHE_STREAM_PASS all_line_offsets_lengths uncached pinned error_recovery");
        $display("CACHE_LATENCY hot_first_word_min=%0d hot_first_word_max=%0d samples=36",hot_latency_min,hot_latency_max);
        $display("CACHE_PASS requests_checked=%0d lock/budget/pressure/inflight/error",checks);
        done=1; $finish;
    end
    initial begin #200000; $fatal(1,"cache policy timeout"); end
endmodule
