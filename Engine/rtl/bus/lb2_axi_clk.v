`default_nettype none
// DDR local-bus clock crossing. Commands stay in order; the command queue is
// limited to 16 physical beats so posted writes cannot hide a 256-command
// backlog from the display scheduler. Payload queues retain a full AXI burst.
// This is the single implementation used by the DDR top-level.
module lb2_axi_clk #(
    parameter USER_DW=256, USER_MW=32, BANK_WIDTH=3, COL_WIDTH=12,
    parameter RANK_WIDTH=2, ROW_WIDTH=16,
    parameter ADDR_WIDTH=RANK_WIDTH+BANK_WIDTH+ROW_WIDTH+COL_WIDTH
) (
    input wire axi_clk,core_clk,rstn,axi_rstn,
    input wire axi_user_en,
    input wire [2:0] axi_user_cmd,
    input wire [ADDR_WIDTH-1:0] axi_user_addr,
    output wire axi_user_ready,
    input wire axi_user_wren,
    input wire [USER_DW-1:0] axi_user_wdata,
    input wire [USER_MW-1:0] axi_user_mask,
    input wire axi_user_end,
    output wire axi_user_wrdy,
    output wire [USER_DW-1:0] axi_user_rd_data,
    output wire axi_user_rd_end,axi_user_rd_valid,
    output wire lb_user_en,
    output wire [2:0] lb_user_cmd,
    output wire [ADDR_WIDTH-1:0] lb_user_addr,
    input wire lb_user_ready,
    output wire lb_user_wren,
    output wire [USER_DW-1:0] lb_user_wdata,
    output wire [USER_MW-1:0] lb_user_mask,
    output wire lb_user_end,
    input wire lb_user_wrdy,
    input wire [USER_DW-1:0] lb_user_rd_data,
    input wire lb_user_rd_end,lb_user_rd_valid
);
    wire reset=!rstn || !axi_rstn;
    (* async_reg="true" *) reg [1:0] axi_release,core_release;
    always @(posedge axi_clk or posedge reset)
        if(reset) axi_release<=0;
        else axi_release<={axi_release[0],1'b1};
    always @(posedge core_clk or posedge reset)
        if(reset) core_release<=0;
        else core_release<={core_release[0],1'b1};
    wire command_full,command_empty,write_full,write_empty,read_empty;
    wire command_take=core_release[1] && !command_empty && lb_user_ready;
    wire write_take=core_release[1] && !write_empty && lb_user_wrdy;
    wire [ADDR_WIDTH+2:0] command_data;
    wire [USER_DW+USER_MW:0] write_data;
    wire [USER_DW:0] read_data;
    assign axi_user_ready=axi_release[1] && !command_full;
    assign axi_user_wrdy=axi_release[1] && !write_full;
    assign lb_user_en=command_take;
    assign {lb_user_cmd,lb_user_addr}=command_data;
    assign lb_user_wren=write_take;
    assign {lb_user_end,lb_user_mask,lb_user_wdata}=write_data;
    assign axi_user_rd_valid=axi_release[1] && !read_empty;
    assign {axi_user_rd_end,axi_user_rd_data}=read_data;

    efx_fifo_wrapper #(.FAMILY("TITANIUM"),.SYNC_CLK(0),.MODE("FWFT"),
        .DEPTH(16),.DATA_WIDTH(ADDR_WIDTH+3)) u1_cmd_fifo (
        .a_rst_i(reset),.a_wr_rst_i(reset),.a_rd_rst_i(reset),.clk_i(1'b0),
        .wr_clk_i(axi_clk),.rd_clk_i(core_clk),
        .wr_en_i(axi_user_en && axi_user_ready),.rd_en_i(command_take),
        .wdata({axi_user_cmd,axi_user_addr}),.rdata(command_data),
        .full_o(command_full),.empty_o(command_empty),.almost_full_o(),.prog_full_o(),
        .overflow_o(),.wr_ack_o(),.datacount_o(),.wr_datacount_o(),
        .almost_empty_o(),.prog_empty_o(),.underflow_o(),.rd_valid_o(),.rd_datacount_o(),.rst_busy());
    efx_fifo_wrapper #(.FAMILY("TITANIUM"),.SYNC_CLK(0),.MODE("FWFT"),
        .DEPTH(256),.DATA_WIDTH(USER_DW+USER_MW+1)) u2_din_fifo (
        .a_rst_i(reset),.a_wr_rst_i(reset),.a_rd_rst_i(reset),.clk_i(1'b0),
        .wr_clk_i(axi_clk),.rd_clk_i(core_clk),
        .wr_en_i(axi_user_wren && axi_user_wrdy),.rd_en_i(write_take),
        .wdata({axi_user_end,axi_user_mask,axi_user_wdata}),.rdata(write_data),
        .full_o(write_full),.empty_o(write_empty),.almost_full_o(),.prog_full_o(),
        .overflow_o(),.wr_ack_o(),.datacount_o(),.wr_datacount_o(),
        .almost_empty_o(),.prog_empty_o(),.underflow_o(),.rd_valid_o(),.rd_datacount_o(),.rst_busy());
    // The native return interface has no backpressure input. The AXI front
    // end accepts its returns unconditionally and buffers upstream R stalls.
    efx_fifo_wrapper #(.FAMILY("TITANIUM"),.SYNC_CLK(0),.MODE("FWFT"),
        .DEPTH(256),.DATA_WIDTH(USER_DW+1)) u3_dout_fifo (
        .a_rst_i(reset),.a_wr_rst_i(reset),.a_rd_rst_i(reset),.clk_i(1'b0),
        .wr_clk_i(core_clk),.rd_clk_i(axi_clk),
        .wr_en_i(core_release[1] && lb_user_rd_valid),.rd_en_i(axi_user_rd_valid),
        .wdata({lb_user_rd_end,lb_user_rd_data}),.rdata(read_data),
        .full_o(),.empty_o(read_empty),.almost_full_o(),.prog_full_o(),
        .overflow_o(),.wr_ack_o(),.datacount_o(),.wr_datacount_o(),
        .almost_empty_o(),.prog_empty_o(),.underflow_o(),.rd_valid_o(),.rd_datacount_o(),.rst_busy());
endmodule
`default_nettype wire
