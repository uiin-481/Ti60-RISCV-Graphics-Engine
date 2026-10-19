`default_nettype none
// Rectangular copies and scenes execute one command at a time. Their temporary
// pixels share these eight banks; the command owner selects the ports upstream.
module pixel_workspace (
    input wire clk,
    input wire read_enable,
    input wire [3:0] read_address,
    input wire [7:0] write_enable,
    input wire [31:0] write_address,
    input wire [127:0] write_data,
    output wire [127:0] read_data
);
    genvar bank;
    generate for(bank=0;bank<8;bank=bank+1) begin: banks
        reg [15:0] data [0:15];
        reg [15:0] read_q;
        always @(posedge clk) begin
            if(read_enable) read_q<=data[read_address];
            if(write_enable[bank])
                data[write_address[bank*4+:4]]<=write_data[bank*16+:16];
        end
        assign read_data[bank*16+:16]=read_q;
    end endgenerate
endmodule
`default_nettype wire
