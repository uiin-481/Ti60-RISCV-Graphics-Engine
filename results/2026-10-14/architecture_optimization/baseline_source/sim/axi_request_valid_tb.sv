`timescale 1ns/1ps
module axi_request_valid_tb;
    axi_ddr_shared shared_ddr(
        .clk('0),
        .rst_n('0),
        .display_urgent('0),
        .priority_enable('0),
        .batch_enable('0),
        .batch_quota('0),
        .display_quota('0),
        .max_wait('0),
        .read_level(),
        .write_level(),
        .s_awvalid('0),
        .s_awready(),
        .s_awaddr('0),
        .s_awid('0),
        .s_awlen('0),
        .s_awsize('0),
        .s_awburst('0),
        .s_awlock('0),
        .s_awcache('0),
        .s_awqos('0),
        .s_awprot('0),
        .s_wvalid('0),
        .s_wlast('0),
        .s_wready(),
        .s_wdata('0),
        .s_wstrb('0),
        .s_bvalid(),
        .s_bready('0),
        .s_bid(),
        .s_bresp(),
        .s_arvalid('0),
        .s_arready(),
        .s_araddr('0),
        .s_arid('0),
        .s_arlen('0),
        .s_arsize('0),
        .s_arburst('0),
        .s_arlock('0),
        .s_arcache('0),
        .s_arqos('0),
        .s_arprot('0),
        .s_rvalid(),
        .s_rready('0),
        .s_rdata(),
        .s_rid(),
        .s_rresp(),
        .s_rlast(),
        .m_awvalid(),
        .m_awready('0),
        .m_awaddr(),
        .m_awid(),
        .m_awlen(),
        .m_awsize(),
        .m_awburst(),
        .m_awlock(),
        .m_awcache(),
        .m_awqos(),
        .m_awprot(),
        .m_wvalid(),
        .m_wlast(),
        .m_wready('0),
        .m_wdata(),
        .m_wstrb(),
        .m_bvalid('0),
        .m_bready(),
        .m_bid('0),
        .m_bresp('0),
        .m_arvalid(),
        .m_arready('0),
        .m_araddr(),
        .m_arid(),
        .m_arlen(),
        .m_arsize(),
        .m_arburst(),
        .m_arlock(),
        .m_arcache(),
        .m_arqos(),
        .m_arprot(),
        .m_rvalid('0),
        .m_rready(),
        .m_rdata('0),
        .m_rid('0),
        .m_rresp('0),
        .m_rlast('0)
    );
    function automatic original_valid(input [31:0] address, input [7:0] length,
        input [2:0] size, input [1:0] burst, input locked);
        reg [32:0] aligned, span, limit_address;
        begin
            aligned = {1'b0, address} & ~((33'd1 << size) - 1'b1);
            span = ({25'b0, length} + 1'b1) << size;
            limit_address = aligned + span;
            original_valid = size <= 4 && burst == 1 && !locked &&
                address < 32'h10000000 && limit_address <= 33'h010000000 &&
                ({21'b0, aligned[11:0]} + span) <= 4096;
        end
    endfunction
    integer offset, length, size, zone, burst, locked;
    reg [31:0] address;
    longint checks = 0;
    task automatic check(input [31:0] a, input [7:0] l,
        input [2:0] s, input [1:0] b, input lock);
        begin
            if (shared_ddr.request_valid(a,l,s,b,lock) !== original_valid(a,l,s,b,lock))
                $fatal(1,"request validation changed: addr=%h len=%d size=%d burst=%d lock=%d",a,l,s,b,lock);
            checks++;
        end
    endtask
    initial begin
        // Exhaust every page offset, burst length and beat size at both ends
        // of DDR and on both invalid high-address regions. Page bases below
        // the upper DDR boundary are equivalent because the window is aligned.
        for (zone=0; zone<4; zone++)
            for (size=0; size<8; size++)
                for (length=0; length<256; length++)
                    for (offset=0; offset<4096; offset++) begin
                        case (zone)
                            0: address=offset;
                            1: address=32'h0ffff000+offset;
                            2: address=32'h10000000+offset;
                            3: address=32'hfffff000+offset;
                        endcase
                        check(address,length[7:0],size[2:0],2'b01,1'b0);
                    end
        for (burst=0; burst<4; burst++)
            for (locked=0; locked<2; locked++)
                for (size=0; size<8; size++)
                    for (length=0; length<256; length++)
                        check(32'h0fffffff,length[7:0],size[2:0],burst[1:0],locked[0]);
        $display("REQUEST_VALID_PASS checks=%0d",checks);
        $finish;
    end
endmodule
