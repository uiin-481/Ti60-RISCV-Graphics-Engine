`timescale 1ns/1ps
module scanout_ownership_tb;
    reg clk=0,rst_n=0,configure=0;
    always #5 clk=~clk;
    reg [11:0] x=1,y=2;
    reg publish_valid=0,arready=0,rvalid=0,rlast=0;
    reg [31:0] buffer0=32'h1000,buffer1=32'h2000,buffer2=32'h3000,stride=32'd32;
    wire enabled,config_error,back_available,publish_ready,arvalid,rready;
    wire [31:0] back_base;
    wire [7:0] arlen;
    frame_scanout #(.H_ACTIVE(16),.V_ACTIVE(2),.FRAME_WIDTH(16),
        .FRAME_HEIGHT(2),.EXTERNAL_TIMING(1)) dut (
        .clk(clk),.rst_n(rst_n),.pixel_ce(1'b1),
        .zoom2x(1'b0),.half_height(1'b0),.ext_de(1'b0),
        .ext_hsync(1'b0),.ext_vsync(1'b0),.ext_x(x),.ext_y(y),
        .configure(configure),.buffer0(buffer0),.buffer1(buffer1),
        .buffer2(buffer2),.stride(stride),.initial_frame_id(32'd0),
        .enabled(enabled),.config_error(config_error),
        .publish_valid(publish_valid),.publish_token(32'd1),.publish_frame_id(32'd1),
        .render_busy(1'b0),.render_completed(32'd1),.render_result(32'd0),
        .publish_ready(publish_ready),.back_available(back_available),.back_base(back_base),
        .m_arvalid(arvalid),.m_arready(arready),.m_arlen(arlen),
        .m_rvalid(rvalid),.m_rlast(rlast),.m_rready(rready),
        .m_rdata(128'b0),.m_rid(4'b0),.m_rresp(2'b0)
    );
    integer beats;
    initial begin
        repeat(3) @(negedge clk);rst_n=1;configure=1;
        @(negedge clk);configure=0;buffer0=0;buffer1=0;buffer2=0;stride=0;
        wait(enabled || config_error);
        if(config_error) $fatal(1,"Valid surfaces rejected");
        wait(arvalid);
        @(negedge clk);x=0;
        @(negedge clk);x=1;
        if(!dut.flushing) $fatal(1,"Blanking drain was not entered");
        // A finished producer still owns buffer1 while an old front-buffer
        // read is stalled. Availability and publication readiness are distinct.
        publish_valid=1;
        repeat(8) begin
            @(negedge clk);
            if(!back_available || back_base!=32'h2000)
                $fatal(1,"Free drawing surface disappeared during blanking");
            if(publish_ready || dut.ready_count!=0)
                $fatal(1,"Publication crossed an unfinished scan drain");
        end
        beats=arlen+1;arready=1;
        @(negedge clk);arready=0;rvalid=1;
        for(integer beat=0;beat<beats;beat++) begin
            rlast=beat==beats-1;
            do @(posedge clk); while(!rready);
            @(negedge clk);
        end
        rvalid=0;rlast=0;
        do @(posedge clk); while(!publish_ready);
        @(negedge clk);publish_valid=0;
        if(dut.ready_count!=1 || !back_available || back_base!=32'h3000)
            $fatal(1,"Deferred publication did not transfer ownership exactly once");
        $display("SCANOUT_OWNERSHIP_PASS blanking_backpressure stable_back_buffer one_publication");
        $finish;
    end
    initial begin #10000;$fatal(1,"Ownership test timed out");end
endmodule
