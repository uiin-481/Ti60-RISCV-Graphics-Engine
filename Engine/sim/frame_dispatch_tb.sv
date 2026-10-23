`timescale 1ns/1ps
`default_nettype none
module frame_dispatch_tb;
    reg clk=0;always #5 clk=!clk;
    reg rst_n=0;
    reg [15:0] s_paddr=0;
    reg s_psel=0,s_penable=0,s_pwrite=0;
    reg [31:0] s_pwdata=0;
    wire [31:0] s_prdata,m_pwdata;
    wire s_pready,s_pslverr,m_psel,m_penable,m_pwrite;
    wire [15:0] m_paddr;
    reg [31:0] m_prdata;
    wire m_pready;
    wire m_pslverr;
    reg render_busy=0;
    reg [31:0] render_completed=0;
    frame_dispatch dut(.*);
    integer cycles=0,waits=0,submits=0,publishes=0,flips=0,render_due=0,flip_due=0,release_due=0;
    reg [31:0] accepted=0,engine_error=0,op=0,base=32'h400000,limit=32'h400100;
    reg [31:0] pub_token=0,pub_id=0,presented=0,stamp=0,snapshot=0;
    reg back_available=1,inject_render_error=0,inject_apb_error=0;
    reg [15:0] setup_addr;
    reg [31:0] setup_data;
    reg setup_write;
    reg setup_seen=0;
    reg [31:0] engine_words [0:63];
    assign m_pready=waits==0;
    assign m_pslverr=inject_apb_error && m_paddr==16'h008c;
    always @* begin
        m_prdata=0;
        case(m_paddr)
            16'h0034:m_prdata=accepted;
            16'h0084:m_prdata=engine_error;
            16'h1008:m_prdata={30'b0,back_available,1'b1};
            16'h1028:m_prdata=base;
            16'h102c:m_prdata=limit;
            16'h100c:m_prdata=16;
            16'h1010:m_prdata=8;
            16'h101c:m_prdata=32;
            16'h1044:m_prdata=presented;
            16'h1048:m_prdata=stamp-100;
            16'h104c:m_prdata=1;
            16'h1050:m_prdata=stamp;
            16'h1054:m_prdata=1;
            16'h1068:m_prdata=74250000;
            16'h8010:m_prdata=32'h12ab34cd;
            default: if(m_paddr>=16'h2100 && m_paddr<16'h2180)
                m_prdata=snapshot*(1+(m_paddr-16'h2100)/4);
        endcase
    end
    always @(posedge clk) begin
        cycles<=cycles+1;
        if(!rst_n) begin
            waits<=0;submits<=0;publishes<=0;flips<=0;render_due<=0;flip_due<=0;release_due<=0;
            accepted<=0;engine_error<=0;render_busy<=0;render_completed<=0;
            op<=0;base<=32'h400000;limit<=32'h400100;back_available<=1;
            pub_token<=0;pub_id<=0;presented<=0;stamp<=0;snapshot<=0;setup_seen<=0;
        end else begin
            if(m_psel && !m_penable) begin
                setup_addr<=m_paddr;setup_data<=m_pwdata;setup_write<=m_pwrite;
                setup_seen<=1;waits<=cycles%4;
            end else if(waits!=0) waits<=waits-1;
            if(m_psel && m_penable) begin
                if(!setup_seen || m_paddr!==setup_addr || m_pwrite!==setup_write || m_pwdata!==setup_data)
                    $fatal(1,"APB setup/held signals violated");
                if(m_pready) begin
                    setup_seen<=0;
                    if(m_pwrite && !m_pslverr && m_paddr<256) engine_words[m_paddr[7:2]]<=m_pwdata;
                    if(m_pwrite && !m_pslverr) case(m_paddr)
                        16'h0010:op<=m_pwdata;
                        16'h0030:begin
                            if(!back_available) $fatal(1,"Rendered into display-owned buffer");
                            if(engine_words['h28/4]!=32 || engine_words['h50/4]!=16 || engine_words['h54/4]!=8 ||
                               engine_words['h2c/4]!=16'habcd || engine_words['h8c/4]!=32'h810000 ||
                               engine_words['h90/4]!=4 || engine_words['h94/4]!=32'h811000 ||
                               engine_words['h98/4]!=1 || engine_words['h9c/4]!=32'h812000 ||
                               engine_words['ha0/4]!=32'h813000 || engine_words['ha4/4]!=1)
                                $fatal(1,"Descriptor stream changed drawing parameters");
                            accepted<=accepted+1;submits<=submits+1;render_busy<=1;render_due<=cycles+500;
                        end
                        16'h007c:engine_error<=0;
                        16'h2030:snapshot<=cycles;
                        16'h1030:pub_token<=m_pwdata;
                        16'h1034:pub_id<=m_pwdata;
                        16'h1038:begin
                            if(render_busy || !back_available || engine_error ||
                                (m_pwdata==1 && pub_token!=render_completed)) $fatal(1,"Premature publication");
                            back_available<=0;publishes<=publishes+1;flip_due<=cycles+600;
                        end
                        default:begin end
                    endcase
                end
            end
            if(render_busy && cycles==render_due) begin
                render_busy<=0;render_completed<=accepted;
                if(inject_render_error) engine_error<=8;
            end
            if(flip_due!=0 && cycles==flip_due) begin
                presented<=pub_token;stamp<=cycles;flips<=flips+1;
                base<=base==32'h400000 ? 32'h200000 : 32'h400000;
                limit<=base==32'h400000 ? 32'h200100 : 32'h400100;
                release_due<=cycles+300;
            end
            if(release_due!=0 && cycles==release_due) back_available<=1;
        end
    end
    task access(input bit write_access,input [15:0] address,input [31:0] value,input bit error_expected,output [31:0] data);
        begin
            @(negedge clk);s_psel=1;s_penable=0;s_paddr=address;s_pwrite=write_access;s_pwdata=value;
            @(negedge clk);s_penable=1;
            do @(posedge clk);while(!s_pready);
            data=s_prdata;if(s_pslverr!==error_expected) $fatal(1,"APB error mismatch addr=%h err=%b expected=%b",address,s_pslverr,error_expected);
            @(negedge clk);s_psel=0;s_penable=0;s_pwrite=0;
        end
    endtask
    reg [31:0] value,discard;
    task wr(input [15:0] address,input [31:0] data);access(1,address,data,0,discard);endtask
    task rd(input [15:0] address,output [31:0] data);access(0,address,0,0,data);endtask
    task submit_frame(input [31:0] kind,input [31:0] id,input [31:0] address);
        integer i;reg [31:0] d;
        begin
            for(i=0;i<16;i=i+1) begin
                case(i)
                    0:d=kind;1:d=id;2:d=address;3:d=16;4:d=8;5:d=32;
                    6:d=16'habcd;7:d=32'h810000;8:d=4;9:d=32'h811000;
                    10:d=1;11:d=32'h812000;12:d=32'h813000;13:d=1;
                    default:d=0;
                endcase
                wr(16'h3100+i*4,d);
            end
            wr(16'h3010,1);
        end
    endtask
    task wait_result;
        begin
            value=0;
            while(!(value&2)) rd(16'h3008,value);
        end
    endtask
    task reset;
        begin
            @(negedge clk);rst_n=0;repeat(5) @(negedge clk);rst_n=1;
        end
    endtask
    initial begin
        repeat(5) @(negedge clk);rst_n=1;
        rd(16'h3000,value);if(value!=32'h4652414d) $fatal;
        submit_frame(0,101,0);submit_frame(1,102,0);
        // Full slots reject mutation, protected writes never reach peripherals.
        access(1,16'h3100,2,1,discard);access(1,16'h0030,1,1,discard);
        access(1,16'h2030,1,1,discard);
        repeat(12) begin rd(16'h8010,value);if(value!=32'h12ab34cd) $fatal;end
        // Leave CPU idle: both frames must progress through display without it.
        repeat(6000) @(negedge clk);
        if(flips!=2 || submits!=3 || dut.finished!=3) $fatal(1,"No autonomous two-frame progress flips=%0d submits=%0d done=%b",flips,submits,dut.finished);
        rd(16'h3200,value);if(value!=1) $fatal;
        rd(16'h3204,value);if(value!=101) $fatal;
        rd(16'h320c,value);if(value<500) $fatal;
        rd(16'h3220,value);if(value==0) $fatal;
        rd(16'h3240,value);if(value<500) $fatal;
        access(1,16'h3018,2,1,discard);wr(16'h3018,1);
        rd(16'h3204,value);if(value!=102) $fatal;
        wr(16'h3018,2);
        submit_frame(2,103,base);wait_result();
        rd(16'h320c,value);if(value!=0 || submits!=3 || flips!=3) $fatal(1,"CPU image used renderer");
        wr(16'h3018,3);
        inject_render_error=1;submit_frame(0,104,0);wait_result();
        rd(16'h3208,value);if(value!=8 || publishes!=3) $fatal(1,"Failed render was published");
        wr(16'h3018,4);rd(16'h3008,value);if(!(value&4) || (value&1)) $fatal;
        inject_render_error=0;reset();inject_apb_error=1;
        submit_frame(0,105,0);wait_result();rd(16'h3208,value);
        if(value!=32'h8001008c || publishes!=0) $fatal(1,"Peripheral APB error lost");
        inject_apb_error=0;reset();submit_frame(2,106,32'h123000);wait_result();rd(16'h3208,value);
        if(value!=32'h80000003 || publishes!=0) $fatal(1,"Wrong CPU target accepted");
        $display("FRAME_DISPATCH_PASS autonomous=2 direct_commands=2 cpu_image=1 ownership=checked apb_waits=checked error_cases=3");$finish;
    end
    initial begin #3000000;$fatal(1,"Timeout state=%0d",dut.state);end
endmodule
`default_nettype wire
