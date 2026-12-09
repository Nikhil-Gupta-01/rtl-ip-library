
`timescale 1ns/1ps

module tb_sync_fifo_regression #(
    parameter integer DATA_WIDTH = 8,
    parameter integer FIFO_DEPTH = 16
);

    localparam integer COUNT_WIDTH = $clog2(FIFO_DEPTH) + 1;
    localparam integer MAX_RANDOM_CYCLES = 20000;

    // ==========================================
    // DUT Signals
    // ==========================================

    logic clk;
    logic rst_n;
    logic wr_en;
    logic rd_en;

    logic [DATA_WIDTH-1:0] data_in;
    logic [DATA_WIDTH-1:0] data_out;

    logic full;
    logic empty;
    logic rd_valid;
    logic [COUNT_WIDTH-1:0] occupancy;

    // ==========================================
    // DUT
    // ==========================================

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

    // ==========================================
    // Clock: 10 ns Period
    // ==========================================

    initial clk = 1'b0;

    always #5 clk = ~clk;

    // ==========================================
    // Independent Reference Model
    // ==========================================

    logic [DATA_WIDTH-1:0] ref_memory [0:FIFO_DEPTH-1];

    integer ref_wr_idx;
    integer ref_rd_idx;
    integer ref_count;

    logic [DATA_WIDTH-1:0] expected_data;
    logic expected_valid;

    // ==========================================
    // Seed and Regression Controls
    // ==========================================

    integer seed;
    integer initial_seed;
    integer random_cycles;

    integer random_value;
    logic random_write;
    logic random_read;
    logic [DATA_WIDTH-1:0] random_data;

    integer step_number;
    integer checks;
    integer i;

    // ==========================================
    // Coverage Counters
    // ==========================================

    integer cov_write;
    integer cov_read;
    integer cov_overflow;
    integer cov_underflow;
    integer cov_both_empty;
    integer cov_both_full;
    integer cov_both_partial;
    integer cov_wr_wrap;
    integer cov_rd_wrap;
    integer cov_idle;

    // ==========================================
    // Scoreboard
    // ==========================================

    task automatic check_dut(input string scenario);

        begin

            if (empty !== (ref_count == 0))
                $fatal(1,
                    "[%s] EMPTY mismatch: got=%b expected=%b seed=%0d step=%0d",
                    scenario, empty, (ref_count == 0),
                    initial_seed, step_number);

            if (full !== (ref_count == FIFO_DEPTH))
                $fatal(1,
                    "[%s] FULL mismatch: got=%b expected=%b seed=%0d step=%0d",
                    scenario, full, (ref_count == FIFO_DEPTH),
                    initial_seed, step_number);

            if (occupancy !== ref_count[COUNT_WIDTH-1:0])
                $fatal(1,
                    "[%s] OCCUPANCY mismatch: got=%0d expected=%0d seed=%0d step=%0d",
                    scenario, occupancy, ref_count,
                    initial_seed, step_number);

            if (rd_valid !== expected_valid)
                $fatal(1,
                    "[%s] RD_VALID mismatch: got=%b expected=%b seed=%0d step=%0d",
                    scenario, rd_valid, expected_valid,
                    initial_seed, step_number);

            if (data_out !== expected_data)
                $fatal(1,
                    "[%s] DATA mismatch: got=%h expected=%h seed=%0d step=%0d",
                    scenario, data_out, expected_data,
                    initial_seed, step_number);
            
            // Count Scoreboard Calls
            checks = checks + 1;

        end

    endtask

    // ==========================================
    // Reset DUT and Reference Model
    // ==========================================

    task automatic reset_fifo;
        logic reset_was_released;

        begin
            @(negedge clk);

            reset_was_released = (rst_n === 1'b1);

            rst_n   = 1'b0;
            wr_en   = 1'b0;
            rd_en   = 1'b0;
            data_in = '0;

            if (reset_was_released) begin
                #1;
                check_dut("reset asserted before posedge");
            end

            @(posedge clk);

            ref_wr_idx    = 0;
            ref_rd_idx    = 0;
            ref_count     = 0;
            expected_data = '0;
            expected_valid = 1'b0;

            #1;
            check_dut("reset");

            @(negedge clk);
            rst_n = 1'b1;
        end

    endtask

    // ==========================================
    // One Transaction + Reference Update
    // ==========================================

    task automatic apply_cycle(
        input logic req_write,
        input logic req_read,
        input logic [DATA_WIDTH-1:0] write_data,
        input string scenario
    );

        logic accept_write;
        logic accept_read;
        integer count_before;

        begin
            @(negedge clk);

            wr_en   = req_write;
            rd_en   = req_read;
            data_in = write_data;

            count_before = ref_count;

            // Acceptance uses pre-edge occupancy.
            accept_write = req_write &&
                           (count_before < FIFO_DEPTH);

            accept_read = req_read &&
                          (count_before > 0);

            @(posedge clk);

            step_number = step_number + 1;

            // Update coverage.
            if (!req_write && !req_read)
                cov_idle = cov_idle + 1;

            if (accept_write)
                cov_write = cov_write + 1;

            if (accept_read)
                cov_read = cov_read + 1;

            if (req_write && !accept_write)
                cov_overflow = cov_overflow + 1;

            if (req_read && !accept_read)
                cov_underflow = cov_underflow + 1;

            if (req_write && req_read) begin
                if (count_before == 0)
                    cov_both_empty = cov_both_empty + 1;
                else if (count_before == FIFO_DEPTH)
                    cov_both_full = cov_both_full + 1;
                else
                    cov_both_partial = cov_both_partial + 1;
            end

            // Read oldest expected value.
            if (accept_read) begin

                expected_data = ref_memory[ref_rd_idx];

                if (ref_rd_idx == FIFO_DEPTH-1)
                    cov_rd_wrap = cov_rd_wrap + 1;

                ref_rd_idx = (ref_rd_idx + 1)
                             % FIFO_DEPTH;
            end

            // Store expected write data.
            if (accept_write) begin

                ref_memory[ref_wr_idx] = write_data;

                if (ref_wr_idx == FIFO_DEPTH-1)
                    cov_wr_wrap = cov_wr_wrap + 1;

                ref_wr_idx = (ref_wr_idx + 1)
                             % FIFO_DEPTH;
            end

            // Update occupancy and read-valid.
            ref_count = count_before
                        + (accept_write ? 1 : 0)
                        - (accept_read ? 1 : 0);

            expected_valid = accept_read;

            if ((ref_count < 0) ||
                (ref_count > FIFO_DEPTH))
                $fatal(1, "Reference model count invalid");

            // Wait for DUT registered outputs.
            #1;
            check_dut(scenario);

        end

    endtask

    // ==========================================
    // Waveform Generation
    // ==========================================

    string vcd_file;

    initial begin

        if (!$value$plusargs("VCD=%s", vcd_file))
            vcd_file = "sync_fifo_regression.vcd";

        $dumpfile(vcd_file);
        $dumpvars(0, tb_sync_fifo_regression);

    end

    // ==========================================
    // Simulation Watchdog
    // ==========================================

    initial begin
        #(10 * (MAX_RANDOM_CYCLES + 10*FIFO_DEPTH + 100));
        $fatal(1, "REGRESSION_TIMEOUT");
    end

    // ==========================================
    // Main Regression
    // ==========================================

    initial begin

        rst_n  = 1'b0;
        wr_en  = 1'b0;
        rd_en  = 1'b0;
        data_in = '0;

        ref_wr_idx = 0;
        ref_rd_idx = 0;
        ref_count = 0;
        expected_data = '0;
        expected_valid = 1'b0;

        step_number = 0;
        checks = 0;

        cov_write = 0;
        cov_read = 0;
        cov_overflow = 0;
        cov_underflow = 0;
        cov_both_empty = 0;
        cov_both_full = 0;
        cov_both_partial = 0;
        cov_wr_wrap = 0;
        cov_rd_wrap = 0;
        cov_idle = 0;

        // Default seed and random cycle count.
        seed = 0001;
        random_cycles = 1000;

        if ($value$plusargs("SEED=%d", seed))
            $display("Using user-provided seed");

        if ($value$plusargs("CYCLES=%d", random_cycles))
            $display("Using user-provided cycle count");

        if (random_cycles < 1 ||
            random_cycles > MAX_RANDOM_CYCLES)
            $fatal(1, "Invalid CYCLES value");

        initial_seed = seed;

        $display("=======================================");
        $display("SEEDED FIFO REGRESSION");
        $display("DATA_WIDTH    = %0d", DATA_WIDTH);
        $display("FIFO_DEPTH    = %0d", FIFO_DEPTH);
        $display("SEED          = %0d", initial_seed);
        $display("RANDOM CYCLES = %0d", random_cycles);
        $display("=======================================");

        // --------------------------------------
        // Phase 1: Reset
        // --------------------------------------

        reset_fifo();

        // --------------------------------------
        // Phase 2: Boundary Setup
        // --------------------------------------

        $display("Phase 2: Boundary scenarios");

        // Empty read: rejected.
        apply_cycle(0, 1, '0, "empty read");

        // Both requested at empty:
        // write accepted, read rejected.
        apply_cycle(1, 1, '1, "both at empty");

        // Read the single stored entry.
        apply_cycle(0, 1, '0, "drain single word");

        // Fill to capacity.
        for (i = 0; i < FIFO_DEPTH; i = i + 1)
            apply_cycle(1, 0, i + 1, "fill to full");

        // Write while full: rejected.
        apply_cycle(1, 0, '1, "overflow");

        // Both at full: read only.
        apply_cycle(1, 1, '1, "both at full");

        // Both while partially occupied.
        apply_cycle(1, 1, '1, "both while partial");

        // Drain to empty.
        while (ref_count > 0)
            apply_cycle(0, 1, '0, "drain after full");

        // Force multiple pointer wraps.
        for (i = 0; i < 2*FIFO_DEPTH; i = i + 1) begin
            apply_cycle(1, 0, i, "wrap write");
            apply_cycle(0, 1, '0, "wrap read");
        end

        $display("Testing reset during active operation");

        // Put two entries in FIFO.
        apply_cycle(1, 0, 'hA5, "pre-reset write 1");
        apply_cycle(1, 0, 'h5A, "pre-reset write 2");

        // Read one entry, leaving one pending.
        apply_cycle(0, 1, '0, "pre-reset read");

        // Reset when occupancy is nonzero.
        reset_fifo();

        // Confirm FIFO operates normally after reset.
        apply_cycle(1, 0, 'h3C, "post-reset write");
        apply_cycle(0, 1, '0, "post-reset read");

        // --------------------------------------
        // Phase 3: Seeded Random Traffic
        // --------------------------------------

        $display("Phase 3: Seeded random traffic");

        for (i = 0; i < random_cycles; i = i + 1) begin

            random_value = $random(seed);

            // First third: mostly writes.
            if (i < random_cycles/3) begin
                // Write - 75% and Read - 25%
                random_write = (random_value[9:8] != 2'b00);
                random_read  = (random_value[9:8] == 2'b00);
            end

            // Second third: mostly reads.
            else if (i < (2*random_cycles)/3) begin
                random_write = (random_value[9:8] == 2'b00);
                random_read  = (random_value[9:8] != 2'b00);
            end

            // Final third: balanced traffic.
            else begin
                random_write = random_value[8];
                random_read  = random_value[16];
            end

            random_data = $random(seed);

            apply_cycle(
                random_write,
                random_read,
                random_data,
                "seeded random traffic"
            );

        end

        // --------------------------------------
        // Phase 4: Final Drain
        // --------------------------------------

        $display("Phase 4: Final drain");

        while (ref_count > 0)
            apply_cycle(0, 1, '0, "final drain");

        apply_cycle(0, 0, '0, "final idle");

        // --------------------------------------
        // Coverage Summary
        // --------------------------------------

        $display("=======================================");
        $display("REGRESSION COVERAGE SUMMARY");
        $display("Accepted writes    = %0d", cov_write);
        $display("Accepted reads     = %0d", cov_read);
        $display("Rejected writes    = %0d", cov_overflow);
        $display("Rejected reads     = %0d", cov_underflow);
        $display("Both at empty      = %0d", cov_both_empty);
        $display("Both at full       = %0d", cov_both_full);
        $display("Both while partial = %0d", cov_both_partial);
        $display("Write wraps        = %0d", cov_wr_wrap);
        $display("Read wraps         = %0d", cov_rd_wrap);
        $display("Idle cycles        = %0d", cov_idle);
        $display("Scoreboard checks  = %0d", checks);
        $display("=======================================");

        // Require important scenarios to be exercised.
        if (cov_write == 0 ||
            cov_read == 0 ||
            cov_overflow == 0 ||
            cov_underflow == 0 ||
            cov_both_empty == 0 ||
            cov_both_full == 0 ||
            cov_both_partial == 0 ||
            cov_wr_wrap < 2 ||
            cov_rd_wrap < 2)
            $fatal(1, "REGRESSION_COVERAGE_MISSING");

        $display("=======================================");
        $display("REGRESSION PASS");
        $display("CONFIG = W%0d_D%0d",
                 DATA_WIDTH, FIFO_DEPTH);
        $display("SEED = %0d", initial_seed);
        $display("RANDOM CYCLES = %0d", random_cycles);
        $display("=======================================");

        $finish;

    end

endmodule
