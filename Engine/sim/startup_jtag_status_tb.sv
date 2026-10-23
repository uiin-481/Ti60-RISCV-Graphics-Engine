`timescale 1ns/1ps
module startup_jtag_status_tb;
    reg tck=0,tdi=0,enable=0,capture=0,shift=0,cpu_tdo=0;
    reg [12:0] status=0;
    wire tdo;
    reg [63:0] observed;
    reg [12:0] original;
    integer i,j,k;
    startup_jtag_status dut(.*);
    task tick;
        begin #5;tck=1;#5;tck=0;end
    endtask
    task start_scan;
        begin enable=1;capture=1;shift=0;tick();capture=0;shift=1;end
    endtask
    initial begin
        // No CPU or fabric clock exists in this test: TCK alone must work.
        for (j=0;j<256;j=j+1) begin
            status=$random;original=status;
            enable=0;shift=0;
            repeat(4) tick();
            start_scan();
            tdi=0;tick();tdi=1;tick(); // USER1 subchannel 2, LSB first.
            for(i=0;i<64;i=i+1) begin
                if(i==5) status=~original; // A scan must retain its snapshot.
                shift=0;
                repeat(j%3) tick(); // Legal pauses must not shift the data.
                shift=1;#1;observed[i]=tdo;tick();
            end
            if(observed!=={32'h53544154,8'h01,11'b0,original})
                $fatal(1,"Status/signature changed during scan: %h",observed);
            for(k=0;k<4;k=k+1) begin
                if(k!=2) begin
                    start_scan();tdi=k&1;tick();tdi=(k>>1)&1;tick();
                    for(i=0;i<80;i=i+1) begin
                        cpu_tdo=$random;tdi=$random;#1;
                        if(tdo!==cpu_tdo) $fatal(1,"CPU subchannel changed");
                        tick();
                    end
                end
            end
            // An inactive USER1 chain must always pass through the CPU TDO.
            enable=0;
            for(i=0;i<8;i=i+1) begin
                cpu_tdo=$random;#1;
                if(tdo!==cpu_tdo) $fatal(1,"Inactive chain changed");
                tick();
            end
        end
        $display("STARTUP_JTAG_PASS snapshots=256 cpu_scans=768 stopped_cpu_clock=1");
        $finish;
    end
    initial begin #10000000;$fatal(1,"timeout");end
endmodule
