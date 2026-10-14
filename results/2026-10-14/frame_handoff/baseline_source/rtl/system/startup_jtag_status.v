`default_nettype none
// Read-only USER1 subchannel 2. Sapphire uses subchannels 0 (command) and 1
// (response); its shift protocol is passed through without alteration.
// This monitor runs from TCK even while every system clock/reset is stopped.
module startup_jtag_status (
    input wire tck, tdi, enable, capture, shift,
    input wire cpu_tdo,
    input wire [12:0] status,
    output wire tdo
);
    (* async_reg = "true" *) reg [12:0] status_meta;
    (* async_reg = "true" *) reg [12:0] status_sync;
    reg [1:0] header;
    reg second_header_bit, header_done;
    reg [63:0] snapshot;
    wire [1:0] next_header={tdi,header[1]};
    always @(posedge tck) begin
        status_meta<=status;
        status_sync<=status_meta;
        if (enable) begin
            if (capture) begin
                second_header_bit<=0;
                header_done<=0;
                header<=0;
            end else if (shift) begin
                if (!header_done) begin
                    header<=next_header;
                    second_header_bit<=1;
                    if (second_header_bit) begin
                        header_done<=1;
                        if (next_header==2'b10)
                            snapshot<={32'h53544154,8'h01,11'b0,status_sync};
                    end
                end else if (header==2'b10) snapshot<={1'b0,snapshot[63:1]};
            end
        end
    end
    assign tdo=(enable && header_done && header==2'b10) ? snapshot[0] : cpu_tdo;
endmodule
`default_nettype wire
