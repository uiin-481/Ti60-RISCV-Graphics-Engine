`default_nettype none
`include "display_regs.vh"
// 显示控制寄存器。配置和发布在APB握手时原子生效，扫描器保留唯一的帧所有权。
module display_apb #(
    parameter H_ACTIVE=1280, H_FRONT=110, H_SYNC=40, H_BACK=220,
    parameter V_ACTIVE=720, V_FRONT=5, V_SYNC=5, V_BACK=20,
    parameter H_POLARITY=1, V_POLARITY=1, CLOCK_HZ=74250000
) (
    input wire clk, rst_n, pixel_ce,
    input wire [15:0] paddr, input wire psel, penable, pwrite,
    input wire [31:0] pwdata, output reg [31:0] prdata,
    output wire pready, pslverr,
    input wire render_busy, input wire [31:0] render_completed, render_result,
    output wire de, hsync, vsync, output wire [23:0] rgb,
    output wire urgent,
    output wire [11:0] pixel_x, pixel_y,
    output wire m_arvalid, input wire m_arready,
    output wire [27:0] m_araddr, output wire [3:0] m_arid,
    output wire [7:0] m_arlen, output wire [2:0] m_arsize,
    output wire [1:0] m_arburst,
    input wire m_rvalid, m_rlast, output wire m_rready,
    input wire [127:0] m_rdata, input wire [3:0] m_rid, input wire [1:0] m_rresp
);
    reg [31:0] buffer0, buffer1, stride, initial_id, publish_token, publish_id;
    reg config_busy, config_failed, publish_pending, presented_valid;
    reg [31:0] last_token, queued_token, active_token, presented_token, presented_id;
    reg [63:0] first_presented_time;
    wire enabled, config_error, scan_publish_ready, back_available, front_buffer;
    wire release_event, presented_event;
    wire [31:0] back_base, front_id, scan_presented_id, repeat_frames, underflow_frames, read_errors;
    wire [63:0] accepted_time, scan_presented_time;
    wire [31:0] fault_scan, fault_fetch, fault_dma, fault_frame_id;
    wire [63:0] back_limit={32'b0,back_base}+(V_ACTIVE-1)*{32'b0,stride}+H_ACTIVE*2;
    wire transfer=psel && penable;
    wire publishing=transfer && pwrite && paddr==`DISPLAY_REG_PUBLISH;
    // PUBLISH=2: CPU owns the completed back buffer and has flushed/fenced it.
    // The engine must be idle even for CPU publication. Tokens are shared by
    // both producers; one software submitter owns the display at a time.
    wire cpu_publish=publishing && pwdata==2;
    wire [31:0] completion_token=cpu_publish ? publish_token : render_completed;
    wire [31:0] completion_result=cpu_publish ? 32'b0 : render_result;
    reg access_error;
    // 合法发布只可能因消隐排空短暂等待；错误令牌/重复发布立即报错，不挂住CPU。
    assign pready=!(publishing && !access_error && !scan_publish_ready);
    assign pslverr=transfer && pready && access_error;
    wire configure_fire=transfer && pwrite && paddr==`DISPLAY_REG_CONFIGURE && !access_error;
    wire publish_fire=publishing && pready && !access_error;

    always @* begin
        prdata=0; access_error=0;
        case (paddr)
            `DISPLAY_REG_ID: prdata=`DISPLAY_ID_VALUE;
            `DISPLAY_REG_VERSION: prdata=`DISPLAY_VERSION_VALUE;
            `DISPLAY_REG_CLOCK_HZ: prdata=CLOCK_HZ;
            `DISPLAY_REG_STATUS: prdata={25'b0,publish_pending,presented_valid,config_failed,config_busy,
                (scan_publish_ready && !publish_pending),(back_available && !publish_pending),enabled};
            `DISPLAY_REG_WIDTH: prdata=H_ACTIVE;
            `DISPLAY_REG_HEIGHT: prdata=V_ACTIVE;
            `DISPLAY_REG_BUFFER0: prdata=buffer0;
            `DISPLAY_REG_BUFFER1: prdata=buffer1;
            `DISPLAY_REG_STRIDE: prdata=stride;
            `DISPLAY_REG_INITIAL_FRAME_ID: prdata=initial_id;
            `DISPLAY_REG_CONFIGURE, `DISPLAY_REG_PUBLISH: prdata=0;
            `DISPLAY_REG_BACK_BASE: prdata=back_base;
            `DISPLAY_REG_BACK_LIMIT: prdata=back_limit[31:0];
            `DISPLAY_REG_PUBLISH_TOKEN: prdata=publish_token;
            `DISPLAY_REG_PUBLISH_FRAME_ID: prdata=publish_id;
            `DISPLAY_REG_LAST_PUBLISH_TOKEN: prdata=last_token;
            `DISPLAY_REG_ACCEPTED_FRAME_ID: prdata=front_id;
            `DISPLAY_REG_PRESENTED_FRAME_ID: prdata=presented_id;
            `DISPLAY_REG_PRESENTED_TOKEN: prdata=presented_token;
            `DISPLAY_REG_ACCEPTED_TIME_LO: prdata=accepted_time[31:0];
            `DISPLAY_REG_ACCEPTED_TIME_HI: prdata=accepted_time[63:32];
            `DISPLAY_REG_PRESENTED_TIME_LO: prdata=first_presented_time[31:0];
            `DISPLAY_REG_PRESENTED_TIME_HI: prdata=first_presented_time[63:32];
            `DISPLAY_REG_REPEAT_FRAMES: prdata=repeat_frames;
            `DISPLAY_REG_UNDERFLOW_FRAMES: prdata=underflow_frames;
            `DISPLAY_REG_READ_ERRORS: prdata=read_errors;
            `DISPLAY_REG_FAULT_SCAN: prdata=fault_scan;
            `DISPLAY_REG_FAULT_FETCH: prdata=fault_fetch;
            `DISPLAY_REG_FAULT_DMA: prdata=fault_dma;
            `DISPLAY_REG_FAULT_FRAME_ID: prdata=fault_frame_id;
            default: access_error=1;
        endcase
        if (pwrite) begin
            case (paddr)
                `DISPLAY_REG_BUFFER0, `DISPLAY_REG_BUFFER1, `DISPLAY_REG_STRIDE,
                `DISPLAY_REG_INITIAL_FRAME_ID: access_error=enabled || config_busy;
                `DISPLAY_REG_CONFIGURE: access_error=enabled || config_busy || pwdata!=1;
                `DISPLAY_REG_PUBLISH_TOKEN, `DISPLAY_REG_PUBLISH_FRAME_ID: begin end
                `DISPLAY_REG_PUBLISH: access_error=(pwdata!=1 && pwdata!=2) || !enabled || config_busy || publish_pending ||
                    render_busy || completion_result!=0 || publish_token!=completion_token || publish_token==last_token;
                default: access_error=1;
            endcase
        end
    end
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            buffer0<=0; buffer1<=0; stride<=0; initial_id<=0; publish_token<=0; publish_id<=0;
            config_busy<=0; config_failed<=0; publish_pending<=0; presented_valid<=0;
            last_token<=0; queued_token<=0; active_token<=0; presented_token<=0; presented_id<=0;
            first_presented_time<=0;
        end else begin
            if (config_busy && (enabled || config_error)) begin config_busy<=0; config_failed<=config_error; end
            if (release_event) begin active_token<=queued_token; publish_pending<=0; end
            // 锁存每次发布后的首次呈现；重复扫描不改写这一时间，软件可稳定读取两个32位字。
            if (presented_event && (!presented_valid || presented_token!=active_token)) begin
                presented_valid<=1; presented_token<=active_token; presented_id<=scan_presented_id;
                first_presented_time<=scan_presented_time;
            end
            if (transfer && pwrite && pready && !access_error) begin
                case (paddr)
                    `DISPLAY_REG_BUFFER0: buffer0<=pwdata;
                    `DISPLAY_REG_BUFFER1: buffer1<=pwdata;
                    `DISPLAY_REG_STRIDE: stride<=pwdata;
                    `DISPLAY_REG_INITIAL_FRAME_ID: initial_id<=pwdata;
                    `DISPLAY_REG_CONFIGURE: begin config_busy<=1; config_failed<=0; end
                    `DISPLAY_REG_PUBLISH_TOKEN: publish_token<=pwdata;
                    `DISPLAY_REG_PUBLISH_FRAME_ID: publish_id<=pwdata;
                    `DISPLAY_REG_PUBLISH: begin publish_pending<=1; last_token<=publish_token; queued_token<=publish_token; end
                endcase
            end
        end
    end
    frame_scanout #(
        .H_ACTIVE(H_ACTIVE),.H_FRONT(H_FRONT),.H_SYNC(H_SYNC),.H_BACK(H_BACK),
        .V_ACTIVE(V_ACTIVE),.V_FRONT(V_FRONT),.V_SYNC(V_SYNC),.V_BACK(V_BACK),
        .H_POLARITY(H_POLARITY),.V_POLARITY(V_POLARITY)
    ) scanout (
        .clk(clk),.rst_n(rst_n),.pixel_ce(pixel_ce),.configure(configure_fire),
        .buffer0(buffer0),.buffer1(buffer1),.stride(stride),.initial_frame_id(initial_id),
        .enabled(enabled),.config_error(config_error),.publish_valid(publishing && !access_error),
        .publish_token(publish_token),.publish_frame_id(publish_id),.render_busy(render_busy),
        .render_completed(completion_token),.render_result(completion_result),.publish_ready(scan_publish_ready),
        .back_available(back_available),.back_base(back_base),.front_buffer(front_buffer),
        .release_event(release_event),.front_frame_id(front_id),.presented_frame_id(scan_presented_id),
        .presented_event(presented_event),.accepted_time(accepted_time),.presented_time(scan_presented_time),
        .repeat_frames(repeat_frames),.underflow_frames(underflow_frames),.read_errors(read_errors),
        .fault_scan(fault_scan),.fault_fetch(fault_fetch),.fault_dma(fault_dma),.fault_frame_id(fault_frame_id),
        .urgent(urgent),
        .de(de),.hsync(hsync),.vsync(vsync),.rgb(rgb),.pixel_x(pixel_x),.pixel_y(pixel_y),
        .m_arvalid(m_arvalid),.m_arready(m_arready),.m_araddr(m_araddr),.m_arid(m_arid),
        .m_arlen(m_arlen),.m_arsize(m_arsize),.m_arburst(m_arburst),.m_rvalid(m_rvalid),
        .m_rlast(m_rlast),.m_rready(m_rready),.m_rdata(m_rdata),.m_rid(m_rid),.m_rresp(m_rresp)
    );
endmodule
`default_nettype wire
