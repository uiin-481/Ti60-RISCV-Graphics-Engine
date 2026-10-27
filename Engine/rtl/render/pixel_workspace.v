`default_nettype none
// Rectangular copies and scenes execute one command at a time. Their temporary
// pixels share these eight banks; the command owner selects the ports upstream.
// 工作区分两半，各8个像素银行×16字。端口A（读写）位于half一半，端口B只读另一半，
// 复制核心借此让下一组装载与本组写出并行。场景引擎只用端口A，half固定为0。
module pixel_workspace (
    input wire clk,
    input wire half,
    input wire read_enable,
    input wire [3:0] read_address,
    input wire read_enable_b,
    input wire [3:0] read_address_b,
    input wire [7:0] write_enable,
    input wire [31:0] write_address,
    input wire [127:0] write_data,
    output wire [127:0] read_data,
    output wire [127:0] read_data_b
);
    // 同步读出后按读时刻的半区选择，与原单半区时序相同。
    reg half_q;
    always @(posedge clk) half_q<=half;
    wire [127:0] part_q [0:1];
    genvar part, bank;
    generate for(part=0;part<2;part=part+1) begin: parts
        wire own_a=half==part;
        for(bank=0;bank<8;bank=bank+1) begin: banks
            reg [15:0] data [0:15];
            reg [15:0] read_q;
            always @(posedge clk) begin
                if(own_a ? read_enable : read_enable_b)
                    read_q<=data[own_a ? read_address : read_address_b];
                if(own_a && write_enable[bank])
                    data[write_address[bank*4+:4]]<=write_data[bank*16+:16];
            end
            assign part_q[part][bank*16+:16]=read_q;
        end
    end endgenerate
    assign read_data=half_q ? part_q[1] : part_q[0];
    assign read_data_b=half_q ? part_q[0] : part_q[1];
endmodule
`default_nettype wire
