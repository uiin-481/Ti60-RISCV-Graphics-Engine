`timescale 1ns/1ps
`default_nettype none
`include "engine_regs.vh"
module render_stress_tb #(parameter CORE_CLOCK_HZ=100000000);
    `include "stress_config.vh"
    localparam READ_PORTS=2,LOAD_PROGRAM=0;
    reg clk=0,rst_n=0;
    always #(500000000.0/CORE_CLOCK_HZ) clk=~clk;
    reg psel=0,penable=0,pwrite=0;
    reg [15:0] paddr=0;
    reg [31:0] pwdata=0;
    wire pready,pslverr;
    wire [31:0] prdata;
    `include "axi_shared_bus.svh"
    wire [27:0] engine_read_addr,engine_addr;
    wire [3:0] engine_read_id,engine_id;
    assign araddr[1]={4'b0,engine_read_addr}; assign arid[1]={4'b0,engine_read_id};
    assign awaddr[1]={4'b0,engine_addr}; assign awid[1]={4'b0,engine_id};
    assign arlock[1]=0; assign arcache[1]=0; assign arqos[1]=0; assign arprot[1]=0;
    assign awlock[1]=0; assign awcache[1]=0; assign awqos[1]=0; assign awprot[1]=0;
    Engine engine (
        .display_pressure(1'b0),.clk(clk),.rst_n(rst_n),.paddr(paddr),.psel(psel),
        .render_busy(),.render_completed(),.render_result(),
        .penable(penable),.pwrite(pwrite),.pwdata(pwdata),.prdata(prdata),.pready(pready),.pslverr(pslverr),
        .m_axi_arid(engine_read_id),.m_axi_araddr(engine_read_addr),.m_axi_arlen(arlen[1]),
        .m_axi_arsize(arsize[1]),.m_axi_arburst(arburst[1]),.m_axi_arvalid(arvalid[1]),
        .m_axi_arready(arready[1]),.m_axi_rdata(rdata[1]),.m_axi_rid(rid[1][3:0]),
        .m_axi_rresp(rresp[1]),.m_axi_rvalid(rvalid[1]),.m_axi_rlast(rlast[1]),.m_axi_rready(rready[1]),
        .m_axi_awid(engine_id),.m_axi_awaddr(engine_addr),.m_axi_awlen(awlen[1]),
        .m_axi_awsize(awsize[1]),.m_axi_awburst(awburst[1]),.m_axi_awvalid(awvalid[1]),
        .m_axi_awready(awready[1]),.m_axi_wdata(wdata[1]),.m_axi_wstrb(wstrb[1]),.m_axi_wlast(wlast[1]),
        .m_axi_wvalid(wvalid[1]),.m_axi_wready(wready[1]),.m_axi_bid(bid[1][3:0]),
        .m_axi_bresp(bresp[1]),.m_axi_bvalid(bvalid[1]),.m_axi_bready(bready[1])
    );
    task automatic apb_write(input [15:0] address,input [31:0] data);
        integer access_cycles;
        @(negedge clk); paddr=address; pwdata=data; pwrite=1; psel=1; penable=0;
        @(negedge clk); penable=1;
        access_cycles=0;
        do begin @(posedge clk); access_cycles++; if(access_cycles>128) $fatal(1,"APB_TIMEOUT"); end while(!pready);
        if( pslverr) $fatal(1,"APB write error");
        @(negedge clk); psel=0; penable=0; pwrite=0;
    endtask
    task automatic apb_read(input [15:0] address,output [31:0] data);
        integer access_cycles;
        @(negedge clk); paddr=address; pwrite=0; psel=1; penable=0;
        @(negedge clk); penable=1;
        access_cycles=0;
        do begin @(posedge clk); access_cycles++; if(access_cycles>128) $fatal(1,"APB_TIMEOUT"); end while(!pready);
        if( pslverr) $fatal(1,"APB read error");
        data=prdata;
        @(negedge clk); psel=0; penable=0;
    endtask
    reg [7:0] initial_memory[0:MEMORY_BYTES-1],expected[0:MEMORY_BYTES-1];
    integer cycles=0,started,case_index,f,scanned,fixture,count,refs,stalled,cold;
    integer old_reads,old_writes,old_bytes,old_hits;
    integer state_cycles[0:48];
    reg profiling=0;
    reg [31:0] token,value;
    reg active_stall=0,hold_aw=0,hold_ar=0,hold_w=0;
    reg [47:0] saved_aw,saved_ar;
    reg [144:0] saved_w;
    string filename;
    always @(negedge clk) begin
        pause_aw=active_stall && ((cycles&127)<32);
        pause_w=pause_aw; pause_ar=pause_aw; pause_r=pause_aw;
    end
    always @(posedge clk) begin
        cycles++;
        if(profiling) state_cycles[engine.u_scene.state]++;
        if(rst_n) begin
            if(hold_aw && (!awvalid[1] || {awid[1],awaddr[1],awlen[1]}!==saved_aw)) $fatal(1,"unstable AW");
            if(hold_ar && (!arvalid[1] || {arid[1],araddr[1],arlen[1]}!==saved_ar)) $fatal(1,"unstable AR");
            if(hold_w && (!wvalid[1] || {wdata[1],wstrb[1],wlast[1]}!==saved_w)) $fatal(1,"unstable W");
            if(awvalid[1] && awready[1] && (awaddr[1]<TARGET || awaddr[1]+(awlen[1]+1)*16>TARGET_LIMIT)) $fatal(1,"write out of target");
        end
        hold_aw<=rst_n && awvalid[1] && !awready[1]; saved_aw<={awid[1],awaddr[1],awlen[1]};
        hold_ar<=rst_n && arvalid[1] && !arready[1]; saved_ar<={arid[1],araddr[1],arlen[1]};
        hold_w<=rst_n && wvalid[1] && !wready[1]; saved_w<={wdata[1],wstrb[1],wlast[1]};
    end
    initial begin
        awvalid[0]=0; awaddr[0]=0; awid[0]=0; awlen[0]=0; awsize[0]=4; awburst[0]=1;
        awlock[0]=0; awcache[0]=0; awqos[0]=0; awprot[0]=0;
        wvalid[0]=0; wlast[0]=0; wdata[0]=0; wstrb[0]=0; bready[0]=1;
        arvalid[0]=0; araddr[0]=0; arid[0]=0; arlen[0]=0; arsize[0]=4; arburst[0]=1;
        arlock[0]=0; arcache[0]=0; arqos[0]=0; arprot[0]=0; rready[0]=1;
        repeat(5) @(negedge clk); rst_n=1;
        apb_write(`ENGINE_REG_WINDOW_BASE,TARGET); apb_write(`ENGINE_REG_WINDOW_LIMIT,TARGET_LIMIT);
        apb_write(`ENGINE_REG_SRC_WINDOW_BASE,SOURCE_BASE); apb_write(`ENGINE_REG_SRC_WINDOW_LIMIT,SOURCE_LIMIT);
        apb_write(`ENGINE_REG_DST,TARGET); apb_write(`ENGINE_REG_DST_STRIDE,STRIDE);
        apb_write(`ENGINE_REG_DST_SURFACE_WIDTH,WIDTH); apb_write(`ENGINE_REG_DST_SURFACE_HEIGHT,HEIGHT);
        apb_write(`ENGINE_REG_WIDTH,WIDTH); apb_write(`ENGINE_REG_HEIGHT,HEIGHT);
        apb_write(`ENGINE_REG_DST_X,0); apb_write(`ENGINE_REG_DST_Y,0); apb_write(`ENGINE_REG_COLOR,16'h0841);
        apb_write(`ENGINE_REG_ASSETS,ASSETS_BASE); apb_write(`ENGINE_REG_ASSET_COUNT,4);
        apb_write(`ENGINE_REG_INSTANCES,INSTANCES_BASE); apb_write(`ENGINE_REG_TILE_HEADERS,TILE_HEADERS_BASE);
        apb_write(`ENGINE_REG_TILE_REFS,TILE_REFS_BASE); apb_write(`ENGINE_REG_SCENE_FLAGS,0);
        apb_write(`ENGINE_REG_OP,6);
        f=$fopen("fixtures/cases.txt","r"); if(!f) $fatal(1,"missing cases");
        for(case_index=0;case_index<CASES;case_index++) begin
            scanned=$fscanf(f,"%d %d %d %d %d",fixture,count,refs,stalled,cold);
            if(scanned!=5) $fatal(1,"truncated cases");
            filename=$sformatf("fixtures/initial_%0d.mem",fixture); $readmemh(filename,initial_memory);
            filename=$sformatf("fixtures/expected_%0d.mem",fixture); $readmemh(filename,expected);
            for(integer i=0;i<MEMORY_BYTES;i++) ram.memory[i]=initial_memory[i];
            active_stall=stalled;
            if(cold) ram.random_state=32'h7a63f591 ^ case_index;
            apb_write(`ENGINE_REG_ERROR_CLEAR,1); apb_write(`ENGINE_REG_CACHE_CONTROL,cold ? 7 : 3);
            apb_write(`ENGINE_REG_INSTANCE_COUNT,count); apb_write(`ENGINE_REG_REF_COUNT,refs);
            old_reads=ram.reads; old_writes=ram.writes; old_bytes=engine.cache_bytes; old_hits=engine.cache_hits;
            for(integer i=0;i<49;i++) state_cycles[i]=0;
            profiling=1;
            started=cycles; apb_write(`ENGINE_REG_SUBMIT,1); apb_read(`ENGINE_REG_ACCEPTED,token);
            do begin
                apb_read(`ENGINE_REG_COMPLETED,value);
                if(cycles-started>10000000) $fatal(1,"stress command timeout case=%0d",case_index);
            end while(value!=token);
            apb_read(`ENGINE_REG_RESULT,value); if(value!=0) $fatal(1,"render failed case=%0d result=%0d",case_index,value);
            profiling=0;
            $display("STRESS_METRIC case=%0d cycles=%0d reads=%0d writes=%0d texture_bytes=%0d hits=%0d",case_index,
                cycles-started,ram.reads-old_reads,ram.writes-old_writes,engine.cache_bytes-old_bytes,engine.cache_hits-old_hits);
            $display("STRESS_PROFILE case=%0d draw=%0d row_wait=%0d metadata_read=%0d write=%0d clear=%0d",case_index,
                state_cycles[22],state_cycles[20],state_cycles[35]+state_cycles[36],
                state_cycles[26]+state_cycles[27]+state_cycles[29]+state_cycles[30]+state_cycles[31]+state_cycles[37]+state_cycles[41],
                state_cycles[3]);
            for(integer i=0;i<MEMORY_BYTES;i++)
                if(ram.peek(i)!==expected[i]) $fatal(1,"stress pixel/guard case=%0d address=%x got=%x expected=%x",case_index,i,ram.peek(i),expected[i]);
        end
        $fclose(f);
        $display("STRESS_PASS frames=%0d pixels=%0d",CASES,CASES*WIDTH*HEIGHT); $finish;
    end
    initial begin #(64'd60000000000); $fatal(1,"stress simulated-time timeout"); end
endmodule
`default_nettype wire
