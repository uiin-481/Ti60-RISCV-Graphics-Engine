`default_nettype none
// Two owned frame slots, independent rendering and FIFO presentation completion;
// never recycle a descriptor/result until software acknowledges its token.
module frame_dispatch (
    input wire clk, rst_n,
    input wire [15:0] s_paddr, input wire s_psel, s_penable, s_pwrite,
    input wire [31:0] s_pwdata, output wire [31:0] s_prdata,
    output wire s_pready, s_pslverr,
    output wire [15:0] m_paddr, output wire m_psel, m_penable, m_pwrite,
    output wire [31:0] m_pwdata, input wire [31:0] m_prdata,
    input wire m_pready, m_pslverr,
    input wire render_busy, input wire [31:0] render_completed
);
    reg [31:0] memory [0:255];
    reg [31:0] cpu_q, seq_q;
    reg [1:0] valid, finished, published;
    reg present_slot;
    reg [31:0] published_token0, published_token1, publish_cycle0, publish_cycle1;
    reg [7:0] monitor_delay;
    reg [2:0] present_index;
    reg presentation_error;
    wire [31:0] pending_token=present_slot ? published_token1 : published_token0;
    wire [31:0] pending_cycle=present_slot ? publish_cycle1 : publish_cycle0;
    reg tail, head, retire;
    reg [1:0] occupied;
    reg [31:0] accepted, token0, token1, cycle;
    reg [15:0] written0, written1;
    reg faulted;
    wire local_select=s_psel && s_paddr[15:12]==4'h3;
    wire local_access=local_select && s_penable;
    wire descriptor=s_paddr[11:6]==6'h04;
    wire result_region=s_paddr[11:8]==4'h2 && s_paddr[7:2]<48;
    wire aligned=s_paddr[1:0]==0;
    wire free_tail=!valid[tail] && !faulted;
    wire done_retire=valid[retire] && finished[retire];
    wire [31:0] retire_token=retire ? token1 : token0;
    reg [31:0] local_data;
    reg local_error;
    always @* begin
        local_data=0; local_error=!aligned;
        if(descriptor) begin
            if(!s_pwrite || !free_tail) local_error=1;
        end else if(result_region) begin
            local_data=cpu_q;
            if(s_pwrite || !done_retire) local_error=1;
        end else case(s_paddr[11:0])
            12'h000: begin local_data=32'h4652414d; if(s_pwrite) local_error=1; end
            12'h004: begin local_data=1; if(s_pwrite) local_error=1; end
            12'h008: begin local_data={22'b0,occupied,5'b0,faulted,done_retire,free_tail}; if(s_pwrite) local_error=1; end
            12'h010: if(!s_pwrite || s_pwdata!=1 || !free_tail ||
                (tail ? written1 : written0)!=16'hffff) local_error=1;
            12'h014: begin local_data=accepted; if(s_pwrite) local_error=1; end
            12'h018: if(!s_pwrite || !done_retire || s_pwdata!=retire_token) local_error=1;
            12'h01c: begin local_data=cycle; if(s_pwrite) local_error=1; end
            default: local_error=1;
        endcase
    end
    wire commit=local_access && !local_error && s_pwrite && s_paddr[11:0]==12'h010;
    wire acknowledge=local_access && !local_error && s_pwrite && s_paddr[11:0]==12'h018;
    wire protected_write=s_pwrite && occupied!=0 &&
        (s_paddr[15:12]<2 || s_paddr==16'h2030 || s_paddr==16'h2034);
    wire cpu_request=s_psel && !local_select && !protected_write;

    // Registered APB requests and responses split command decode, peripheral
    // decode and result handling into separate timing stages.
    localparam BUS_IDLE=0,BUS_SETUP=1,BUS_ACCESS=2,BUS_REPLY=3;
    reg [1:0] bus_state;
    reg bus_cpu, prefer_cpu;
    reg [15:0] held_addr;
    reg [31:0] held_data;
    reg held_write;
    reg seq_request, seq_write;
    reg [15:0] seq_addr;
    reg [31:0] seq_data;
    reg seq_done, seq_error;
    reg [31:0] seq_response;
    reg [31:0] cpu_response;
    reg cpu_error;
    reg [15:0] response_addr;
    wire seq_wants_bus=seq_request && !seq_done;
    wire choose_cpu=cpu_request && (!seq_wants_bus || prefer_cpu);
    assign m_psel=bus_state==BUS_SETUP || bus_state==BUS_ACCESS;
    assign m_penable=bus_state==BUS_ACCESS && (!bus_cpu || s_penable);
    assign m_paddr=held_addr;
    assign m_pwdata=held_data;
    assign m_pwrite=held_write;
    wire bus_done=m_psel && m_penable && m_pready;
    assign s_pready=local_select || protected_write || bus_state==BUS_REPLY;
    assign s_pslverr=local_select ? local_error : protected_write ? 1'b1 :
        bus_state==BUS_REPLY && cpu_error;
    assign s_prdata=local_select ? local_data : cpu_response;
    always @(posedge clk or negedge rst_n) begin
        if(!rst_n) begin
            bus_state<=BUS_IDLE;bus_cpu<=0;prefer_cpu<=1;
            held_addr<=0;held_data<=0;held_write<=0;
            seq_done<=0;seq_error<=0;seq_response<=0;response_addr<=0;
            cpu_response<=0;cpu_error<=0;
        end else begin
            seq_done<=0;
            case(bus_state)
                BUS_IDLE: if(cpu_request || seq_wants_bus) begin
                    bus_state<=BUS_SETUP;bus_cpu<=choose_cpu;
                    held_addr<=choose_cpu ? s_paddr : seq_addr;
                    held_data<=choose_cpu ? s_pwdata : seq_data;
                    held_write<=choose_cpu ? s_pwrite : seq_write;
                end
                BUS_SETUP: bus_state<=BUS_ACCESS;
                BUS_ACCESS: if(bus_done) begin
                    bus_state<=bus_cpu ? BUS_REPLY : BUS_IDLE;prefer_cpu<=!bus_cpu;
                    if(bus_cpu) begin
                        cpu_response<=m_prdata;cpu_error<=m_pslverr;
                    end else begin
                        seq_done<=1;seq_error<=m_pslverr;seq_response<=m_prdata;response_addr<=held_addr;
                    end
                end
                BUS_REPLY: if(s_psel && s_penable) bus_state<=BUS_IDLE;
                default: bus_state<=BUS_IDLE;
            endcase
        end
    end

    localparam IDLE=0, LOAD_ADDRESS=1, LOAD_DATA=2, VALIDATE=3,
        WAIT_ENGINE=4, WAIT_BACK=5, BACK_BASE=6, BACK_LIMIT=7, CHECK_WIDTH=8,
        CHECK_HEIGHT=9, CHECK_STRIDE=10, CONFIGURE=11, SNAPSHOT=12,
        COUNTERS=13, SUBMIT=14, GET_TOKEN=15, WAIT_RENDER=16,
        CHECK_RESULT=17, PUBLISH_TOKEN=18, PUBLISH_ID=19, PUBLISH=20,
        WAIT_PRESENT=21, READ_PRESENT=22, SAVE_RESULT=23, COMPLETE=24, CONFIG_ADDRESS=25, ACK_PRESENT=26, PRESENT_ERROR=27;
    reg [4:0] state, resume_state;
    reg [5:0] index;
    reg [7:0] poll_delay;
    reg [1:0] kind;
    reg [31:0] frame_id, cpu_address, stride, rect_count;
    reg [15:0] width, height;
    reg descriptor_bad;
    reg [31:0] back_base, back_limit, engine_token, frame_token;
    reg [31:0] error_code, render_start, render_ticks, render_done_cycle, publish_start, present_ticks;
    reg [31:0] accepted_lo, accepted_hi, presented_lo, presented_hi;
    reg [31:0] repeats, underflows, read_errors, pixel_hz;
    reg final_snapshot, direct_batch;
    wire cpu_image=kind==2;
    wire rect_list=kind==3;
    wire direct_frame=kind==1;
    wire [31:0] publish_token=cpu_image ? (32'h80000000|frame_token) : engine_token;
    wire [7:0] seq_ram_addr={head,7'b0} +
        ((state==LOAD_ADDRESS || state==LOAD_DATA) ? {2'b0,index} :
         (state==CONFIG_ADDRESS || state==CONFIGURE) ? {4'b0,(index[3:0]-4'd4)} : 8'd80+{2'b0,index});
    reg ram_write;
    reg [7:0] ram_write_addr;
    reg [31:0] ram_write_data;
    wire cpu_ram_write=local_access && descriptor && s_pwrite && !local_error;
    // Each physical RAM port has one shared read/write address. Independent
    // read/write addresses would require four ports and synthesize as logic.
    wire [7:0] cpu_ram_addr=cpu_ram_write ? {tail,3'b000,s_paddr[5:2]} :
        {retire,1'b1,s_paddr[7:2]};
    wire [7:0] seq_port_addr=ram_write ? ram_write_addr : seq_ram_addr;
    always @(posedge clk) begin
        cpu_q<=memory[cpu_ram_addr];
        if(cpu_ram_write) memory[cpu_ram_addr]<=s_pwdata;
    end
    always @(posedge clk) begin
        seq_q<=memory[seq_port_addr];
        if(ram_write) memory[seq_port_addr]<=ram_write_data;
    end

    always @* begin
        seq_request=0; seq_write=0; seq_addr=0; seq_data=0;
        case(state)
            WAIT_BACK: begin seq_request=poll_delay==0; seq_addr=16'h1008; end
            BACK_BASE: begin seq_request=1; seq_addr=16'h1028; end
            BACK_LIMIT: begin seq_request=1; seq_addr=16'h102c; end
            CHECK_WIDTH: begin seq_request=1; seq_addr=16'h100c; end
            CHECK_HEIGHT: begin seq_request=1; seq_addr=16'h1010; end
            CHECK_STRIDE: begin seq_request=1; seq_addr=16'h101c; end
            CONFIGURE: begin
                seq_request=1; seq_write=1;
                if(rect_list) case(index)
                    0: begin seq_addr=16'h0040; seq_data=back_base; end
                    1: begin seq_addr=16'h0044; seq_data=back_limit; end
                    2: begin seq_addr=16'h007c; seq_data=1; end
                    3: begin seq_addr=16'h0010; seq_data=7; end
                    4: begin seq_addr=16'h0018; seq_data=back_base; end
                    5: begin seq_addr=16'h0028; seq_data=stride; end
                    6: begin seq_addr=16'h0050; seq_data=width; end
                    7: begin seq_addr=16'h0054; seq_data=height; end
                    8: begin seq_addr=16'h0014; seq_data=cpu_address; end
                    9: begin seq_addr=16'h001c; seq_data=rect_count; end
                    default: begin seq_addr=16'h0010; seq_data=7; end
                endcase
                else case(index)
                    0: begin seq_addr=16'h0040; seq_data=back_base; end
                    1: begin seq_addr=16'h0044; seq_data=back_limit; end
                    2: begin seq_addr=16'h007c; seq_data=1; end
                    3: begin seq_addr=16'h0010; seq_data=direct_frame ? 1 : 6; end
                    4: begin seq_addr=16'h0018; seq_data=back_base; end
                    5: begin seq_addr=16'h0028; seq_data=stride; end
                    6: begin seq_addr=16'h001c; seq_data=width; end
                    7: begin seq_addr=16'h0020; seq_data=height; end
                    8: begin seq_addr=16'h0050; seq_data=width; end
                    9: begin seq_addr=16'h0054; seq_data=height; end
                    10: begin seq_addr=16'h002c; seq_data=seq_q; end
                    11: begin seq_addr=16'h008c; seq_data=seq_q; end
                    12: begin seq_addr=16'h0090; seq_data=seq_q; end
                    13: begin seq_addr=16'h0094; seq_data=seq_q; end
                    14: begin seq_addr=16'h0098; seq_data=seq_q; end
                    15: begin seq_addr=16'h009c; seq_data=seq_q; end
                    16: begin seq_addr=16'h00a0; seq_data=seq_q; end
                    17: begin seq_addr=16'h00a4; seq_data=seq_q; end
                    18: begin seq_addr=16'h00cc; seq_data=0; end
                    19: begin seq_addr=16'h0060; seq_data=0; end
                    20: begin seq_addr=16'h0064; seq_data=0; end
                    21: begin seq_addr=16'h0078; seq_data=0; end
                    default: begin seq_addr=16'h0010; seq_data=5; end
                endcase
            end
            SNAPSHOT: begin seq_request=1; seq_write=1; seq_addr=16'h2030; seq_data=1; end
            COUNTERS: begin seq_request=1; seq_addr=16'h2100+{8'b0,index,2'b0}; end
            SUBMIT: begin seq_request=1; seq_write=1; seq_addr=16'h0030; seq_data=1; end
            GET_TOKEN: begin seq_request=1; seq_addr=16'h0034; end
            CHECK_RESULT: begin seq_request=1; seq_addr=16'h0084; end
            PUBLISH_TOKEN: begin seq_request=1; seq_write=1; seq_addr=16'h1030; seq_data=publish_token; end
            PUBLISH_ID: begin seq_request=1; seq_write=1; seq_addr=16'h1034; seq_data=frame_id; end
            PUBLISH: begin seq_request=1; seq_write=1; seq_addr=16'h1038; seq_data=cpu_image ? 2 : 1; end
            WAIT_PRESENT: begin seq_request=1; seq_addr=16'h1044; end
            ACK_PRESENT: begin seq_request=1; seq_write=1; seq_addr=16'h1080; seq_data=pending_token; end
            READ_PRESENT: begin
                seq_request=1;
                case(present_index)
                    0: seq_addr=16'h1048;
                    1: seq_addr=16'h104c;
                    2: seq_addr=16'h1050;
                    3: seq_addr=16'h1054;
                    4: seq_addr=16'h1058;
                    5: seq_addr=16'h105c;
                    6: seq_addr=16'h1060;
                    default: seq_addr=16'h1068;
                endcase
            end
            default: begin end
        endcase
    end
    always @* begin
        ram_write=0; ram_write_addr={head,7'b0}+8'd64+{2'b0,index}; ram_write_data=0;
        if(state==COUNTERS && seq_done && !seq_error) begin
            ram_write=1; ram_write_addr={head,7'b0}+8'd80+{2'b0,index};
            ram_write_data=final_snapshot ? seq_response-seq_q : seq_response;
        end else if(state==SAVE_RESULT) begin
            ram_write=1;
            case(index)
                0: ram_write_data=frame_token;
                1: ram_write_data=frame_id;
                2: ram_write_data=error_code;
                3: ram_write_data=render_ticks;
                4: ram_write_data=present_ticks;
                5: ram_write_data=back_base;
                6: ram_write_data=cpu_image ? publish_token : engine_token;
                7: ram_write_data=pixel_hz;
                8: ram_write_data=accepted_lo;
                9: ram_write_data=accepted_hi;
                10: ram_write_data=presented_lo;
                11: ram_write_data=presented_hi;
                12: ram_write_data=repeats;
                13: ram_write_data=underflows;
                14: ram_write_data=read_errors;
                15: ram_write_data=render_done_cycle;
                default: ram_write_data=0;
            endcase
        end
        if(state==WAIT_PRESENT && seq_done && seq_response==pending_token && !seq_error) begin
            ram_write=1; ram_write_addr={present_slot,7'b0}+8'd68;
            ram_write_data=cycle-pending_cycle;
        end
        if(state==READ_PRESENT && seq_done && !seq_error) begin
            ram_write=1;
            ram_write_addr={present_slot,7'b0}+(present_index==7 ? 8'd71 : 8'd72+{5'b0,present_index});
            ram_write_data=seq_response;
        end
        if(state==PRESENT_ERROR || (seq_done && seq_error &&
            (state==WAIT_PRESENT || state==READ_PRESENT || state==ACK_PRESENT))) begin
            ram_write=1; ram_write_addr={present_slot,7'b0}+8'd66;
            ram_write_data=state==PRESENT_ERROR ? 32'h80000005 : 32'h80010000|{16'b0,response_addr};
        end
    end
    always @(posedge clk or negedge rst_n) begin
        if(!rst_n) begin
            valid<=0; finished<=0; published<=0;
            present_slot<=0; published_token0<=0; published_token1<=0; publish_cycle0<=0; publish_cycle1<=0;
            monitor_delay<=0; present_index<=0; resume_state<=IDLE; presentation_error<=0; tail<=0; head<=0; retire<=0; occupied<=0;
            accepted<=0; token0<=0; token1<=0; written0<=0; written1<=0; faulted<=0;
            state<=IDLE; index<=0; cycle<=0; poll_delay<=0;
            back_base<=0; back_limit<=0; engine_token<=0; frame_token<=0;
            error_code<=0; render_start<=0; render_ticks<=0; render_done_cycle<=0; publish_start<=0; present_ticks<=0;
            accepted_lo<=0; accepted_hi<=0; presented_lo<=0; presented_hi<=0;
            repeats<=0; underflows<=0; read_errors<=0; pixel_hz<=0;
            final_snapshot<=0; direct_batch<=0;
            kind<=0;frame_id<=0;cpu_address<=0;width<=0;height<=0;stride<=0;rect_count<=0;descriptor_bad<=0;
        end else begin
            cycle<=cycle+1'b1;
            if(monitor_delay!=0) monitor_delay<=monitor_delay-1'b1;
            if(poll_delay!=0) poll_delay<=poll_delay-1'b1;
            if(local_access && descriptor && s_pwrite && !local_error) begin
                if(tail) written1[s_paddr[5:2]]<=1;
                else written0[s_paddr[5:2]]<=1;
            end
            if(commit) begin
                accepted<=accepted+1'b1; valid[tail]<=1; finished[tail]<=0;
                if(tail) begin token1<=accepted+1'b1; written1<=0; end
                else begin token0<=accepted+1'b1; written0<=0; end
                tail<=!tail;
            end
            if(acknowledge) begin valid[retire]<=0; finished[retire]<=0; retire<=!retire; end
            case({commit,acknowledge})
                2'b10: occupied<=occupied+1'b1;
                2'b01: occupied<=occupied-1'b1;
                default: begin end
            endcase
            case(state)
                IDLE: if(valid[head] && !finished[head] && !published[head] && !faulted) begin
                    state<=LOAD_ADDRESS; index<=0; frame_token<=head ? token1 : token0;
                    error_code<=0; render_ticks<=0; render_done_cycle<=0; present_ticks<=0; back_base<=0;
                    accepted_lo<=0; accepted_hi<=0; presented_lo<=0; presented_hi<=0;
                    repeats<=0; underflows<=0; read_errors<=0; pixel_hz<=0; engine_token<=0;
                    final_snapshot<=0; direct_batch<=0;descriptor_bad<=0;
                end
                LOAD_ADDRESS: state<=LOAD_DATA;
                LOAD_DATA: begin
                    // Validate each descriptor word once; only geometry and
                    // presentation identity need registers. Drawing tables
                    // remain in RAM and stream into the Engine configuration.
                    case(index)
                        0: begin kind<=seq_q[1:0];if(seq_q>3) descriptor_bad<=1;end
                        1: frame_id<=seq_q;
                        2: begin cpu_address<=seq_q;if(rect_list && seq_q[5:0]!=0) descriptor_bad<=1;end
                        3: begin width<=seq_q[15:0];if(seq_q==0 || seq_q>65535) descriptor_bad<=1;end
                        4: begin height<=seq_q[15:0];if(seq_q==0 || seq_q>65535) descriptor_bad<=1;end
                        5: begin stride<=seq_q;if(seq_q[3:0]!=0) descriptor_bad<=1;end
                        6: begin rect_count<=seq_q;if(rect_list && (seq_q==0 || seq_q>16384)) descriptor_bad<=1;end
                        7,9: if(!cpu_image && !rect_list && seq_q[3:0]!=0) descriptor_bad<=1;
                        8: if(!cpu_image && !rect_list && seq_q>65536) descriptor_bad<=1;
                        11,12: if(!cpu_image && !direct_frame && !rect_list && seq_q[3:0]!=0) descriptor_bad<=1;
                        14,15: if(seq_q!=0) descriptor_bad<=1;
                        default:begin end
                    endcase
                    if(index==15) begin state<=VALIDATE; index<=0; end
                    else begin index<=index+1'b1; state<=LOAD_ADDRESS; end
                end
                VALIDATE: begin
                    if(descriptor_bad || stride<{15'b0,width,1'b0}) begin
                        error_code<=32'h80000001; faulted<=1; state<=SAVE_RESULT; index<=0;
                    end else state<=WAIT_ENGINE;
                end
                WAIT_ENGINE: if(!render_busy) state<=WAIT_BACK;
                WAIT_BACK: if(seq_done) begin
                    if(seq_response[4]) begin error_code<=32'h80000002; faulted<=1; state<=SAVE_RESULT; index<=0; end
                    else if(seq_response[1:0]==2'b11) state<=BACK_BASE;
                    else poll_delay<=255;
                end
                BACK_BASE: if(seq_done) begin
                    back_base<=seq_response;
                    if(cpu_image && seq_response!=cpu_address) begin error_code<=32'h80000003; faulted<=1; state<=SAVE_RESULT; index<=0; end
                    else state<=BACK_LIMIT;
                end
                BACK_LIMIT: if(seq_done) begin back_limit<=seq_response; state<=CHECK_WIDTH; end
                CHECK_WIDTH: if(seq_done) begin
                    if(seq_response!=width) begin error_code<=32'h80000004; faulted<=1; state<=SAVE_RESULT; index<=0; end
                    else state<=CHECK_HEIGHT;
                end
                CHECK_HEIGHT: if(seq_done) begin
                    if(seq_response!=height) begin error_code<=32'h80000004; faulted<=1; state<=SAVE_RESULT; index<=0; end
                    else state<=CHECK_STRIDE;
                end
                CHECK_STRIDE: if(seq_done) begin
                    if(seq_response!=stride) begin error_code<=32'h80000004; faulted<=1; state<=SAVE_RESULT; index<=0; end
                    else begin state<=cpu_image ? SNAPSHOT : CONFIG_ADDRESS; index<=0; end
                end
                CONFIG_ADDRESS: state<=CONFIGURE;
                CONFIGURE: if(seq_done) begin
                    if(index==(rect_list ? 9 : 21)) begin index<=0; state<=SNAPSHOT; end
                    else if(index==22) state<=SUBMIT;
                    else begin index<=index+1'b1;state<=CONFIG_ADDRESS;end
                end
                SNAPSHOT: if(seq_done) begin index<=0; state<=COUNTERS; end
                COUNTERS: if(seq_done) begin
                    if(index==31) begin
                        index<=0;
                        if(final_snapshot) state<=PUBLISH_TOKEN;
                        else if(cpu_image) begin final_snapshot<=1; state<=SNAPSHOT; end
                        else state<=SUBMIT;
                    end else index<=index+1'b1;
                end
                SUBMIT: if(seq_done) begin
                    if(!direct_batch) render_start<=cycle;
                    state<=GET_TOKEN;
                end
                GET_TOKEN: if(seq_done) begin
                    engine_token<=seq_response;
                    if(direct_frame && !direct_batch) begin direct_batch<=1; index<=22; state<=CONFIG_ADDRESS; end
                    else state<=WAIT_RENDER;
                end
                WAIT_RENDER: if(!render_busy && render_completed==engine_token) begin
                    render_ticks<=cycle-render_start; render_done_cycle<=cycle; state<=CHECK_RESULT;
                end
                CHECK_RESULT: if(seq_done) begin
                    if(seq_response!=0) begin error_code<=seq_response; faulted<=1; index<=0; state<=SAVE_RESULT; end
                    else begin final_snapshot<=1; state<=SNAPSHOT; end
                end
                PUBLISH_TOKEN: if(seq_done) state<=PUBLISH_ID;
                PUBLISH_ID: if(seq_done) state<=PUBLISH;
                PUBLISH: if(seq_done) begin
                    if(head) begin published_token1<=publish_token; publish_cycle1<=cycle; end
                    else begin published_token0<=publish_token; publish_cycle0<=cycle; end
                    state<=SAVE_RESULT; index<=0;
                end
                WAIT_PRESENT: if(seq_done) begin
                    if(seq_response==pending_token) begin
                        present_index<=0; presentation_error<=0; state<=READ_PRESENT;
                    end else begin state<=resume_state; monitor_delay<=255; end
                end
                READ_PRESENT: if(seq_done) begin
                    if((present_index==5 || present_index==6) && seq_response!=0) begin
                        presentation_error<=1; faulted<=1;
                    end
                    if(present_index==7) state<=presentation_error ? PRESENT_ERROR : ACK_PRESENT;
                    else present_index<=present_index+1'b1;
                end
                SAVE_RESULT: if(index==15) state<=COMPLETE; else index<=index+1'b1;
                COMPLETE: begin
                    if(error_code!=0) finished[head]<=1;
                    else published[head]<=1;
                    head<=!head; state<=IDLE;
                end
                PRESENT_ERROR: state<=ACK_PRESENT;
                ACK_PRESENT: if(seq_done) begin
                    finished[present_slot]<=1; published[present_slot]<=0;
                    monitor_delay<=0; state<=resume_state;
                end
                default: state<=IDLE;
            endcase
            // Service immutable display records while the Engine runs or waits
            // for a free surface. The renderer's descriptor/index context is preserved.
            if(monitor_delay==0 && |published && bus_state==BUS_IDLE && !seq_done &&
                (state==IDLE || state==WAIT_ENGINE ||
                 (state==WAIT_RENDER && (render_busy || render_completed!=engine_token)) ||
                 (state==WAIT_BACK && poll_delay!=0))) begin
                present_slot<=published[retire] ? retire : !retire;
                resume_state<=state; state<=WAIT_PRESENT;
            end
            if(seq_done && seq_error) begin
                faulted<=1;
                if(state==WAIT_PRESENT || state==READ_PRESENT || state==ACK_PRESENT) begin
                    finished[present_slot]<=1; published[present_slot]<=0; state<=resume_state;
                end else begin
                    error_code<=32'h80010000|{16'b0,response_addr}; state<=SAVE_RESULT; index<=0;
                end
            end
        end
    end
endmodule
`default_nettype wire
