`default_nettype none
// 单在途APB事务。载荷在往返握手期间保持不变，跨域只同步事件位。
// 两侧复位必须同源；允许分别同步解除，禁止单侧独立复位。
module display_apb_cdc (
    input wire core_clk, core_rst_n, pixel_clk, pixel_rst_n,
    input wire [15:0] s_paddr, input wire s_psel, s_penable, s_pwrite,
    input wire [31:0] s_pwdata, output reg [31:0] s_prdata,
    output wire s_pready, output reg s_pslverr,
    input wire render_busy, input wire [31:0] render_completed, render_result,
    output reg [15:0] p_paddr, output wire p_psel, p_penable,
    output reg p_pwrite, output reg [31:0] p_pwdata,
    input wire [31:0] p_prdata, input wire p_pready, p_pslverr,
    output reg p_render_busy, output reg [31:0] p_render_completed, p_render_result
);
    localparam IDLE=0, WAIT=1, DONE=2;
    localparam P_IDLE=0, P_SETUP=1, P_ACCESS=2;
    reg [1:0] core_state, pixel_state;
    reg [113:0] request_hold;
    reg [32:0] response_hold;
    reg request_toggle, response_toggle, request_seen;
    (* async_reg = "true" *) reg [1:0] request_sync, response_sync;
    assign s_pready=core_rst_n && core_state==DONE;
    assign p_psel=pixel_rst_n && pixel_state!=P_IDLE;
    assign p_penable=pixel_rst_n && pixel_state==P_ACCESS;
    always @(posedge core_clk or negedge core_rst_n) begin
        if (!core_rst_n) begin
            core_state<=IDLE; request_hold<=0; request_toggle<=0;
            response_sync<=0; s_prdata<=0; s_pslverr<=0;
        end else begin
            response_sync<={response_sync[0],response_toggle};
            case (core_state)
                IDLE: if (s_psel && s_penable) begin
                    // 与本次显示访问一起原子捕获完成凭证，不逐位同步计数器。
                    request_hold<={render_busy,render_completed,render_result,s_paddr,s_pwrite,s_pwdata};
                    request_toggle<=!request_toggle; core_state<=WAIT;
                end
                WAIT: if (response_sync[1]==request_toggle) begin
                    {s_pslverr,s_prdata}<=response_hold; core_state<=DONE;
                end
                DONE: if (s_psel && s_penable) core_state<=IDLE;
                default: core_state<=IDLE;
            endcase
        end
    end
    always @(posedge pixel_clk or negedge pixel_rst_n) begin
        if (!pixel_rst_n) begin
            pixel_state<=P_IDLE; request_sync<=0; request_seen<=0; response_toggle<=0;
            response_hold<=0; p_paddr<=0; p_pwrite<=0; p_pwdata<=0;
            p_render_busy<=0; p_render_completed<=0; p_render_result<=0;
        end else begin
            request_sync<={request_sync[0],request_toggle};
            case (pixel_state)
                P_IDLE: if (request_sync[1]!=request_seen) begin
                    {p_render_busy,p_render_completed,p_render_result,p_paddr,p_pwrite,p_pwdata}<=request_hold;
                    request_seen<=request_sync[1]; pixel_state<=P_SETUP;
                end
                P_SETUP: pixel_state<=P_ACCESS;
                P_ACCESS: if (p_pready) begin
                    response_hold<={p_pslverr,p_prdata}; response_toggle<=request_seen;
                    pixel_state<=P_IDLE;
                end
                default: pixel_state<=P_IDLE;
            endcase
        end
    end
endmodule
`default_nettype wire
