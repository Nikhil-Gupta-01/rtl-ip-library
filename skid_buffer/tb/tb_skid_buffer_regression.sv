
`timescale 1ns/1ps

module tb_skid_buffer_regression #(
    parameter int DATA_WIDTH = 8
);

    // ========================================================
    // 1. TESTBENCH CONFIGURATION
    // ========================================================

    localparam int CLK_PERIOD      = 10;
    localparam int BUFFER_CAPACITY = 2;

    localparam int VALID_PROBABILITY = 80;
    localparam int READY_PROBABILITY = 60;

    int unsigned seed = 101;
    int cycles = 1000;

    int unsigned rng_state;

    string vcd_file;


    // ========================================================
    // 2. SIGNAL DECLARATIONS
    // ========================================================

    logic clk;
    logic rst_n;

    logic                  in_valid;
    logic                  in_ready;
    logic [DATA_WIDTH-1:0] in_data;

    logic                  out_valid;
    logic                  out_ready;
    logic [DATA_WIDTH-1:0] out_data;


    // ========================================================
    // 3. DUT INSTANTIATION
    // ========================================================

    skid_buffer #(
        .DATA_WIDTH(DATA_WIDTH)
    ) dut (
        .clk       (clk),
        .rst_n     (rst_n),

        .in_valid  (in_valid),
        .in_ready  (in_ready),
        .in_data   (in_data),

        .out_valid (out_valid),
        .out_ready (out_ready),
        .out_data  (out_data)
    );


    // ========================================================
    // 4. CLOCK GENERATION
    // ========================================================

    initial clk = 1'b0;

    always #(CLK_PERIOD/2) clk = ~clk;


    // ========================================================
    // 5. REFERENCE MODEL AND COUNTERS
    // ========================================================

    logic [DATA_WIDTH-1:0] expected_queue[$];

    logic [DATA_WIDTH-1:0] expected_data;

    int input_count     = 0;
    int output_count    = 0;
    int discarded_count = 0;

    int cycle_count = 0;

    int input_stall_count   = 0;
    int output_stall_count  = 0;
    int simultaneous_count  = 0;

    int current_stall_length = 0;
    int maximum_stall_length = 0;

    int empty_count = 0;
    int busy_count  = 0;
    int full_count  = 0;

    int occupancy_before;


    // ========================================================
    // 6. FUNCTIONAL COVERAGE COUNTERS
    // ========================================================

    int empty_to_empty = 0;
    int empty_to_busy  = 0;

    int busy_to_empty  = 0;
    int busy_to_busy   = 0;
    int busy_to_busy_simultaneous = 0;
    int busy_to_full   = 0;

    int full_to_busy = 0;
    int full_to_full = 0;

    int covered_transitions = 0;


    // ========================================================
    // 7. PROTOCOL CHECKER SIGNALS
    // ========================================================

    logic previous_input_stall;
    logic previous_output_stall;

    logic [DATA_WIDTH-1:0] previous_input_data;
    logic [DATA_WIDTH-1:0] previous_output_data;

    logic expected_in_ready;
    logic expected_out_valid;

    logic push;
    logic pop;


    // ========================================================
    // 8. PSEUDORANDOM NUMBER GENERATOR
    // ========================================================

    // Xorshift32 generator.
    // The same initial seed produces the same sequence.

    function automatic int unsigned next_random();

        rng_state = rng_state ^ (rng_state << 13);
        rng_state = rng_state ^ (rng_state >> 17);
        rng_state = rng_state ^ (rng_state << 5);

        return rng_state;

    endfunction


    // --------------------------------------------------------
    // 8.1 RANDOM BOOLEAN GENERATION
    // --------------------------------------------------------

    function automatic logic random_bool(
        input int unsigned probability
    );

        return ((next_random() % 100) < probability);

    endfunction


    // --------------------------------------------------------
    // 8.2 PARAMETERIZED RANDOM PAYLOAD
    // --------------------------------------------------------

    function automatic logic [DATA_WIDTH-1:0] random_payload();

        logic [DATA_WIDTH-1:0] payload;

        int unsigned random_word;

        for (int i = 0; i < DATA_WIDTH; i++) begin

            if ((i % 32) == 0)
                random_word = next_random();

            payload[i] = random_word[i % 32];

        end

        return payload;

    endfunction


    // ========================================================
    // 9. SCOREBOARD AND PROTOCOL CHECKER
    // ========================================================

    always @(posedge clk or negedge rst_n) begin

        if (!rst_n) begin

            discarded_count =
                discarded_count + expected_queue.size();

            expected_queue.delete();

            previous_input_stall  = 1'b0;
            previous_output_stall = 1'b0;

            previous_input_data  = '0;
            previous_output_data = '0;

            current_stall_length = 0;

        end else begin

            cycle_count = cycle_count + 1;


            // ------------------------------------------------
            // 9.1 EXPECTED OCCUPANCY
            // ------------------------------------------------

            occupancy_before = expected_queue.size();

            expected_in_ready =
                (occupancy_before < BUFFER_CAPACITY);

            expected_out_valid =
                (occupancy_before != 0);


            // ------------------------------------------------
            // 9.2 READY AND VALID CHECK
            // ------------------------------------------------

            if (in_ready !== expected_in_ready)

                $fatal(1,
                    "READY mismatch: Seed=%0d Cycle=%0d Expected=%b Actual=%b Occupancy=%0d",
                    seed,
                    cycle_count,
                    expected_in_ready,
                    in_ready,
                    occupancy_before);

            if (out_valid !== expected_out_valid)

                $fatal(1,
                    "VALID mismatch: Seed=%0d Cycle=%0d Expected=%b Actual=%b Occupancy=%0d",
                    seed,
                    cycle_count,
                    expected_out_valid,
                    out_valid,
                    occupancy_before);


            // ------------------------------------------------
            // 9.3 INPUT PROTOCOL CHECK
            // ------------------------------------------------

            if (previous_input_stall) begin

                if (in_valid !== 1'b1)

                    $fatal(1,
                        "INPUT VALID dropped during stall: Seed=%0d Cycle=%0d",
                        seed, cycle_count);

                if (in_data !== previous_input_data)

                    $fatal(1,
                        "INPUT DATA changed during stall: Seed=%0d Cycle=%0d",
                        seed, cycle_count);

            end


            // ------------------------------------------------
            // 9.4 OUTPUT PROTOCOL CHECK
            // ------------------------------------------------

            if (previous_output_stall) begin

                if (out_valid !== 1'b1)

                    $fatal(1,
                        "OUTPUT VALID dropped during stall: Seed=%0d Cycle=%0d",
                        seed, cycle_count);

                if (out_data !== previous_output_data)

                    $fatal(1,
                        "OUTPUT DATA changed during stall: Seed=%0d Cycle=%0d",
                        seed, cycle_count);

            end


            // ------------------------------------------------
            // 9.5 CHECK VALID OUTPUT PAYLOAD
            // ------------------------------------------------

            if (out_valid) begin

                if (expected_queue.size() == 0)

                    $fatal(1,
                        "Unexpected valid output: Seed=%0d Cycle=%0d",
                        seed, cycle_count);

                if (out_data !== expected_queue[0])

                    $fatal(1,
                        "DATA mismatch: Seed=%0d Cycle=%0d Expected=%h Actual=%h",
                        seed,
                        cycle_count,
                        expected_queue[0],
                        out_data);

            end


            // ------------------------------------------------
            // 9.6 DETERMINE HANDSHAKES
            // ------------------------------------------------

            push = in_valid && in_ready;
            pop  = out_valid && out_ready;


            // ------------------------------------------------
            // 9.7 RECORD OCCUPANCY COVERAGE
            // ------------------------------------------------

            case (occupancy_before)

                0: empty_count = empty_count + 1;

                1: busy_count = busy_count + 1;

                2: full_count = full_count + 1;

                default:

                    $fatal(1,
                        "Invalid reference occupancy");

            endcase


            // ------------------------------------------------
            // 9.8 RECORD STATE TRANSITION COVERAGE
            // ------------------------------------------------

            case (occupancy_before)

                0: begin

                    if (push)
                        empty_to_busy++;
                    else
                        empty_to_empty++;

                end


                1: begin

                    case ({push, pop})

                        2'b00:
                            busy_to_busy++;

                        2'b01:
                            busy_to_empty++;

                        2'b10:
                            busy_to_full++;

                        2'b11:
                            busy_to_busy_simultaneous++;

                        default:

                            $fatal(1,
                                "Unknown handshake combination");

                    endcase

                end


                2: begin

                    if (pop)
                        full_to_busy++;
                    else
                        full_to_full++;

                end

                default:

                    $fatal(1,
                        "Invalid occupancy during coverage");

            endcase


            // ------------------------------------------------
            // 9.9 RECORD STALL AND THROUGHPUT EVENTS
            // ------------------------------------------------

            if (in_valid && !in_ready)
                input_stall_count++;

            if (out_valid && !out_ready) begin

                output_stall_count++;

                current_stall_length++;

                if (current_stall_length >
                    maximum_stall_length)

                    maximum_stall_length =
                        current_stall_length;

            end else begin

                current_stall_length = 0;

            end

            if (push && pop)
                simultaneous_count++;


            // ------------------------------------------------
            // 9.10 PROCESS OUTPUT HANDSHAKE
            // ------------------------------------------------

            if (pop) begin

                if (expected_queue.size() == 0)

                    $fatal(1,
                        "Unexpected output transaction");

                expected_data =
                    expected_queue.pop_front();

                if (out_data !== expected_data)

                    $fatal(1,
                        "DATA mismatch: Seed=%0d Cycle=%0d Expected=%h Actual=%h",
                        seed,
                        cycle_count,
                        expected_data,
                        out_data);

                output_count++;

            end


            // ------------------------------------------------
            // 9.11 PROCESS INPUT HANDSHAKE
            // ------------------------------------------------

            if (push) begin

                expected_queue.push_back(in_data);

                input_count++;

            end


            // ------------------------------------------------
            // 9.12 CHECK MAXIMUM CAPACITY
            // ------------------------------------------------

            if (expected_queue.size() > BUFFER_CAPACITY)

                $fatal(1,
                    "Buffer capacity exceeded");


            // ------------------------------------------------
            // 9.13 TRANSACTION ACCOUNTING
            // ------------------------------------------------

            if (input_count !=
                (output_count +
                 discarded_count +
                 expected_queue.size()))

                $fatal(1,
                    "Transaction accounting mismatch");


            // ------------------------------------------------
            // 9.14 SAVE PROTOCOL HISTORY
            // ------------------------------------------------

            previous_input_stall =
                in_valid && !in_ready;

            previous_output_stall =
                out_valid && !out_ready;

            previous_input_data  = in_data;
            previous_output_data = out_data;

        end

    end


    // ========================================================
    // 10. RESET TASK
    // ========================================================

    task automatic apply_reset();

        @(negedge clk);

        rst_n     = 1'b0;
        in_valid  = 1'b0;
        in_data   = '0;
        out_ready = 1'b0;

        #1;

        if (out_valid !== 1'b0 ||
            in_ready !== 1'b0)

            $fatal(1,
                "Incorrect interface behaviour during reset");

        repeat (3) @(posedge clk);

        @(negedge clk);

        rst_n = 1'b1;

        #1;

        if (out_valid !== 1'b0 ||
            in_ready !== 1'b1)

            $fatal(1,
                "Incorrect interface behaviour after reset");

    endtask


    // ========================================================
    // 11. RANDOMIZED STIMULUS TASK
    // ========================================================

    task automatic random_cycle();

        @(negedge clk);


        // ----------------------------------------------------
        // 11.1 RANDOMIZED SOURCE DRIVER
        // ----------------------------------------------------

        if (previous_input_stall) begin

            // Previous transaction has not been accepted.
            // Preserve both valid and payload.

            in_valid = 1'b1;

            // in_data retains its previous value.

        end else begin

            // No pending unaccepted transaction.
            // A new transaction may be generated.

            in_valid = random_bool(VALID_PROBABILITY);

            if (in_valid)
                in_data = random_payload();

        end


        // ----------------------------------------------------
        // 11.2 RANDOMIZED SINK DRIVER
        // ----------------------------------------------------

        out_ready = random_bool(READY_PROBABILITY);


        // ----------------------------------------------------
        // 11.3 WAIT FOR DUT AND SCOREBOARD
        // ----------------------------------------------------

        @(posedge clk);

        #1;

    endtask


    // ========================================================
    // 12. DRAIN BUFFER
    // ========================================================

    task automatic drain_buffer();

        // Stop generating new transactions.
        // Complete any previously stalled input transaction.
        // Keep the destination ready.

        repeat (8) begin

            @(negedge clk);

            out_ready = 1'b1;

            if (previous_input_stall) begin

                in_valid = 1'b1;

                // Preserve the pending input payload.

            end else begin

                in_valid = 1'b0;

            end

            @(posedge clk);

            #1;

        end


        // ----------------------------------------------------
        // FINAL DRAIN CHECKS
        // ----------------------------------------------------

        if (previous_input_stall)

            $fatal(1,
                "Pending source transaction not accepted");

        if (expected_queue.size() != 0)

            $fatal(1,
                "DATA LOSS: %0d pending transactions after drain",
                expected_queue.size());

        if (out_valid !== 1'b0)

            $fatal(1,
                "Unexpected out_valid after drain");

        if (in_ready !== 1'b1)

            $fatal(1,
                "Buffer not ready after drain");

    endtask


    // ========================================================
    // 13. FUNCTIONAL COVERAGE REPORT
    // ========================================================

    task automatic report_coverage();

        covered_transitions = 0;

        if (empty_to_empty > 0)
            covered_transitions++;

        if (empty_to_busy > 0)
            covered_transitions++;

        if (busy_to_empty > 0)
            covered_transitions++;

        if (busy_to_busy > 0)
            covered_transitions++;

        if (busy_to_busy_simultaneous > 0)
            covered_transitions++;

        if (busy_to_full > 0)
            covered_transitions++;

        if (full_to_busy > 0)
            covered_transitions++;

        if (full_to_full > 0)
            covered_transitions++;


        $display("");
        $display("========================================");
        $display("FUNCTIONAL COVERAGE SUMMARY");
        $display("========================================");

        $display("EMPTY -> EMPTY       : %0d",
                 empty_to_empty);

        $display("EMPTY -> BUSY        : %0d",
                 empty_to_busy);

        $display("BUSY  -> EMPTY       : %0d",
                 busy_to_empty);

        $display("BUSY  -> BUSY (HOLD) : %0d",
                 busy_to_busy);

        $display("BUSY  -> BUSY (P&P)  : %0d",
                 busy_to_busy_simultaneous);

        $display("BUSY  -> FULL        : %0d",
                 busy_to_full);

        $display("FULL  -> BUSY        : %0d",
                 full_to_busy);

        $display("FULL  -> FULL        : %0d",
                 full_to_full);

        $display("----------------------------------------");

        $display("Covered transitions  : %0d / 8",
                 covered_transitions);

        $display("Transition coverage  : %0.2f%%",
                 (100.0 * covered_transitions) / 8.0);

        $display("========================================");

    endtask


    // ========================================================
    // 14. MAIN REGRESSION CONTROLLER
    // ========================================================

    initial begin

        rst_n     = 1'b0;
        in_valid  = 1'b0;
        in_data   = '0;
        out_ready = 1'b0;


        // ----------------------------------------------------
        // 14.1 READ RUNTIME ARGUMENTS
        // ----------------------------------------------------

        if (!$value$plusargs("SEED=%d", seed))
            seed = 101;

        if (!$value$plusargs("CYCLES=%d", cycles))
            cycles = 1000;

        if (cycles <= 0)

            $fatal(1,
                "CYCLES must be greater than zero");


        // ----------------------------------------------------
        // 14.2 INITIALIZE RANDOM GENERATOR
        // ----------------------------------------------------

        // Xorshift32 must not start from zero.

        rng_state = (seed == 0) ? 32'd1 : seed;


        // ----------------------------------------------------
        // 14.3 WAVEFORM GENERATION
        // ----------------------------------------------------

        if ($value$plusargs("VCD=%s", vcd_file)) begin

            $dumpfile(vcd_file);
            $dumpvars(0, tb_skid_buffer_regression);

        end


        // ----------------------------------------------------
        // 14.4 PRINT CONFIGURATION
        // ----------------------------------------------------

        $display("");
        $display("========================================");
        $display("SKID BUFFER RANDOMIZED REGRESSION");
        $display("========================================");

        $display("DATA_WIDTH        : %0d", DATA_WIDTH);
        $display("BUFFER_CAPACITY   : %0d", BUFFER_CAPACITY);
        $display("SEED              : %0d", seed);
        $display("INITIAL RNG STATE : %0d", rng_state);
        $display("CYCLES            : %0d", cycles);

        $display("VALID PROBABILITY : %0d%%",
                 VALID_PROBABILITY);

        $display("READY PROBABILITY : %0d%%",
                 READY_PROBABILITY);

        $display("========================================");


        // ----------------------------------------------------
        // 14.5 RESET
        // ----------------------------------------------------

        apply_reset();


        // ----------------------------------------------------
        // 14.6 RANDOMIZED VERIFICATION
        // ----------------------------------------------------

        for (int i = 0; i < cycles; i++) begin

            random_cycle();

        end


        // ----------------------------------------------------
        // 14.7 COMPLETE PENDING TRANSACTIONS
        // ----------------------------------------------------

        drain_buffer();


        // ----------------------------------------------------
        // 14.8 FINAL TRANSACTION ACCOUNTING
        // ----------------------------------------------------

        if (input_count !=
            (output_count + discarded_count))

            $fatal(1,
                "Final transaction accounting mismatch");

        if (expected_queue.size() != 0)

            $fatal(1,
                "Pending transactions remain");


        // ----------------------------------------------------
        // 14.9 FUNCTIONAL COVERAGE
        // ----------------------------------------------------

        report_coverage();


        // ----------------------------------------------------
        // 14.10 FINAL REGRESSION SUMMARY
        // ----------------------------------------------------

        $display("");
        $display("========================================");
        $display("REGRESSION SUMMARY");
        $display("========================================");

        $display("DATA_WIDTH             : %0d",
                 DATA_WIDTH);

        $display("SEED                   : %0d",
                 seed);

        $display("Random stimulus cycles : %0d",
                 cycles);

        $display("Total monitored cycles : %0d",
                 cycle_count);

        $display("Input transactions     : %0d",
                 input_count);

        $display("Output transactions    : %0d",
                 output_count);

        $display("Discarded transactions : %0d",
                 discarded_count);

        $display("Pending transactions   : %0d",
                 expected_queue.size());

        $display("Input stall cycles     : %0d",
                 input_stall_count);

        $display("Output stall cycles    : %0d",
                 output_stall_count);

        $display("Maximum output stall   : %0d",
                 maximum_stall_length);

        $display("Simultaneous push/pop  : %0d",
                 simultaneous_count);

        $display("EMPTY cycles           : %0d",
                 empty_count);

        $display("BUSY cycles            : %0d",
                 busy_count);

        $display("FULL cycles            : %0d",
                 full_count);

        $display("========================================");

        $display(
            "REGRESSION PASS: DATA_WIDTH=%0d SEED=%0d CYCLES=%0d",
            DATA_WIDTH,
            seed,
            cycles
        );

        $finish;

    end


    // ========================================================
    // 15. SIMULATION WATCHDOG
    // ========================================================

    initial begin

        // Allow runtime argument initialization.

        #1;

        #(64'd10 * (64'(cycles) + 100));

        $fatal(1,
            "Simulation timeout: Seed=%0d",
            seed);

    end

endmodule
