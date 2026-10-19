`default_nettype none
// Eight raw RGB888 pixels on active line 0. No framebuffer reads or DSPs.
// APB writes stage configuration; the matching completed frame commits it.
module video_link_tx (
    input wire clk, rst_n, de,
    input wire scan_enabled,frame_commit,frame_mode,
    input wire [11:0] x,y,
    input wire [23:0] rgb_in,
    output reg [23:0] rgb_out,
    input wire psel,penable,pwrite,
    input wire [15:0] paddr,
    input wire [31:0] pwdata,
    output reg [31:0] prdata,
    output wire pready,pslverr
);
    reg mode, shadow_mode, pending;
    reg [22:0] config_word,shadow_config;
    reg [23:0] epoch,shadow_epoch,frame_sequence;
    reg [7:0] phase_half;
    wire boundary=x==0 && y==1080;
    wire transfer=psel && penable;
    wire [23:0] fields [0:7];
    assign fields[0]=24'h534257;
    assign fields[1]={16'h0003,7'b0,mode};
    assign fields[2]=epoch;
    assign fields[3]={1'b0,config_word};
    assign fields[4]={17'b0,phase_half[7:1]};
    assign fields[5]=frame_sequence;
    assign fields[6]=24'h03c438; // 960x1080 transport container
    assign fields[7]=fields[0]^fields[1]^fields[2]^fields[3]^fields[4]^fields[5]^fields[6];
    assign pready=1;
    assign pslverr=transfer && ((paddr<16'h0100 || paddr>16'h011c || paddr[1:0]!=0) ||
        (pwrite && paddr!=16'h0104 && paddr!=16'h0108 && paddr!=16'h010c));
    always @* begin
        rgb_out=rgb_in;
        if(de && y==0 && x>=960 && x<968) rgb_out=fields[x[2:0]];
        prdata=0;
        case(paddr)
            16'h0100: prdata=32'h53425703;
            16'h0104: prdata={31'b0,mode};
            16'h0108: prdata={9'b0,config_word};
            16'h010c: prdata={8'b0,epoch};
            16'h0110: prdata=pending ? 32'b0 : {25'b0,phase_half[7:1]};
            16'h0114: prdata={8'b0,frame_sequence};
            16'h0118: prdata={31'b0,pending};
            16'h011c: prdata=1;
        endcase
    end
    always @(posedge clk or negedge rst_n) begin
        if(!rst_n) begin
            mode<=0;shadow_mode<=0;config_word<=0;shadow_config<=0;
            epoch<=0;shadow_epoch<=0;frame_sequence<=0;phase_half<=0;pending<=0;
        end else begin
            if(boundary) begin
                frame_sequence<=frame_sequence+1'b1;
                if(!config_word[22]) begin
                    case(config_word[21:20])
                        0: phase_half<=phase_half+1'b1;
                        1: phase_half<=phase_half+2'd2;
                        2: phase_half<=phase_half+3'd4;
                        default: begin end
                    endcase
                end
            end
            // A running scan changes layout only with a completed new surface.
            // Before scanning starts, initial metadata has no visible old frame.
            if(pending && (!scan_enabled || (frame_commit && frame_mode==shadow_mode))) begin
                mode<=shadow_mode;config_word<=shadow_config;epoch<=shadow_epoch;
                pending<=0;phase_half<=0;
            end
            if(transfer && pwrite && !pslverr) case(paddr)
                16'h0104: shadow_mode<=pwdata[0];
                16'h0108: shadow_config<=pwdata[22:0];
                16'h010c: begin shadow_epoch<=pwdata[23:0];pending<=1;end
            endcase
        end
    end
endmodule
`default_nettype wire
