`default_nettype none
// 扫描器专用：单个在途INCR读突发，返回数据通过16项异步FIFO流动。
// 请求描述符保持到最后一拍被像素域消费；接收和消费可以同时进行。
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
    reg request_toggle, request_seen;
    (* async_reg = "true" *) reg [1:0] request_sync;
    reg [4:0] write_binary,write_gray,read_binary,read_gray;
    (* async_reg = "true" *) reg [4:0] write_gray_sync1,write_gray_sync2;
    (* async_reg = "true" *) reg [4:0] read_gray_sync1,read_gray_sync2;
    wire [4:0] next_write=write_binary+5'd1;
    wire [4:0] next_read=read_binary+5'd1;
    wire fifo_empty=read_gray==write_gray_sync2;
    wire next_available=((next_read>>1)^next_read)!=write_gray_sync2;
    wire fifo_full=write_gray=={~read_gray_sync2[4:3],read_gray_sync2[2:0]};
    reg [134:0] burst_ram [0:15];
    reg [134:0] read_word;
    wire read_enable=pixel_state==P_LOAD || (pixel_state==P_DATA && s_rready && !s_rlast && next_available);
    wire [3:0] read_address=pixel_state==P_LOAD ? read_binary[3:0] : next_read[3:0];
    assign s_arready=pixel_rst_n && pixel_state==P_IDLE;
    assign s_rvalid=pixel_rst_n && pixel_state==P_DATA;
    assign {s_rlast,s_rresp,s_rid,s_rdata}=read_word;
    assign m_arvalid=core_rst_n && core_state==C_ADDR;
    assign m_rready=core_rst_n && core_state==C_DATA && !fifo_full;
    always @(posedge core_clk)
        if (m_rvalid && m_rready)
            burst_ram[write_binary[3:0]]<={m_rlast,m_rresp,m_rid,m_rdata};
    always @(posedge pixel_clk)
        if (read_enable) read_word<=burst_ram[read_address];
    always @(posedge pixel_clk or negedge pixel_rst_n) begin
        if (!pixel_rst_n) begin
            pixel_state<=P_IDLE; request_hold<=0; request_toggle<=0;
            write_gray_sync1<=0;write_gray_sync2<=0;read_binary<=0;read_gray<=0;
        end else begin
            write_gray_sync1<=write_gray;write_gray_sync2<=write_gray_sync1;
            case (pixel_state)
                P_IDLE: if (s_arvalid) begin
                    request_hold<={s_araddr,s_arid,s_arlen,s_arsize,s_arburst};
                    request_toggle<=!request_toggle; pixel_state<=P_WAIT;
                end
                P_WAIT: if (!fifo_empty) pixel_state<=P_LOAD;
                P_LOAD: pixel_state<=P_DATA;
                P_DATA: if (s_rready) begin
                    read_binary<=next_read;read_gray<=(next_read>>1)^next_read;
                    if (s_rlast) pixel_state<=P_IDLE;
                    else if(!next_available) pixel_state<=P_WAIT;
                end
            endcase
        end
    end
    always @(posedge core_clk or negedge core_rst_n) begin
        if (!core_rst_n) begin
            core_state<=C_IDLE; request_sync<=0; request_seen<=0;
            read_gray_sync1<=0;read_gray_sync2<=0;write_binary<=0;write_gray<=0;
            m_araddr<=0; m_arid<=0; m_arlen<=0; m_arsize<=0; m_arburst<=0;
        end else begin
            request_sync<={request_sync[0],request_toggle};
            read_gray_sync1<=read_gray;read_gray_sync2<=read_gray_sync1;
            case (core_state)
                C_IDLE: if (request_sync[1]!=request_seen) begin
                    {m_araddr,m_arid,m_arlen,m_arsize,m_arburst}<=request_hold;
                    request_seen<=request_sync[1]; core_state<=C_ADDR;
                end
                C_ADDR: if (m_arready) core_state<=C_DATA;
                C_DATA: if (m_rvalid && m_rready) begin
                    write_binary<=next_write;write_gray<=(next_write>>1)^next_write;
                    if (m_rlast) core_state<=C_IDLE;
                end
                default: core_state<=C_IDLE;
            endcase
        end
    end
endmodule
`default_nettype wire
