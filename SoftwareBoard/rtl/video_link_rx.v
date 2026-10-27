`default_nettype none
module video_link_rx (
    input wire clk,rst_n,de,vsync,
    input wire [23:0] rgb,
    output reg [11:0] x,y,
    output reg valid,mode,
    output reg [22:0] config_word,
    output reg [23:0] details,style,
    output reg [23:0] epoch,frame_sequence,
    output reg [6:0] phase,
    output reg [31:0] errors,
    // 诊断：最近一次首行状态区的原始 240 位与首行 DE 长度（跨时钟只读，读数可能撕裂）
    output reg [239:0] raw_packet,
    output reg [11:0] first_line_length
);
    reg old_de,old_vs;
    reg [236:0] packet_prefix;
    wire [239:0] packet={{rgb[16],rgb[8],rgb[0]},packet_prefix};
    wire [23:0] words[0:9];
    for(genvar n=0;n<10;n=n+1) begin: packet_words
        assign words[n]=packet[n*24 +: 24];
    end
    wire [23:0] checksum=words[0]^words[1]^words[2]^words[3]^words[4]^words[5]^words[6]^words[7]^words[8];
    // Match demo_config_decode: scene 0 with the instance-rendering flag is
    // stress (32768 objects); all other scenes retain their 4096-object limit.
    wire stress_scene=words[3][16] && words[7][21:20]==0;
    always @(posedge clk or negedge rst_n) begin
        if(!rst_n) begin
            x<=0;y<=0;old_de<=0;old_vs<=0;packet_prefix<=0;
            valid<=0;mode<=0;config_word<=0;epoch<=0;frame_sequence<=0;phase<=0;errors<=0;
            details<=0;style<=0;raw_packet<=0;first_line_length<=0;
        end else begin
            old_de<=de;old_vs<=vsync;
            if(vsync && !old_vs) begin x<=0;y<=0;end
            else begin
                if(de) x<=x+1'b1;else x<=0;
                if(old_de && !de) y<=y+1'b1;
                if(old_de && !de && y==0) first_line_length<=x;
            end
            if(de && y==0 && x>=960 && x<1040) begin
                packet_prefix<={{rgb[16],rgb[8],rgb[0]},packet_prefix[236:3]};
                if(x==1039) begin
                raw_packet<=packet;
                if(words[0]==24'h534257 && words[9]==checksum && words[1][23:8]==16'h0005 &&
                        words[1][7:1]==0 && words[6]==24'h03c438 &&
                        words[3][23]==0 && words[3][21:20]!=3 &&
                        words[3][15:0]<=(stress_scene ? 32768 : 4096) && words[4]<128 &&
                        (words[1][0] || (words[7][9:0]>0 && words[7][9:0]<=768 &&
                         words[7][19:10]>0 && words[7][19:10]<=640))) begin
                    valid<=1;mode<=words[1][0];epoch<=words[2];config_word<=words[3][22:0];
                    phase<=words[4][6:0];frame_sequence<=words[5];
                    details<=words[7];style<=words[8];
                end else begin errors<=errors+1'b1;valid<=0;end
                end
            end
        end
    end
endmodule
`default_nettype wire
