`default_nettype none
`include "platform_regs.vh"
// Core-domain input capture, scheduler control and atomic performance snapshots.
module platform_apb #(parameter CLOCK_HZ=100000000, DEBOUNCE_CYCLES=CLOCK_HZ/200) (
    input wire clk, rst_n, input wire [8:0] buttons,
    input wire [15:0] paddr, input wire psel, penable, pwrite,
    input wire [31:0] pwdata, output reg [31:0] prdata,
    output wire pready, pslverr,
    input wire [31:0] events, input wire [2:0] read_level, write_level,
    output reg [1:0] schedule_control,
    output reg [7:0] batch_quota, display_quota,
    output reg [15:0] max_wait
);
    (* async_reg="true" *) reg [8:0] sync1, sync2;
    reg [8:0] held, pressed, released, held_snapshot, press_snapshot, release_snapshot;
    wire [8:0] rising, falling;
    localparam DB_BITS=DEBOUNCE_CYCLES>1 ? $clog2(DEBOUNCE_CYCLES) : 1;
    genvar b;
    generate for(b=0;b<9;b=b+1) begin: debounce
        reg [DB_BITS-1:0] ticks;
        assign rising[b]=sync2[b] && !held[b] && ticks==DEBOUNCE_CYCLES-1;
        assign falling[b]=!sync2[b] && held[b] && ticks==DEBOUNCE_CYCLES-1;
        always @(posedge clk or negedge rst_n)
            if(!rst_n) begin ticks<=0; held[b]<=0; end
            else if(sync2[b]==held[b]) ticks<=0;
            else if(ticks==DEBOUNCE_CYCLES-1) begin held[b]<=sync2[b]; ticks<=0; end
            else ticks<=ticks+1'b1;
    end endgenerate
    reg [63:0] cycles, time_snapshot;
    reg [31:0] live[0:31], snapshot[0:31], snapshot_id;
    reg [2:0] read_peak, write_peak, read_peak_snapshot, write_peak_snapshot;
    wire transfer=psel && penable;
    // CPU-only binning workspace. A setup-phase synchronous read supplies the
    // following APB access cycle. No reset/clear sweep and no DDR transactions.
    localparam SCRATCH_WORDS=`PLATFORM_LAYOUT_SCRATCH_BYTES/4;
    reg [31:0] scratch_ram [0:SCRATCH_WORDS-1];
    reg [31:0] scratch_q;
    wire scratch_select=paddr[15];
    wire scratch_valid=paddr[14:0]<`PLATFORM_LAYOUT_SCRATCH_BYTES && paddr[1:0]==0;
    always @(posedge clk) begin
        if(psel && !penable && scratch_select && scratch_valid)
            scratch_q<=scratch_ram[paddr[14:2]];
        if(transfer && pwrite && scratch_select && scratch_valid)
            scratch_ram[paddr[14:2]]<=pwdata;
    end
    reg access_error;
    assign pready=1;
    assign pslverr=transfer && access_error;
    wire capture=transfer && pwrite && !access_error && paddr==`PLATFORM_REG_INPUT_CAPTURE;
    wire snap=transfer && pwrite && !access_error && paddr==`PLATFORM_REG_PERF_SNAPSHOT;
    wire clear=transfer && pwrite && !access_error && paddr==`PLATFORM_REG_PERF_CLEAR;
    always @* begin
        prdata=0; access_error=0;
        case(paddr)
            `PLATFORM_REG_ID: prdata=`PLATFORM_ID_VALUE;
            `PLATFORM_REG_VERSION: prdata=`PLATFORM_VERSION_VALUE;
            `PLATFORM_REG_CLOCK_HZ: prdata=CLOCK_HZ;
            `PLATFORM_REG_INPUT_CAPTURE: prdata=0;
            `PLATFORM_REG_HELD: prdata={23'b0,held_snapshot};
            `PLATFORM_REG_PRESSED: prdata={23'b0,press_snapshot};
            `PLATFORM_REG_RELEASED: prdata={23'b0,release_snapshot};
            `PLATFORM_REG_SCHEDULE: prdata={30'b0,schedule_control};
            `PLATFORM_REG_BATCH_QUOTA: prdata={24'b0,batch_quota};
            `PLATFORM_REG_DISPLAY_QUOTA: prdata={24'b0,display_quota};
            `PLATFORM_REG_MAX_WAIT: prdata={16'b0,max_wait};
            `PLATFORM_REG_PERF_SNAPSHOT, `PLATFORM_REG_PERF_CLEAR: prdata=0;
            `PLATFORM_REG_SNAPSHOT_ID: prdata=snapshot_id;
            `PLATFORM_REG_TIME_LO: prdata=time_snapshot[31:0];
            `PLATFORM_REG_TIME_HI: prdata=time_snapshot[63:32];
            `PLATFORM_REG_QUEUE_PEAK: prdata={21'b0,write_peak_snapshot,5'b0,read_peak_snapshot};
            `PLATFORM_REG_SCRATCH_BYTES: prdata=`PLATFORM_LAYOUT_SCRATCH_BYTES;
            default: begin
                if(paddr>=12'h100 && paddr<12'h180 && paddr[1:0]==0) prdata=snapshot[paddr[6:2]];
                else access_error=1;
            end
        endcase
        if(scratch_select) begin
            prdata=scratch_q;
            access_error=!scratch_valid;
        end
        if(pwrite && !scratch_select) case(paddr)
            `PLATFORM_REG_INPUT_CAPTURE, `PLATFORM_REG_PERF_SNAPSHOT, `PLATFORM_REG_PERF_CLEAR: access_error=pwdata!=1;
            `PLATFORM_REG_SCHEDULE: access_error=|pwdata[31:2];
            `PLATFORM_REG_BATCH_QUOTA, `PLATFORM_REG_DISPLAY_QUOTA: access_error=|pwdata[31:8] || pwdata==0;
            `PLATFORM_REG_MAX_WAIT: access_error=|pwdata[31:16] || pwdata==0;
            default: access_error=1;
        endcase
    end
    integer i;
    always @(posedge clk or negedge rst_n) begin
        if(!rst_n) begin
            sync1<=0; sync2<=0; pressed<=0; released<=0;
            held_snapshot<=0; press_snapshot<=0; release_snapshot<=0;
            cycles<=0; time_snapshot<=0; snapshot_id<=0;
            read_peak<=0; write_peak<=0; read_peak_snapshot<=0; write_peak_snapshot<=0;
            schedule_control<=3; batch_quota<=4; display_quota<=2; max_wait<=256;
            for(i=0;i<32;i=i+1) begin live[i]<=0; snapshot[i]<=0; end
        end else begin
            sync1<=buttons; sync2<=sync1; cycles<=cycles+1'b1;
            // Capture consumes the old pending set; coincident new edges survive.
            pressed<=(capture ? 9'b0 : pressed)|rising;
            released<=(capture ? 9'b0 : released)|falling;
            if(capture) begin held_snapshot<=held; press_snapshot<=pressed; release_snapshot<=released; end
            for(i=0;i<32;i=i+1) begin
                if(clear) live[i]<=0;
                else if(events[i]) live[i]<=live[i]+1'b1;
                if(snap) snapshot[i]<=live[i];
            end
            if(clear) begin read_peak<=read_level; write_peak<=write_level; end
            else begin
                if(read_level>read_peak) read_peak<=read_level;
                if(write_level>write_peak) write_peak<=write_level;
            end
            if(snap) begin
                time_snapshot<=cycles; snapshot_id<=snapshot_id+1'b1;
                read_peak_snapshot<=read_peak; write_peak_snapshot<=write_peak;
            end
            if(transfer && pwrite && !access_error) case(paddr)
                `PLATFORM_REG_SCHEDULE: schedule_control<=pwdata[1:0];
                `PLATFORM_REG_BATCH_QUOTA: batch_quota<=pwdata[7:0];
                `PLATFORM_REG_DISPLAY_QUOTA: display_quota<=pwdata[7:0];
                `PLATFORM_REG_MAX_WAIT: max_wait<=pwdata[15:0];
                default: ;
            endcase
        end
    end
endmodule
`default_nettype wire
