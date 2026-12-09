`timescale 1ns/1ps
`default_nettype none

module tb_sync_fifo#(
    parameter int DATA_WIDTH = 8,
    parameter int FIFO_DEPTH = 16
);

    localparam int PTR_WIDTH = $clog2(FIFO_DEPTH) + 1;

    logic clk;
    logic rst_n;
    logic wr_en;
    logic rd_en;

    logic [DATA_WIDTH-1:0] data_in;
    logic [DATA_WIDTH-1:0] data_out;

    logic full;
    logic empty;
    logic rd_valid;
    logic [PTR_WIDTH-1:0] occupancy;

    sync_fifo #(
        .DATA_WIDTH(DATA_WIDTH),
        .FIFO_DEPTH(FIFO_DEPTH)
    ) dut (
        .clk(clk),
        .rst_n(rst_n),
        .wr_en(wr_en),
        .rd_en(rd_en),
        .data_in(data_in),
        .data_out(data_out),
        .full(full),
        .empty(empty),
        .rd_valid(rd_valid),
        .occupancy(occupancy)
    );

    initial clk = 1'b0;

    always #5 clk = ~clk;

    logic [DATA_WIDTH-1:0] ref_memory [0:FIFO_DEPTH-1];

    integer ref_wr_idx;
    integer ref_rd_idx;
    integer ref_count;

    logic [DATA_WIDTH-1:0] expected_data;
    logic expected_valid;

    integer checks;
    integer resets;

    function automatic [DATA_WIDTH-1:0] make_data(
        input integer serial
    );
        integer bit_idx;

        begin
            for (bit_idx = 0; bit_idx < DATA_WIDTH; bit_idx = bit_idx + 1) begin
                make_data[bit_idx] =
                    ((serial * 37 + bit_idx * 13) >> (bit_idx % 7)) & 1;
            end
        end
    endfunction

    task automatic check_dut(input string scenario);

        begin
            if (empty !== (ref_count == 0)) begin
                $fatal(1,
                    "[%s] EMPTY mismatch: got=%b count=%0d",
                    scenario, empty, ref_count);
            end

            if (full !== (ref_count == FIFO_DEPTH)) begin
                $fatal(1,
                    "[%s] FULL mismatch: got=%b count=%0d",
                    scenario, full, ref_count);
            end

            if (occupancy !== ref_count[PTR_WIDTH-1:0]) begin
                $fatal(1,
                    "[%s] OCCUPANCY mismatch: got=%0d expected=%0d",
                    scenario, occupancy, ref_count);
            end

            if (rd_valid !== expected_valid) begin
                $fatal(1,
                    "[%s] RD_VALID mismatch: got=%b expected=%b",
                    scenario, rd_valid, expected_valid);
            end

            if (data_out !== expected_data) begin
                $fatal(1,
                    "[%s] DATA mismatch: got=%h expected=%h",
                    scenario, data_out, expected_data);
            end

            checks = checks + 1;
        end

    endtask

    task automatic reset_fifo(input string scenario);

        begin
            @(negedge clk);

            rst_n   = 1'b0;
            wr_en   = 1'b0;
            rd_en   = 1'b0;
            data_in = '0;

            if (resets > 0) begin
                #1;
                check_dut("before reset clock edge");
            end

            @(posedge clk);

            ref_wr_idx   = 0;
            ref_rd_idx   = 0;
            ref_count    = 0;
            expected_data  = '0;
            expected_valid = 1'b0;

            #1;
            check_dut(scenario);

            resets = resets + 1;

            @(negedge clk);
            rst_n = 1'b1;
        end

    endtask

    task automatic apply_cycle(
        input logic req_write,
        input logic req_read,
        input logic [DATA_WIDTH-1:0] write_data,
        input string scenario
    );

        logic accept_write;
        logic accept_read;

        begin
            // Drive inputs away from the sampling edge.
            @(negedge clk);

            wr_en   = req_write;
            rd_en   = req_read;
            data_in = write_data;

            // Acceptance depends on reference
            // occupancy before the next rising edge.

            accept_write = req_write &&
                           (ref_count < FIFO_DEPTH);

            accept_read = req_read &&
                          (ref_count > 0);

            @(posedge clk);

            // Read oldest reference data first.
            if (accept_read) begin
                expected_data = ref_memory[ref_rd_idx];

                // % FIFO_DEPTH wraps the reference index back to zero after reaching the final memory location.
                ref_rd_idx = (ref_rd_idx + 1) % FIFO_DEPTH;
            end

            // Store newly accepted data.
            if (accept_write) begin
                ref_memory[ref_wr_idx] = write_data;

                ref_wr_idx = (ref_wr_idx + 1)
                             % FIFO_DEPTH;
            end

            // Update independent occupancy model.
            ref_count = ref_count
                        + (accept_write ? 1 : 0)
                        - (accept_read ? 1 : 0);

            expected_valid = accept_read;

            // Wait until DUT nonblocking updates settle.
            #1;

            check_dut(scenario);
        end

    endtask

    string vcd_file;

    initial begin
        if (!$value$plusargs("VCD=%s", vcd_file))
            vcd_file = "sync_fifo.vcd";

        $dumpfile(vcd_file);
        $dumpvars(0, tb_sync_fifo);
    end

    // Simulation Watchdog

    initial begin
        #(1000 * FIFO_DEPTH + 5000);
        $fatal(1, "Testbench timeout");
    end

    integer i;

    initial begin

        rst_n          = 1'b0;
        wr_en          = 1'b0;
        rd_en          = 1'b0;
        data_in        = '0;

        ref_wr_idx     = 0;
        ref_rd_idx     = 0;
        ref_count      = 0;
        expected_data  = '0;
        expected_valid = 1'b0;

        checks = 0;
        resets = 0;

        $display("========================================");
        $display("SYNCHRONOUS FIFO DIRECTED VERIFICATION");
        $display("DATA_WIDTH = %0d", DATA_WIDTH);
        $display("FIFO_DEPTH = %0d", FIFO_DEPTH);
        $display("========================================");

        // --------------------------------------
        // TEST 1: Initial Reset
        // --------------------------------------

        $display("TEST 1: Initial reset");

        reset_fifo("initial reset");

        // --------------------------------------
        // TEST 2: Underflow
        // --------------------------------------

        $display("TEST 2: Underflow");

        apply_cycle(0, 1, '0, "read while empty");

        // --------------------------------------
        // TEST 3: First Write and Read
        // --------------------------------------

        $display("TEST 3: First write/read");

        apply_cycle(1, 0, make_data(1), "first write");
        apply_cycle(0, 0, '0, "idle after write");
        apply_cycle(0, 1, '0, "first read");
        apply_cycle(0, 0, '0, "output hold");

        // --------------------------------------
        // TEST 4: Reset During Activity
        // --------------------------------------

        $display("TEST 4: Reset during activity");

        apply_cycle(1, 0, make_data(2), "write before reset");
        apply_cycle(1, 0, make_data(3), "second write");

        reset_fifo("reset with pending data");

        // --------------------------------------
        // TEST 5: Fill FIFO
        // --------------------------------------

        $display("TEST 5: FIFO fill");

        for (i = 0; i < FIFO_DEPTH; i = i + 1) begin
            apply_cycle(1, 0, make_data(100+i),
                        "fill FIFO");
        end

        // --------------------------------------
        // TEST 6: Overflow
        // --------------------------------------

        $display("TEST 6: Overflow");

        apply_cycle(1, 0, make_data(999),
                    "write while full");

        // --------------------------------------
        // TEST 7: Simultaneous Requests at Full
        // --------------------------------------

        $display("TEST 7: Simultaneous at full");

        apply_cycle(1, 1, make_data(1000),
                    "full: read accepted, write rejected");

        // --------------------------------------
        // TEST 8: Simultaneous in Partial FIFO
        // --------------------------------------

        $display("TEST 8: Simultaneous while partial");

        apply_cycle(1, 1, make_data(1001),
                    "partial: read and write accepted");

        // --------------------------------------
        // TEST 9: Drain FIFO
        // --------------------------------------

        $display("TEST 9: FIFO drain");

        while (ref_count > 0) begin
            apply_cycle(0, 1, '0, "drain FIFO");
        end

        apply_cycle(0, 1, '0, "underflow after drain");

        // --------------------------------------
        // TEST 10: Simultaneous Requests at Empty
        // --------------------------------------

        $display("TEST 10: Simultaneous at empty");

        apply_cycle(1, 1, make_data(2000),
                    "empty: write accepted, read rejected");

        apply_cycle(0, 1, '0, "read newly written data");

        // --------------------------------------
        // TEST 11: Repeated Pointer Wraparound
        // --------------------------------------

        $display("TEST 11: Pointer wraparound");

        for (i = 0; i < 3 * FIFO_DEPTH; i = i + 1) begin
            apply_cycle(1, 0, make_data(3000+i),
                        "wraparound write");

            apply_cycle(0, 1, '0,
                        "wraparound read");
        end

        // --------------------------------------
        // TEST 12: Continuous Simultaneous Traffic
        // --------------------------------------

        $display("TEST 12: Continuous read/write");

        apply_cycle(1, 0, make_data(4000),
                    "seed FIFO with one entry");

        for (i = 0; i < 3 * FIFO_DEPTH; i = i + 1) begin
            apply_cycle(1, 1, make_data(4001+i),
                        "continuous simultaneous traffic");
        end

        apply_cycle(0, 1, '0, "final drain");

        // --------------------------------------
        // Final Result
        // --------------------------------------

        $display("========================================");
        $display("ALL DIRECTED FIFO TESTS PASSED");
        $display("Checks performed = %0d", checks);
        $display("Reset operations = %0d", resets);
        $display("DATA_WIDTH = %0d", DATA_WIDTH);
        $display("FIFO_DEPTH = %0d", FIFO_DEPTH);
        $display("========================================");

        $finish;
    end

endmodule

`default_nettype wire