`default_nettype none

// 两个128位读写主口共享DDR；每方向最多一笔在途事务。
// 打包总线低位为CPU，高位为Engine；Engine地址和ID由调用方零扩展。
module axi_ddr_shared (
    input wire clk, rst_n,
    input wire [1:0] s_awvalid, output wire [1:0] s_awready,
    input wire [63:0] s_awaddr, input wire [15:0] s_awid, s_awlen,
    input wire [5:0] s_awsize, input wire [3:0] s_awburst,
    input wire [1:0] s_awlock, input wire [7:0] s_awcache, s_awqos,
    input wire [5:0] s_awprot,
    input wire [1:0] s_wvalid, s_wlast, output wire [1:0] s_wready,
    input wire [255:0] s_wdata, input wire [31:0] s_wstrb,
    output wire [1:0] s_bvalid, input wire [1:0] s_bready,
    output wire [15:0] s_bid, output wire [3:0] s_bresp,
    input wire [1:0] s_arvalid, output wire [1:0] s_arready,
    input wire [63:0] s_araddr, input wire [15:0] s_arid, s_arlen,
    input wire [5:0] s_arsize, input wire [3:0] s_arburst,
    input wire [1:0] s_arlock, input wire [7:0] s_arcache, s_arqos,
    input wire [5:0] s_arprot,
    output wire [1:0] s_rvalid, input wire [1:0] s_rready,
    output wire [255:0] s_rdata, output wire [15:0] s_rid,
    output wire [3:0] s_rresp, output wire [1:0] s_rlast,
    output wire m_awvalid, input wire m_awready,
    output reg [27:0] m_awaddr, output wire [3:0] m_awid,
    output reg [7:0] m_awlen, output reg [2:0] m_awsize,
    output wire [1:0] m_awburst, output wire m_awlock,
    output reg [3:0] m_awcache, m_awqos, output reg [2:0] m_awprot,
    output wire m_wvalid, m_wlast, input wire m_wready,
    output wire [127:0] m_wdata, output wire [15:0] m_wstrb,
    input wire m_bvalid, output wire m_bready,
    input wire [3:0] m_bid, input wire [1:0] m_bresp,
    output wire m_arvalid, input wire m_arready,
    output reg [27:0] m_araddr, output wire [3:0] m_arid,
    output reg [7:0] m_arlen, output reg [2:0] m_arsize,
    output wire [1:0] m_arburst, output wire m_arlock,
    output reg [3:0] m_arcache, m_arqos, output reg [2:0] m_arprot,
    input wire m_rvalid, output wire m_rready,
    input wire [127:0] m_rdata, input wire [3:0] m_rid,
    input wire [1:0] m_rresp, input wire m_rlast
);
    // 当前系统仅产生普通INCR事务；不支持独占、FIXED和WRAP。
    // 使用扩展位计算末地址，避免高地址回绕或32到28位截断产生别名。
    function request_valid;
        input [31:0] address;
        input [7:0] length;
        input [2:0] size;
        input [1:0] burst;
        input locked;
        reg [32:0] aligned, span, limit_address;
        begin
            aligned = {1'b0, address} & ~((33'd1 << size) - 1'b1);
            span = ({25'b0, length} + 1'b1) << size;
            limit_address = aligned + span;
            request_valid = size <= 4 && burst == 1 && !locked &&
                address < 32'h10000000 && limit_address <= 33'h010000000 &&
                ({21'b0, aligned[11:0]} + span) <= 4096;
        end
    endfunction

    localparam W_IDLE=0, W_ADDR=1, W_DATA=2, W_RESP=3, W_DROP=4, W_ERROR=5;
    localparam R_IDLE=0, R_ADDR=1, R_DATA=2, R_ERROR=3;
    reg [2:0] write_state;
    reg [1:0] read_state;
    reg owner, next_owner, read_owner, next_reader;
    reg [7:0] write_id, read_id;
    reg [8:0] write_left, read_left;
    // 仲裁只发生在接收AW时；W及B归属保持到B握手结束。
    wire selected = s_awvalid[next_owner] ? next_owner : !next_owner;
    wire [31:0] selected_address = s_awaddr[selected*32 +: 32];
    wire [7:0] selected_length = s_awlen[selected*8 +: 8];
    wire [2:0] selected_size = s_awsize[selected*3 +: 3];
    assign s_awready = !rst_n || write_state != W_IDLE ? 2'b00 : (selected ? 2'b10 : 2'b01);
    assign m_awvalid = rst_n && write_state == W_ADDR;
    assign m_awid = 0;
    assign m_awburst = 1;
    assign m_awlock = 0;
    assign m_wvalid = rst_n && write_state == W_DATA && s_wvalid[owner];
    assign m_wdata = s_wdata[owner*128 +: 128];
    assign m_wstrb = s_wstrb[owner*16 +: 16];
    assign m_wlast = s_wlast[owner];
    wire write_ready = rst_n && ((write_state == W_DATA && m_wready) || write_state == W_DROP);
    assign s_wready = owner ? {write_ready, 1'b0} : {1'b0, write_ready};
    wire response_valid = rst_n && ((write_state == W_RESP && m_bvalid) || write_state == W_ERROR);
    wire [1:0] response = write_state == W_ERROR ? 2'b11 : (m_bid == 0 ? m_bresp : 2'b10);
    assign s_bvalid = owner ? {response_valid, 1'b0} : {1'b0, response_valid};
    assign s_bid = {write_id, write_id};
    assign s_bresp = {response, response};
    assign m_bready = rst_n && write_state == W_RESP && s_bready[owner];

    wire read_selected=s_arvalid[next_reader] ? next_reader : !next_reader;
    wire [31:0] read_address=s_araddr[read_selected*32 +: 32];
    wire [7:0] read_length=s_arlen[read_selected*8 +: 8];
    wire [2:0] read_size=s_arsize[read_selected*3 +: 3];
    assign s_arready = !rst_n || read_state!=R_IDLE ? 2'b00 : (read_selected ? 2'b10 : 2'b01);
    assign m_arvalid = rst_n && read_state == R_ADDR;
    assign m_arid = 0;
    assign m_arburst = 1;
    assign m_arlock = 0;
    wire read_valid=rst_n && ((read_state==R_DATA && m_rvalid) || read_state==R_ERROR);
    wire [127:0] read_data=read_state==R_ERROR ? 128'b0 : m_rdata;
    wire [1:0] read_response=read_state==R_ERROR ? 2'b11 : (m_rid==0 ? m_rresp : 2'b10);
    wire read_last=read_state==R_ERROR ? read_left==1 : m_rlast;
    assign s_rvalid=read_owner ? {read_valid,1'b0} : {1'b0,read_valid};
    assign s_rid={read_id,read_id};
    assign s_rdata={read_data,read_data};
    assign s_rresp={read_response,read_response};
    assign s_rlast={read_last,read_last};
    assign m_rready=rst_n && read_state==R_DATA && s_rready[read_owner];

    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            write_state <= W_IDLE; read_state <= R_IDLE;
            owner <= 0; next_owner <= 0; read_owner<=0; next_reader<=0; write_id <= 0; read_id <= 0;
            write_left <= 0; read_left <= 0;
            m_awaddr <= 0; m_awlen <= 0; m_awsize <= 0;
            m_awcache <= 0; m_awqos <= 0; m_awprot <= 0;
            m_araddr <= 0; m_arlen <= 0; m_arsize <= 0;
            m_arcache <= 0; m_arqos <= 0; m_arprot <= 0;
        end else begin
            case (write_state)
                W_IDLE: if (s_awvalid[selected]) begin
                    owner <= selected; next_owner <= !selected;
                    write_id <= s_awid[selected*8 +: 8];
                    write_left <= {1'b0, selected_length} + 1'b1;
                    m_awaddr <= selected_address[27:0];
                    m_awlen <= selected_length; m_awsize <= selected_size;
                    m_awcache <= s_awcache[selected*4 +: 4];
                    m_awqos <= s_awqos[selected*4 +: 4];
                    m_awprot <= s_awprot[selected*3 +: 3];
                    if (request_valid(selected_address, selected_length, selected_size,
                                      s_awburst[selected*2 +: 2], s_awlock[selected])) write_state <= W_ADDR;
                    else write_state <= W_DROP;
                end
                W_ADDR: if (m_awready) write_state <= W_DATA;
                W_DATA: if (m_wvalid && m_wready) begin
                    write_left <= write_left - 1'b1;
                    if (write_left == 1) write_state <= W_RESP;
                end
                // 拒绝请求仍消费全部W拍，再返回DECERR；绝不向DDR发起该事务。
                W_DROP: if (s_wvalid[owner]) begin
                    write_left <= write_left - 1'b1;
                    if (write_left == 1) write_state <= W_ERROR;
                end
                W_RESP, W_ERROR: if (response_valid && s_bready[owner]) write_state <= W_IDLE;
                default: write_state <= W_IDLE;
            endcase
            case (read_state)
                R_IDLE: if (s_arvalid[read_selected]) begin
                    read_owner<=read_selected; next_reader<=!read_selected;
                    read_id<=s_arid[read_selected*8 +: 8]; read_left<={1'b0,read_length}+1'b1;
                    m_araddr<=read_address[27:0]; m_arlen<=read_length; m_arsize<=read_size;
                    m_arcache<=s_arcache[read_selected*4 +: 4]; m_arqos<=s_arqos[read_selected*4 +: 4];
                    m_arprot<=s_arprot[read_selected*3 +: 3];
                    if (request_valid(read_address,read_length,read_size,s_arburst[read_selected*2 +: 2],s_arlock[read_selected])) read_state<=R_ADDR;
                    else read_state<=R_ERROR;
                end
                R_ADDR: if (m_arready) read_state <= R_DATA;
                R_DATA: if (m_rvalid && s_rready[read_owner] && m_rlast) read_state <= R_IDLE;
                R_ERROR: if (s_rready[read_owner]) begin
                    read_left <= read_left - 1'b1;
                    if (read_left == 1) read_state <= R_IDLE;
                end
                default: read_state <= R_IDLE;
            endcase
        end
    end
endmodule
`default_nettype wire
