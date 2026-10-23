`default_nettype none
`include "display_regs.vh"
// 显示控制寄存器。配置和发布在APB握手时原子生效，扫描器保留唯一的帧所有权。
module display_apb #(
    parameter H_ACTIVE=1280, H_FRONT=110, H_SYNC=40, H_BACK=220,
    parameter V_ACTIVE=720, V_FRONT=5, V_SYNC=5, V_BACK=20,
    parameter H_POLARITY=1, V_POLARITY=1, CLOCK_HZ=74250000,
    parameter FRAME_WIDTH=H_ACTIVE, FRAME_HEIGHT=V_ACTIVE, VIEW_X=0, VIEW_Y=0,
    // ZOOM2X enables full-screen output for half-height game frames only.
    parameter ALLOW_HALF_HEIGHT=0, ZOOM2X=0
) (
    input wire clk, rst_n, pixel_ce,
    input wire [15:0] paddr, input wire psel, penable, pwrite,
    input wire [31:0] pwdata, output reg [31:0] prdata,
    output wire pready, pslverr,
    output wire scan_enabled,
    output wire frame_commit, frame_mode,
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
    reg [31:0] buffer0, buffer1, buffer2, stride, initial_id, publish_token, publish_id;
    // Back-buffer rendering geometry; front geometry travels with each frame ID.
    reg half_height;
    wire [31:0] surface_height=(ALLOW_HALF_HEIGHT && half_height) ? FRAME_HEIGHT/2 : FRAME_HEIGHT;
    reg config_busy, config_failed;
    reg [31:0] last_token, last_presented_token;
    // First-pixel records stay immutable until the single submitter acknowledges them.
    // At most two publications can be outstanding, including not-yet-presented images.
    reg record_head, record_tail;
    reg [1:0] record_count, outstanding;
    reg [31:0] record_token [0:1], record_id [0:1];
    reg [63:0] record_accepted [0:1], record_presented [0:1];
    wire presented_valid=record_count!=0;
    wire publish_pending=outstanding!=0;
    wire [31:0] presented_token=presented_valid ? record_token[record_head] : 32'b0;
    wire [31:0] presented_id=presented_valid ? record_id[record_head] : 32'b0;
    wire [63:0] first_presented_time=presented_valid ? record_presented[record_head] : 64'b0;
    wire [63:0] first_accepted_time=presented_valid ? record_accepted[record_head] : 64'b0;
    wire enabled, config_error, scan_publish_ready, scan_back_available;
    assign scan_enabled=enabled;
    wire back_available=scan_back_available && outstanding<2;
    wire [1:0] front_buffer;
    wire release_event, presented_event;
    wire [31:0] back_base, front_id, scan_presented_id, scan_presented_token, repeat_frames, underflow_frames, read_errors;
    wire [63:0] accepted_time, scan_presented_time;
    wire [31:0] fault_scan, fault_fetch, fault_dma, fault_frame_id;
    assign frame_commit=release_event;
    assign frame_mode=ALLOW_HALF_HEIGHT && front_id[31];
    wire [31:0] front_height=frame_mode ? FRAME_HEIGHT/2 : FRAME_HEIGHT;
    wire [63:0] span=(ALLOW_HALF_HEIGHT && half_height) ?
        (FRAME_HEIGHT/2-1)*{32'b0,stride}+FRAME_WIDTH*2 :
        (FRAME_HEIGHT-1)*{32'b0,stride}+FRAME_WIDTH*2;
    wire [63:0] back_limit={32'b0,back_base}+span;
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
    wire acknowledge=transfer && pwrite && paddr==`DISPLAY_REG_PRESENT_ACK && !access_error;
    wire record_push=presented_event && scan_presented_token!=0 && scan_presented_token!=last_presented_token;

    always @* begin
        prdata=0; access_error=0;
        case (paddr)
            `DISPLAY_REG_ID: prdata=`DISPLAY_ID_VALUE;
            `DISPLAY_REG_VERSION: prdata=`DISPLAY_VERSION_VALUE;
            `DISPLAY_REG_CLOCK_HZ: prdata=CLOCK_HZ;
            `DISPLAY_REG_STATUS: prdata={25'b0,publish_pending,presented_valid,config_failed,config_busy,
                (scan_publish_ready && outstanding<2),back_available,enabled};
            `DISPLAY_REG_WIDTH: prdata=FRAME_WIDTH;
            `DISPLAY_REG_HEIGHT: prdata=surface_height;
            `DISPLAY_REG_FRONT_HEIGHT: prdata=front_height;
            `DISPLAY_REG_BUFFER0: prdata=buffer0;
            `DISPLAY_REG_BUFFER1: prdata=buffer1;
            `DISPLAY_REG_BUFFER2: prdata=buffer2;
            `DISPLAY_REG_PRESENT_ACK: prdata=0;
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
            `DISPLAY_REG_ACCEPTED_TIME_LO: prdata=first_accepted_time[31:0];
            `DISPLAY_REG_ACCEPTED_TIME_HI: prdata=first_accepted_time[63:32];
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
                `DISPLAY_REG_HEIGHT: access_error=config_busy || outstanding!=0 || render_busy ||
                    (pwdata!=FRAME_HEIGHT && !(ALLOW_HALF_HEIGHT && pwdata==FRAME_HEIGHT/2));
                `DISPLAY_REG_BUFFER0, `DISPLAY_REG_BUFFER1, `DISPLAY_REG_BUFFER2, `DISPLAY_REG_STRIDE,
                `DISPLAY_REG_INITIAL_FRAME_ID: access_error=enabled || config_busy;
                `DISPLAY_REG_CONFIGURE: access_error=enabled || config_busy || pwdata!=1;
                `DISPLAY_REG_PUBLISH_TOKEN, `DISPLAY_REG_PUBLISH_FRAME_ID: begin end
                `DISPLAY_REG_PRESENT_ACK: access_error=!presented_valid || pwdata!=presented_token;
                `DISPLAY_REG_PUBLISH: access_error=(pwdata!=1 && pwdata!=2) || !enabled || config_busy || outstanding==2 ||
                    render_busy || completion_result!=0 || publish_token==0 || publish_token!=completion_token || publish_token==last_token;
                default: access_error=1;
            endcase
        end
    end
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            buffer0<=0; buffer1<=0; buffer2<=0; stride<=0; initial_id<=0; publish_token<=0; publish_id<=0;half_height<=0;
            config_busy<=0; config_failed<=0; last_token<=0; last_presented_token<=0;
            record_head<=0; record_tail<=0; record_count<=0; outstanding<=0;
            record_token[0]<=0; record_token[1]<=0; record_id[0]<=0; record_id[1]<=0;
            record_accepted[0]<=0; record_accepted[1]<=0; record_presented[0]<=0; record_presented[1]<=0;
        end else begin
            if (config_busy && (enabled || config_error)) begin config_busy<=0; config_failed<=config_error; end
            if(record_push) begin
                last_presented_token<=scan_presented_token;
                record_token[record_tail]<=scan_presented_token;
                record_id[record_tail]<=scan_presented_id;
                record_accepted[record_tail]<=accepted_time;
                record_presented[record_tail]<=scan_presented_time;
                record_tail<=!record_tail;
            end
            if(acknowledge) record_head<=!record_head;
            case({record_push,acknowledge})
                2'b10: record_count<=record_count+1'b1;
                2'b01: record_count<=record_count-1'b1;
                default: begin end
            endcase
            case({publish_fire,acknowledge})
                2'b10: outstanding<=outstanding+1'b1;
                2'b01: outstanding<=outstanding-1'b1;
                default: begin end
            endcase
            if (transfer && pwrite && pready && !access_error) begin
                case (paddr)
                    `DISPLAY_REG_HEIGHT: half_height<=ALLOW_HALF_HEIGHT && pwdata==FRAME_HEIGHT/2;
                    `DISPLAY_REG_BUFFER0: buffer0<=pwdata;
                    `DISPLAY_REG_BUFFER1: buffer1<=pwdata;
                    `DISPLAY_REG_BUFFER2: buffer2<=pwdata;
                    `DISPLAY_REG_STRIDE: stride<=pwdata;
                    `DISPLAY_REG_INITIAL_FRAME_ID: initial_id<=pwdata;
                    `DISPLAY_REG_CONFIGURE: begin config_busy<=1; config_failed<=0; end
                    `DISPLAY_REG_PUBLISH_TOKEN: publish_token<=pwdata;
                    `DISPLAY_REG_PUBLISH_FRAME_ID: publish_id<=pwdata;
                    `DISPLAY_REG_PUBLISH: last_token<=publish_token;
                endcase
            end
        end
    end
    frame_scanout #(
        .H_ACTIVE(H_ACTIVE),.H_FRONT(H_FRONT),.H_SYNC(H_SYNC),.H_BACK(H_BACK),
        .V_ACTIVE(V_ACTIVE),.V_FRONT(V_FRONT),.V_SYNC(V_SYNC),.V_BACK(V_BACK),
        .H_POLARITY(H_POLARITY),.V_POLARITY(V_POLARITY),
        .FRAME_WIDTH(FRAME_WIDTH),.FRAME_HEIGHT(FRAME_HEIGHT),.VIEW_X(VIEW_X),.VIEW_Y(VIEW_Y),
        .ALLOW_HALF_HEIGHT(ALLOW_HALF_HEIGHT),.ALLOW_ZOOM(ZOOM2X)
    ) scanout (
        .clk(clk),.rst_n(rst_n),.pixel_ce(pixel_ce),.configure(configure_fire),
        .zoom2x(ZOOM2X!=0 && frame_mode),.half_height(frame_mode),.ext_de(1'b0),.ext_hsync(1'b0),.ext_vsync(1'b0),.ext_x(12'b0),.ext_y(12'b0),
        .buffer0(buffer0),.buffer1(buffer1),.buffer2(buffer2),.stride(stride),.initial_frame_id(initial_id),
        .enabled(enabled),.config_error(config_error),.publish_valid(publishing && !access_error),
        .publish_token(publish_token),.publish_frame_id(publish_id),.render_busy(render_busy),
        .render_completed(completion_token),.render_result(completion_result),.publish_ready(scan_publish_ready),
        .back_available(scan_back_available),.back_base(back_base),.front_buffer(front_buffer),
        .release_event(release_event),.front_frame_id(front_id),.presented_frame_id(scan_presented_id),
        .presented_event(presented_event),.presented_token(scan_presented_token),.accepted_time(accepted_time),.presented_time(scan_presented_time),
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
