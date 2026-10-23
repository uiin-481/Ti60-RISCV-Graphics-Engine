`timescale 1ns/1ps
`default_nettype none
`include "engine_regs.vh"
module scene_tb;
    `include "scene_config.vh"
    localparam READ_PORTS=2;
    reg clk=0, rst_n=0;
    always #5 clk=~clk;
    reg psel=0, penable=0, pwrite=0;
    reg [15:0] paddr=0;
    reg [31:0] pwdata=0;
    wire pready, pslverr;
    wire [31:0] prdata;
    localparam LOAD_PROGRAM=0;
    `include "axi_shared_bus.svh"
    wire [27:0] engine_read_addr;
    wire [3:0] engine_read_id;
    assign araddr[1]={4'b0,engine_read_addr};
    assign arid[1]={4'b0,engine_read_id};
    assign arlock[1]=0; assign arcache[1]=0; assign arqos[1]=0; assign arprot[1]=0;
    wire [27:0] engine_addr;
    wire [3:0] engine_id;
    assign awaddr[1] = {4'b0, engine_addr};
    assign awid[1] = {4'b0, engine_id};

    assign awlock[1] = 0;
    assign awcache[1] = 0;
    assign awqos[1] = 0;
    assign awprot[1] = 0;

    Engine engine (
        .display_pressure(1'b0),
        .clk(clk), .rst_n(rst_n), .paddr(paddr), .psel(psel),
        .render_busy(), .render_completed(), .render_result(),
        .penable(penable), .pwrite(pwrite), .pwdata(pwdata),
        .prdata(prdata), .pready(pready), .pslverr(pslverr),
        .m_axi_arid(engine_read_id), .m_axi_araddr(engine_read_addr), .m_axi_arlen(arlen[1]),
        .m_axi_arsize(arsize[1]), .m_axi_arburst(arburst[1]), .m_axi_arvalid(arvalid[1]),
        .m_axi_arready(arready[1]), .m_axi_rdata(rdata[1]), .m_axi_rid(rid[1][3:0]),
        .m_axi_rresp(rresp[1]), .m_axi_rvalid(rvalid[1]), .m_axi_rlast(rlast[1]), .m_axi_rready(rready[1]),
        .m_axi_awid(engine_id), .m_axi_awaddr(engine_addr),
        .m_axi_awlen(awlen[1]), .m_axi_awsize(awsize[1]),
        .m_axi_awburst(awburst[1]), .m_axi_awvalid(awvalid[1]),
        .m_axi_awready(awready[1]), .m_axi_wdata(wdata[1]),
        .m_axi_wstrb(wstrb[1]), .m_axi_wlast(wlast[1]),
        .m_axi_wvalid(wvalid[1]), .m_axi_wready(wready[1]),
        .m_axi_bid(bid[1][3:0]), .m_axi_bresp(bresp[1]),
        .m_axi_bvalid(bvalid[1]), .m_axi_bready(bready[1])
    );
    task automatic apb_write(input [15:0] address, input [31:0] data, input bit error_expected=0);
        integer access_cycles;
        @(negedge clk); paddr=address; pwdata=data; pwrite=1; psel=1; penable=0;
        @(negedge clk); penable=1;
        access_cycles=0;
        do begin @(posedge clk); access_cycles++; if(access_cycles>128) $fatal(1,"APB_TIMEOUT"); end while(!pready);
        if ( pslverr!==error_expected) $fatal(1,"APB写错误");
        @(negedge clk); psel=0; penable=0; pwrite=0;
    endtask
    task automatic apb_read(input [15:0] address, output [31:0] data);
        integer access_cycles;
        @(negedge clk); paddr=address; pwrite=0; psel=1; penable=0;
        @(negedge clk); penable=1;
        access_cycles=0;
        do begin @(posedge clk); access_cycles++; if(access_cycles>128) $fatal(1,"APB_TIMEOUT"); end while(!pready);
        if ( pslverr) $fatal(1,"APB读错误");
        data=prdata;
        @(negedge clk); psel=0; penable=0;
    endtask

    reg [7:0] initial_memory[0:MEMORY_BYTES-1], expected[0:MEMORY_BYTES-1];
    reg [31:0] value, token, old_token, op, cache_control, instance_count, reference_count, scene_flags;
    integer f, scanned, case_index, cases=11, checks=0;
    integer started, cycles=0, old_bytes, old_hits, old_reads, old_writes;
    integer max_pair_run=0, pair_run=0, overlapped_hits=0;
    integer row_overlaps=0, pack_run=0, max_pack_run=0, descriptor_hits=0, reference_reuses=0;
    integer write_pack_overlaps=0, transparent_rows=0;
    integer bytes_by_case[0:10], writes_by_case[0:10];
    reg done=0, texture_error=0;
    reg [31:0] previous_completed=0;
    reg hold_aw=0, hold_ar=0, hold_w=0;
    reg [47:0] saved_aw, saved_ar;
    reg [144:0] saved_w;
    string filename;
    always @(posedge clk) begin
        cycles++;
        if(rst_n) begin
            if(hold_aw && (!awvalid[1] || {awid[1],awaddr[1],awlen[1]}!==saved_aw)) $fatal(1,"unstable AW");
            if(hold_ar && (!arvalid[1] || {arid[1],araddr[1],arlen[1]}!==saved_ar)) $fatal(1,"unstable AR");
            if(hold_w && (!wvalid[1] || {wdata[1],wstrb[1],wlast[1]}!==saved_w)) $fatal(1,"unstable W");
            if(engine.completed!=previous_completed && engine.completed!=previous_completed+1) $fatal(1,"completion skipped queued token");
            if(engine.accepted-engine.completed!=engine.count) $fatal(1,"queue accounting");
            if(engine.u_scene.state==22) begin pair_run++; if(pair_run>max_pair_run) max_pair_run=pair_run; end
            else pair_run=0;
            if(engine.u_scene.pack_state==2) begin
                pack_run++; if(pack_run>max_pack_run) max_pack_run=pack_run;
                if(engine.u_scene.state>=29 && engine.u_scene.state<=31) write_pack_overlaps++;
            end
            else pack_run=0;
            if(engine.u_scene.state==22 && engine.u_scene.row_request && engine.u_scene.cache_ready) row_overlaps++;
            if(engine.u_scene.state==20 && engine.u_scene.row_ready[engine.u_scene.draw_bank] &&
               !engine.u_scene.row_visible[engine.u_scene.draw_bank]) transparent_rows++;
            if(engine.u_scene.pack_state==2 && engine.u_scene.write_ready[engine.u_scene.pack_bank])
                $fatal(1,"overwrite unacknowledged write row");
            if(engine.u_scene.state==40 && engine.u_scene.descriptor_valid[engine.u_scene.asset_id[4:0]] &&
               engine.u_scene.descriptor_q[271:256]==engine.u_scene.asset_id) descriptor_hits++;
            if(engine.u_scene.state==6 && engine.u_scene.ref_line_valid &&
               engine.u_scene.ref_line_address==(engine.u_scene.ref_address[27:0]&28'hffffff0)) reference_reuses++;
            if(engine.u_scene.row_response && !engine.u_scene.cache_error && engine.u_scene.row_ready[engine.u_scene.load_bank])
                $fatal(1,"overwrite unread row");
            if(engine.u_scene.cache.fs==2 && engine.u_scene.cache.ls==2 &&
               engine.u_scene.cache.tag_valid && engine.u_scene.cache.tag_q==engine.u_scene.cache.tag &&
               !engine.u_scene.cache.blocked_bank) overlapped_hits++;
            if(awvalid[1] && awready[1] && (awaddr[1]<32'h10000 || awaddr[1]+(awlen[1]+1)*16>TARGET_LIMIT))
                $fatal(1,"write outside target allocation");
            if(arvalid[1] && arready[1] && (araddr[1]<32'h1000 || araddr[1]+(arlen[1]+1)*16>TARGET_LIMIT))
                $fatal(1,"read outside authorized allocations: %x",araddr[1]);
        end
        previous_completed<=engine.completed;
        hold_aw<=rst_n && awvalid[1] && !awready[1]; saved_aw<={awid[1],awaddr[1],awlen[1]};
        hold_ar<=rst_n && arvalid[1] && !arready[1]; saved_ar<={arid[1],araddr[1],arlen[1]};
        hold_w<=rst_n && wvalid[1] && !wready[1]; saved_w<={wdata[1],wstrb[1],wlast[1]};
    end
    always @(negedge clk) inject_rresp=texture_error && m_araddr>=32'h4000 && m_araddr<32'h8000 ? 2 : 0;
    task automatic wait_command(input [31:0] expected_result);
        apb_read(`ENGINE_REG_ACCEPTED,token);
        started=cycles;
        do begin
            apb_read(`ENGINE_REG_COMPLETED,value);
            if(cycles-started>1000000) $fatal(1,"scene timeout state=%0d cache=%0d/%0d",engine.u_scene.state,engine.u_scene.cache.fs,engine.u_scene.cache.ls);
        end while(value!=token);
        apb_read(`ENGINE_REG_RESULT,value);
        if(value!==expected_result) $fatal(1,"case=%0d result=%0d expected=%0d",case_index,value,expected_result);
        checks++;
    endtask
    task automatic load_case(input integer n);
        filename=$sformatf("../scene_fixtures/initial_%0d.mem",n); $readmemh(filename,initial_memory);
        filename=$sformatf("../scene_fixtures/expected_%0d.mem",n); $readmemh(filename,expected);
        for(integer i=0;i<MEMORY_BYTES;i++) ram.memory[i]=initial_memory[i];
    endtask
    task automatic compare_image;
        for(integer i=0;i<MEMORY_BYTES;i++)
            if(ram.peek(i)!==expected[i]) $fatal(1,"case=%0d pixel/guard mismatch address=%x got=%x expected=%x",case_index,i,ram.peek(i),expected[i]);
        checks++;
    endtask
    task automatic scene_parameters(input [31:0] count, refs_count);
        apb_write(`ENGINE_REG_DST,32'h10000);
        apb_write(`ENGINE_REG_DST_STRIDE,STRIDE);
        apb_write(`ENGINE_REG_DST_SURFACE_WIDTH,WIDTH); apb_write(`ENGINE_REG_DST_SURFACE_HEIGHT,HEIGHT);
        apb_write(`ENGINE_REG_WIDTH,WIDTH); apb_write(`ENGINE_REG_HEIGHT,HEIGHT);
        apb_write(`ENGINE_REG_DST_X,0); apb_write(`ENGINE_REG_DST_Y,0);
        apb_write(`ENGINE_REG_COLOR,16'h0841);
        apb_write(`ENGINE_REG_ASSETS,32'h1000); apb_write(`ENGINE_REG_ASSET_COUNT,4);
        apb_write(`ENGINE_REG_INSTANCES,32'h1100); apb_write(`ENGINE_REG_INSTANCE_COUNT,count);
        apb_write(`ENGINE_REG_TILE_HEADERS,32'h1200); apb_write(`ENGINE_REG_TILE_REFS,32'h1300);
        apb_write(`ENGINE_REG_REF_COUNT,refs_count);
    endtask
    initial begin
        awvalid[0]=0; awaddr[0]=0; awid[0]=0; awlen[0]=0; awsize[0]=4; awburst[0]=1;
        awlock[0]=0; awcache[0]=0; awqos[0]=0; awprot[0]=0;
        wvalid[0]=0; wlast[0]=0; wdata[0]=0; wstrb[0]=0; bready[0]=1;
        arvalid[0]=0; araddr[0]=0; arid[0]=0; arlen[0]=0; arsize[0]=4; arburst[0]=1;
        arlock[0]=0; arcache[0]=0; arqos[0]=0; arprot[0]=0; rready[0]=1;
        repeat(5) @(negedge clk); rst_n=1;
        apb_write(`ENGINE_REG_WINDOW_BASE,32'h10000); apb_write(`ENGINE_REG_WINDOW_LIMIT,TARGET_LIMIT);
        apb_write(`ENGINE_REG_SRC_WINDOW_BASE,32'h1000); apb_write(`ENGINE_REG_SRC_WINDOW_LIMIT,32'h10000);
        f=$fopen("../scene_fixtures/cases.txt","r");
        if(!f) $fatal(1,"missing fixtures");
        for(case_index=0;case_index<cases;case_index++) begin
            scanned=$fscanf(f,"%h %h %h %h %h",op,cache_control,instance_count,reference_count,scene_flags);
            if(scanned!=5) $fatal(1,"truncated case");
            load_case(case_index);
            apb_write(`ENGINE_REG_ERROR_CLEAR,1); apb_write(`ENGINE_REG_CACHE_CONTROL,cache_control);
            scene_parameters(instance_count,reference_count);
            apb_write(`ENGINE_REG_SCENE_FLAGS,scene_flags);
            old_bytes=engine.cache_bytes; old_hits=engine.cache_hits; old_reads=ram.reads; old_writes=ram.writes;
            if(op==5) begin apb_write(`ENGINE_REG_OP,1); apb_write(`ENGINE_REG_SUBMIT,1); end
            apb_write(`ENGINE_REG_OP,op); apb_write(`ENGINE_REG_SUBMIT,1);
            wait_command(0); compare_image();
            bytes_by_case[case_index]=engine.cache_bytes-old_bytes;
            writes_by_case[case_index]=ram.writes-old_writes;
            $display("SCENE_CASE %0d bytes=%0d hits=%0d reads=%0d writes=%0d cycles=%0d",case_index,bytes_by_case[case_index],engine.cache_hits-old_hits,ram.reads-old_reads,writes_by_case[case_index],cycles-started);
            if(case_index==0) begin
                // Switch scene -> copy -> next scene without reset. The copy
                // spans every workspace bank and checks destination guards.
                for(integer i=0;i<MEMORY_BYTES;i++) expected[i]=ram.peek(i);
                for(integer i=0;i<256;i++) expected[32'h10006+i]=ram.peek(32'h8002+i);
                apb_write(`ENGINE_REG_OP,`ENGINE_OP_COPY);
                apb_write(`ENGINE_REG_SRC,32'h8002); apb_write(`ENGINE_REG_DST,32'h10006);
                apb_write(`ENGINE_REG_SRC_STRIDE,256); apb_write(`ENGINE_REG_DST_STRIDE,256);
                apb_write(`ENGINE_REG_WIDTH,128); apb_write(`ENGINE_REG_HEIGHT,1);
                apb_write(`ENGINE_REG_SRC_SURFACE_WIDTH,128); apb_write(`ENGINE_REG_SRC_SURFACE_HEIGHT,1);
                apb_write(`ENGINE_REG_DST_SURFACE_WIDTH,128); apb_write(`ENGINE_REG_DST_SURFACE_HEIGHT,1);
                apb_write(`ENGINE_REG_SRC_X,0); apb_write(`ENGINE_REG_SRC_Y,0);
                apb_write(`ENGINE_REG_SUBMIT,1); wait_command(0); compare_image();
                $display("WORKSPACE_PASS scene_to_copy");
            end
            if(case_index==1) $display("WORKSPACE_PASS copy_to_scene");
        end
        $fclose(f);
        if(bytes_by_case[2]>=bytes_by_case[1] || bytes_by_case[4]>=bytes_by_case[3] ||
           writes_by_case[3]>=writes_by_case[1] || max_pair_run<16 || engine.cache_useful==0)
            $fatal(1,"optimization paths not exercised");
        // IDs 0 and 32 collide in descriptor RAM. Three distinct destinations
        // expose either a missing tag comparison or a stale cached descriptor.
        load_case(0); scene_parameters(3,3);
        apb_write(`ENGINE_REG_ASSETS,32'h2000); apb_write(`ENGINE_REG_ASSET_COUNT,33);
        apb_write(`ENGINE_REG_INSTANCES,32'h2800); apb_write(`ENGINE_REG_TILE_HEADERS,32'h2900);
        apb_write(`ENGINE_REG_TILE_REFS,32'h2a00); apb_write(`ENGINE_REG_SCENE_FLAGS,0);
        apb_write(`ENGINE_REG_OP,6); apb_write(`ENGINE_REG_CACHE_CONTROL,7);
        for(integer i=0;i<32;i++) begin ram.memory[32'h2000+i]=0; ram.memory[32'h2400+i]=0; end
        ram.memory[32'h2001]=8'h70; ram.memory[32'h2400]=8'h80; ram.memory[32'h2401]=8'h70;
        ram.memory[32'h2004]=16; ram.memory[32'h2404]=16;
        ram.memory[32'h2008]=1; ram.memory[32'h2408]=1;
        ram.memory[32'h200a]=1; ram.memory[32'h240a]=1;
        ram.memory[32'h200f]=255; ram.memory[32'h240f]=255;
        ram.memory[32'h2010]=1; ram.memory[32'h2410]=1;
        ram.memory[32'h7000]=0; ram.memory[32'h7001]=8'hf8;
        ram.memory[32'h7080]=8'he0; ram.memory[32'h7081]=8'h07;
        for(integer i=0;i<48;i++) ram.memory[32'h2800+i]=0;
        for(integer i=0;i<3;i++) begin
            ram.memory[32'h2800+i*16]=i; ram.memory[32'h2804+i*16]=i==1 ? 32 : 0;
            ram.memory[32'h2808+i*16]=i;
            for(integer b=0;b<4;b++) ram.memory[32'h2a00+i*4+b]=b==0 ? i : 0;
        end
        for(integer i=0;i<((WIDTH+`ENGINE_LAYOUT_TILE_SIZE-1)/`ENGINE_LAYOUT_TILE_SIZE)*
            ((HEIGHT+`ENGINE_LAYOUT_TILE_SIZE-1)/`ENGINE_LAYOUT_TILE_SIZE)*8;i++) ram.memory[32'h2900+i]=0;
        ram.memory[32'h2904]=3;
        for(integer i=0;i<MEMORY_BYTES;i++) expected[i]=ram.peek(i);
        for(integer y=0;y<HEIGHT;y++) for(integer x=0;x<WIDTH;x++) begin
            expected[32'h10000+y*STRIDE+x*2]=8'h41;
            expected[32'h10001+y*STRIDE+x*2]=8'h08;
        end
        expected[32'h10000]=0; expected[32'h10001]=8'hf8;
        expected[32'h10002]=8'he0; expected[32'h10003]=8'h07;
        expected[32'h10004]=0; expected[32'h10005]=8'hf8;
        apb_write(`ENGINE_REG_SUBMIT,1); wait_command(0); compare_image();
        // Same ID/version, but the next command's descriptor is now invalid.
        ram.memory[32'h2004]=8;
        apb_write(`ENGINE_REG_SUBMIT,1); wait_command(5);
        $display("METADATA_PASS descriptor_collision command_invalidation");
        apb_write(`ENGINE_REG_ERROR_CLEAR,1);
        // A full queue captures eight independent commands. One invalid middle
        // command must not be hidden by subsequent success or recycle early.
        pause_w=1;
        apb_read(`ENGINE_REG_COMPLETED,old_token);
        apb_write(`ENGINE_REG_WIDTH,1); apb_write(`ENGINE_REG_HEIGHT,1);
        apb_write(`ENGINE_REG_DST_SURFACE_WIDTH,1); apb_write(`ENGINE_REG_DST_SURFACE_HEIGHT,1);
        for(integer i=0;i<8;i++) begin
            apb_write(`ENGINE_REG_DST,32'h10000+i*16); apb_write(`ENGINE_REG_COLOR,16'h2000+i);
            apb_write(`ENGINE_REG_OP,i==2 ? 0 : 1); apb_write(`ENGINE_REG_SUBMIT,1);
        end
        apb_write(`ENGINE_REG_SUBMIT,1,1); apb_write(`ENGINE_REG_ERROR_CLEAR,1,1);
        apb_write(`ENGINE_REG_WINDOW_LIMIT,32'h11000,1); apb_write(`ENGINE_REG_CACHE_CONTROL,7,1);
        apb_read(`ENGINE_REG_QUEUE_LEVEL,value); if(value!=8) $fatal(1,"queue full count");
        apb_read(`ENGINE_REG_COMPLETED,value); if(value!=old_token) $fatal(1,"recycled before B");
        pause_w=0; wait_command(0);
        for(integer i=0;i<8;i++) if(i!=2 && {ram.peek(32'h10001+i*16),ram.peek(32'h10000+i*16)}!==(16'h2000+i)) $fatal(1,"queue snapshot");
        apb_read(`ENGINE_REG_ERROR_TOKEN,value); if(value!=old_token+3) $fatal(1,"first error token");
        apb_read(`ENGINE_REG_ERROR_RESULT,value); if(value!=1 || engine.render_result!=1) $fatal(1,"hidden frame error");
        // A malformed descriptor, unordered references, a source AXI error and
        // a late write error all drain before completion. Then redraw normally.
        load_case(0); scene_parameters(12,64); apb_write(`ENGINE_REG_SCENE_FLAGS,0); apb_write(`ENGINE_REG_OP,6);
        ram.memory[32'h1014]=1;
        apb_write(`ENGINE_REG_ERROR_CLEAR,1); apb_write(`ENGINE_REG_SUBMIT,1); wait_command(5);
        load_case(0); ram.memory[32'h1304]=0;
        apb_write(`ENGINE_REG_SUBMIT,1); wait_command(5);
        load_case(0); apb_write(`ENGINE_REG_CACHE_CONTROL,7); texture_error=1;
        apb_write(`ENGINE_REG_SUBMIT,1); wait_command(3); texture_error=0;
        apb_write(`ENGINE_REG_ERROR_CLEAR,1); inject_bresp=2;
        apb_write(`ENGINE_REG_SUBMIT,1); wait_command(3); inject_bresp=0;
        load_case(0); apb_write(`ENGINE_REG_ERROR_CLEAR,1);
        apb_write(`ENGINE_REG_SUBMIT,1); wait_command(0); compare_image();
        // One PACK_FEED now copies eight pixels, so a full row takes TILE/8
        // cycles. Require the full-width path as well as real AXI overlap.
        if(row_overlaps==0 || max_pack_run<`ENGINE_LAYOUT_TILE_SIZE/8 || write_pack_overlaps==0 || transparent_rows==0 || descriptor_hits==0 || reference_reuses==0)
            $fatal(1,"new pipeline/metadata paths not exercised");
        $display("PIPELINE_PASS row_overlaps=%0d max_pack_run=%0d descriptor_hits=%0d reference_reuses=%0d",
            row_overlaps,max_pack_run,descriptor_hits,reference_reuses);
        $display("WRITE_PIPELINE_PASS overlap_cycles=%0d",write_pack_overlaps);
        $display("TRANSPARENT_ROW_PASS skipped=%0d",transparent_rows);
        $display("SCENE_PASS scenes=%0d checks=%0d max_pair_run=%0d overlapped_hits=%0d useful=%0d",cases,checks,max_pair_run,overlapped_hits,engine.cache_useful);
        done=1; $finish;
    end
    initial begin #200000000; $fatal(1,"global scene timeout"); end
endmodule
`default_nettype wire
