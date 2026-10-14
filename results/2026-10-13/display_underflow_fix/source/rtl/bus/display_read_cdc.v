`default_nettype none
// 扫描器专用：单个在途INCR读突发，最多16拍。整突发完成后交接缓冲区。
// 同一双时钟RAM在交接前仅core域写，交接后仅pixel域读，最后一拍消费后才接受下一请求。
// 两侧必须联动复位；复位时DDR与仲裁器也必须清除在途事务。
module display_read_cdc (
    input wire pixel_clk, pixel_rst_n, core_clk, core_rst_n,
    input wire s_arvalid, output wire s_arready,
    input wire [27:0] s_araddr, input wire [3:0] s_arid,
    input wire [7:0] s_arlen, input wire [2:0] s_arsize, input wire [1:0] s_arburst,
    output wire s_rvalid, s_rlast, input wire s_rready,
    output wire [127:0] s_rdata, output wire [3:0] s_rid, output wire [1:0] s_rresp,
    output wire m_arvalid, input wire m_arready,
    output reg [27:0] m_araddr, output reg [3:0] m_arid,
    output reg [7:0] m_arlen, output reg [2:0] m_arsize, output reg [1:0] m_arburst,
    input wire m_rvalid, m_rlast, output wire m_rready,
    input wire [127:0] m_rdata, input wire [3:0] m_rid, input wire [1:0] m_rresp
);
    localparam P_IDLE=0, P_WAIT=1, P_LOAD=2, P_DATA=3;
    localparam C_IDLE=0, C_ADDR=1, C_DATA=2;
    reg [1:0] pixel_state, core_state;
    reg [44:0] request_hold;
    reg request_toggle, request_seen, complete_toggle;
    (* async_reg = "true" *) reg [1:0] request_sync, complete_sync;
    reg [4:0] write_index;
    reg [3:0] read_index;
    reg [134:0] burst_ram [0:15];
    reg [134:0] read_word;
    wire read_enable=pixel_state==P_LOAD || (pixel_state==P_DATA && s_rready && !s_rlast);
    wire [3:0] read_address=pixel_state==P_LOAD ? 4'd0 : read_index+4'd1;
    assign s_arready=pixel_rst_n && pixel_state==P_IDLE;
    assign s_rvalid=pixel_rst_n && pixel_state==P_DATA;
    assign {s_rlast,s_rresp,s_rid,s_rdata}=read_word;
    assign m_arvalid=core_rst_n && core_state==C_ADDR;
    assign m_rready=core_rst_n && core_state==C_DATA && write_index<16;
    always @(posedge core_clk)
        if (m_rvalid && m_rready)
            burst_ram[write_index[3:0]]<={m_rlast,m_rresp,m_rid,m_rdata};
    always @(posedge pixel_clk)
        if (read_enable) read_word<=burst_ram[read_address];
    always @(posedge pixel_clk or negedge pixel_rst_n) begin
        if (!pixel_rst_n) begin
            pixel_state<=P_IDLE; request_hold<=0; request_toggle<=0;
            complete_sync<=0; read_index<=0;
        end else begin
            complete_sync<={complete_sync[0],complete_toggle};
            case (pixel_state)
                P_IDLE: if (s_arvalid) begin
                    request_hold<={s_araddr,s_arid,s_arlen,s_arsize,s_arburst};
                    request_toggle<=!request_toggle; pixel_state<=P_WAIT;
                end
                P_WAIT: if (complete_sync[1]==request_toggle) pixel_state<=P_LOAD;
                P_LOAD: begin read_index<=0; pixel_state<=P_DATA; end
                P_DATA: if (s_rready) begin
                    if (s_rlast) pixel_state<=P_IDLE;
                    else read_index<=read_index+1'b1;
                end
            endcase
        end
    end
    always @(posedge core_clk or negedge core_rst_n) begin
        if (!core_rst_n) begin
            core_state<=C_IDLE; request_sync<=0; request_seen<=0; complete_toggle<=0;
            write_index<=0; m_araddr<=0; m_arid<=0; m_arlen<=0; m_arsize<=0; m_arburst<=0;
        end else begin
            request_sync<={request_sync[0],request_toggle};
            case (core_state)
                C_IDLE: if (request_sync[1]!=request_seen) begin
                    {m_araddr,m_arid,m_arlen,m_arsize,m_arburst}<=request_hold;
                    request_seen<=request_sync[1]; core_state<=C_ADDR;
                end
                C_ADDR: if (m_arready) begin write_index<=0; core_state<=C_DATA; end
                C_DATA: if (m_rvalid && m_rready) begin
                    write_index<=write_index+1'b1;
                    if (m_rlast) begin complete_toggle<=request_seen; core_state<=C_IDLE; end
                end
                default: core_state<=C_IDLE;
            endcase
        end
    end
endmodule
`default_nettype wire
