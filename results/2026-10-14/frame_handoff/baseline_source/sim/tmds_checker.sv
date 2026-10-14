`timescale 1ns/1ps
`default_nettype none
// 独立反解实际TMDS字，验证RGB/同步信号对齐、控制码、直流平衡和板级反相。
module tmds_checker (
    input wire pixel_clk,rst_n,de,hsync,vsync,
    input wire [23:0] rgb,
    input wire [9:0] data0,data1,data2,clock_word,
    input wire tx_oe,tx_reset,
    output integer checked_pixels=0, checked_controls=0
);
    reg [23:0] rgb_history[0:2];
    reg [2:0] de_history=0,hs_history=0,vs_history=0,valid_history=0;
    integer balance[0:2];
    function automatic [7:0] decode(input [9:0] symbol);
        reg [7:0] q;
        q=symbol[9] ? ~symbol[7:0] : symbol[7:0];
        decode[0]=q[0];
        for (integer i=1;i<8;i++) decode[i]=symbol[8] ? q[i]^q[i-1] : ~(q[i]^q[i-1]);
    endfunction
    function automatic [9:0] control(input bit c1,c0);
        case ({c1,c0})
            0: control=10'b1101010100;
            1: control=10'b0010101011;
            2: control=10'b0101010100;
            3: control=10'b1010101011;
        endcase
    endfunction
    always @(posedge pixel_clk) begin
        if (!rst_n) begin
            de_history=0; hs_history=0; vs_history=0; valid_history=0;
            for(integer i=0;i<3;i++) begin rgb_history[i]=0; balance[i]=0; end
        end else begin
            rgb_history[2]=rgb_history[1]; rgb_history[1]=rgb_history[0]; rgb_history[0]=rgb;
            de_history={de_history[1:0],de}; hs_history={hs_history[1:0],hsync};
            vs_history={vs_history[1:0],vsync}; valid_history={valid_history[1:0],1'b1};
            #0.1;
            if (tx_oe && valid_history[2]) begin
                reg [9:0] code[0:2];
                code[0]=~data0; code[1]=~data1; code[2]=~data2;
                if (tx_reset || clock_word!==~10'b1111100000) $fatal(1,"TMDS时钟字/串行器复位错误");
                if (de_history[2]) begin
                    if ({decode(code[2]),decode(code[1]),decode(code[0])}!==rgb_history[2])
                        $fatal(1,"TMDS反解与扫描像素不一致");
                    checked_pixels++;
                    for(integer i=0;i<3;i++) begin
                        balance[i]+=2*$countones(code[i])-10;
                        if (balance[i]<-8 || balance[i]>8) $fatal(1,"TMDS直流偏置超界");
                    end
                end else begin
                    if (code[0]!==control(vs_history[2],hs_history[2]) ||
                        code[1]!==control(0,0) || code[2]!==control(0,0))
                        $fatal(1,"TMDS控制码/同步信号对齐错误");
                    checked_controls++;
                    for(integer i=0;i<3;i++) balance[i]=0;
                end
            end
        end
    end
endmodule
`default_nettype wire
