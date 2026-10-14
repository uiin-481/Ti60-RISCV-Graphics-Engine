`default_nettype none
// Sapphire窗口：Engine 0x0000，显示0x1000，平台0x2000，片内工作区0x8000。
module graphics_apb_decode (
    input wire [15:0] paddr, input wire psel, penable,
    output wire engine_select, display_select, platform_select,
    input wire [31:0] engine_data, display_data, platform_data,
    input wire platform_ready, platform_error,
    input wire engine_ready, display_ready, engine_error, display_error,
    output wire [31:0] prdata, output wire pready, pslverr
);
    wire engine_region=paddr[15:12]==0, display_region=paddr[15:12]==1;
    wire platform_region=paddr[15:12]==2 || paddr[15];
    assign engine_select=psel && engine_region;
    assign display_select=psel && display_region;
    assign platform_select=psel && platform_region;
    assign prdata=engine_region ? engine_data : display_region ? display_data : platform_region ? platform_data : 32'b0;
    assign pready=engine_region ? engine_ready : display_region ? display_ready : platform_region ? platform_ready : 1'b1;
    assign pslverr=engine_region ? engine_error : display_region ? display_error : platform_region ? platform_error : psel && penable;
endmodule
`default_nettype wire
