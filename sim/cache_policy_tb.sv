`timescale 1ns/1ps
module cache_policy_tb;
    reg clk=0,rst_n=0,done=0;
    always #5 clk=~clk;
    reg invalidate=0,clear_fault=0,enable=1,prefetch_enable=0,prefetch_block=0;
    reg [31:0] lock_base=0,lock_limit=0,req_limit=32'h10000,req_version=1;
    reg [15:0] prefetch_budget=0,req_asset=1;
    reg [1:0] req_format=0;
    reg req_valid=0; reg [27:0] req_addr=0;
    wire req_ready,response_valid,response_error,idle,fault;
    wire [127:0] response_data,rdata;
    wire [27:0] araddr; wire [7:0] arlen;
    wire arvalid,arready,rvalid,rlast,rready;
    reg [1:0] injected_error=0;
    wire [31:0] requests,hits,misses,replacements,prefetches,useful,source_bytes;
    texture_cache dut(.*,.rresp(injected_error),.rid(4'd3));
    reg stall=0,reading=0;
    reg [27:0] cursor;
    integer remaining=0,transactions=0,checks=0,previous,base_pref;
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
        if(response_error!==error_expected || (!error_expected && response_data!==pattern(address&28'hffffff0)))
            $fatal(1,"data/error mismatch address=%x",address);
        checks++;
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
        $display("CACHE_PASS requests_checked=%0d lock/budget/pressure/inflight/error",checks);
        done=1; $finish;
    end
    initial begin #200000; $fatal(1,"cache policy timeout"); end
endmodule
