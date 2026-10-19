`timescale 1ns/1ps
`include "display_regs.vh"
module atomic_switch_tb;
    reg clk=0,rst_n=0;
    always #5 clk=~clk;
    reg [15:0] addr=0;reg [31:0] data=0;
    reg select=0,enable=0,writing=0;
    wire link_select=addr>=16'h0100;
    wire [31:0] display_read,link_read;
    wire ready,error,display_ready,display_error,link_ready,link_error;
    assign ready=link_select?link_ready:display_ready;
    assign error=link_select?link_error:display_error;
    reg render_busy=0;reg [31:0] completed=1;
    wire de,hs,vs,scan_enabled,frame_commit,frame_mode;
    wire [11:0] x,y;wire [23:0] rgb,wire_rgb;
    wire arvalid,rready;wire [27:0] araddr;wire [7:0] arlen;
    reg reading=0,rvalid=0,rlast=0;
    reg [27:0] read_address=0;reg [127:0] rdata=0;
    integer remaining=0;
    wire arready=!reading && !rvalid;
    function automatic [15:0] color(input [27:0] address);
        if(address<28'h2000) color=16'hf800;
        else if(address<28'h3000) color=((address-28'h2000)/32<4)?16'h07e0:16'hf81f;
        else color=16'h001f;
    endfunction
    always @(posedge clk) begin
        if(!rst_n) begin reading<=0;rvalid<=0;rlast<=0;remaining<=0;end
        else begin
            if(arvalid && arready) begin reading<=1;remaining<=arlen+1;read_address<=araddr;end
            if(reading && !rvalid) begin rvalid<=1;rlast<=remaining==1;rdata<={8{color(read_address)}};end
            if(rvalid && rready) begin
                rvalid<=0;remaining<=remaining-1;read_address<=read_address+16;
                if(remaining==1) reading<=0;
            end
        end
    end
    display_apb #(.H_ACTIVE(32),.H_FRONT(8),.H_SYNC(8),.H_BACK(32),
        .V_ACTIVE(8),.V_FRONT(1),.V_SYNC(1),.V_BACK(1),
        .FRAME_WIDTH(16),.FRAME_HEIGHT(8),.ALLOW_HALF_HEIGHT(1)) dut(
        .clk(clk),.rst_n(rst_n),.pixel_ce(1'b1),.paddr(addr),.psel(select&&!link_select),
        .penable(enable),.pwrite(writing),.pwdata(data),.prdata(display_read),.pready(display_ready),.pslverr(display_error),
        .scan_enabled(scan_enabled),.frame_commit(frame_commit),.frame_mode(frame_mode),
        .render_busy(render_busy),.render_completed(completed),.render_result(32'b0),
        .de(de),.hsync(hs),.vsync(vs),.rgb(rgb),.pixel_x(x),.pixel_y(y),.urgent(),
        .m_arvalid(arvalid),.m_arready(arready),.m_araddr(araddr),.m_arid(),.m_arlen(arlen),.m_arsize(),.m_arburst(),
        .m_rvalid(rvalid),.m_rlast(rlast),.m_rready(rready),.m_rdata(rdata),.m_rid(4'b0),.m_rresp(2'b0));
    video_link_tx tx(.clk(clk),.rst_n(rst_n),.de(de),.x(x),.y(y),.rgb_in(rgb),.rgb_out(wire_rgb),
        .scan_enabled(scan_enabled),.frame_commit(frame_commit),.frame_mode(frame_mode),
        .psel(select&&link_select),.penable(enable),.pwrite(writing),.paddr(addr),.pwdata(data),
        .prdata(link_read),.pready(link_ready),.pslverr(link_error));
    integer pixels=0,frames=0,commits=0,red=0,green=0,blue=0;
    reg [23:0] expected;
    always @(negedge clk) if(rst_n) begin
        if(frame_commit) commits++;
        if(de) begin
            if(x==0 && y==0) frames++;
            if(tx.mode!==frame_mode) $fatal(1,"Mode/header changed separately from pixels at %0d,%0d",x,y);
            case(dut.front_id)
                1: begin
                    if(tx.epoch!=1 || frame_mode) $fatal(1,"Old Demo metadata changed early");
                    expected=x<16?24'hff0000:24'b0;if(x<16)red++;
                end
                32'h80000002: begin
                    if(tx.epoch!=2 || !frame_mode) $fatal(1,"Game metadata not attached to frame");
                    expected=x<16 && y<4?24'h00ff00:24'b0;if(x<16&&y<4)green++;
                end
                3: begin
                    if(tx.epoch!=3 || frame_mode) $fatal(1,"New Demo metadata not attached to frame");
                    expected=x<16?24'h0000ff:24'b0;if(x<16)blue++;
                end
                default:$fatal(1,"Unexpected front identity %x",dut.front_id);
            endcase
            if(rgb!==expected || wire_rgb!==expected)
                $fatal(1,"Mixed/stale pixel frame=%x xy=%0d,%0d actual=%x expected=%x",dut.front_id,x,y,rgb,expected);
            pixels++;
        end
    end
    reg [31:0] value;
    task automatic access(input bit write,input [15:0] address,input [31:0] payload);
        @(negedge clk);select=1;enable=0;writing=write;addr=address;data=payload;
        @(negedge clk);enable=1;
        do @(posedge clk);while(!ready);
        if(error) $fatal(1,"APB error %x",address);
        value=link_select?link_read:display_read;
        @(negedge clk);select=0;enable=0;writing=0;
    endtask
    task automatic stage_link(input bit mode,input [23:0] epoch);
        access(1,'h104,mode);access(1,'h108,mode?0:32'h140011);access(1,'h10c,epoch);
    endtask
    task automatic publish(input [31:0] token,input [31:0] id);
        completed=token;
        access(1,'h30,token);access(1,'h34,id);access(1,'h38,1);
        wait(dut.presented_valid && dut.presented_token==token);
        access(1,'h80,token);
    endtask
    integer before_frames;
    initial begin
        repeat(4)@(negedge clk);rst_n=1;
        stage_link(0,1);
        access(1,'h14,'h1000);access(1,'h18,'h2000);access(1,'h7c,'h3000);
        access(1,'h1c,32);access(1,'h20,1);access(1,'h24,1);
        wait(frames>=2);
        // Hold a deliberately unfinished Game surface for multiple refreshes.
        access(1,'h10,4);stage_link(1,2);render_busy=1;
        access(0,'h84,0);if(value!=8) $fatal(1,"Staging exposed half-height old Demo");
        access(0,'h10c,0);if(value!=1) $fatal(1,"Staging exposed new HDMI mode");
        before_frames=frames;wait(frames>=before_frames+3);
        render_busy=0;publish(2,32'h80000002);
        access(0,'h84,0);if(value!=4) $fatal(1,"Game height not committed");
        // The lower half of the Game buffer is magenta stale data: never show it.
        access(1,'h10,8);stage_link(0,3);render_busy=1;
        access(0,'h84,0);if(value!=4) $fatal(1,"Staging exposed stale lower Game rows");
        access(0,'h10c,0);if(value!=2) $fatal(1,"Demo metadata committed before new pixels");
        before_frames=frames;wait(frames>=before_frames+3);
        render_busy=0;publish(3,3);
        before_frames=frames;wait(frames>=before_frames+2);
        access(0,'h84,0);if(value!=8) $fatal(1,"Demo height not committed");
        if(dut.underflow_frames || dut.read_errors || commits!=2 || red<256 || green<128 || blue<128)
            $fatal(1,"Incomplete pixel coverage or DMA error");
        $display("ATOMIC_SWITCH_PASS pixels=%0d old_demo=%0d old_game=%0d new_demo=%0d both_directions=pass mode_geometry_pixels=coherent",pixels,red,green,blue);
        $finish;
    end
    initial begin #2000000;$fatal(1,"Atomic switch timeout");end
endmodule
