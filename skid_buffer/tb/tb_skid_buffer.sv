`timescale 1ns/1ps

module tb_skid_buffer #(
    parameter int DATA_WIDTH = 8
); 

    localparam int CLK_PERIOD = 10;
    localparam int BUFFER_CAPACITY = 2;

    logic clk;
    logic rst_n;

    logic                  in_valid;
    logic                  in_ready;
    logic [DATA_WIDTH-1:0] in_data;

    logic                  out_valid;
    logic                  out_ready;
    logic [DATA_WIDTH-1:0] out_data;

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

    initial clk = 1'b0;

    always #(CLK_PERIOD/2) clk = ~clk;


    string vcd_file;

    initial begin

        if ($value$plusargs("VCD=%s", vcd_file)) begin

            $dumpfile(vcd_file);
            $dumpvars(0, tb_skid_buffer);

        end

    end


    // $ symbol means undefined range
    logic [DATA_WIDTH-1:0] expected_queue[$];

    logic [DATA_WIDTH-1:0] expected_data;

    int input_count     = 0;
    int output_count    = 0;
    int discarded_count = 0;

    int tests_passed    = 0;

    int simultaneous_count = 0;
    int stall_count        = 0;
    int full_count         = 0;

    string current_test;

    logic previous_input_stall;
    logic previous_output_stall;

    logic [DATA_WIDTH-1:0] previous_input_data;
    logic [DATA_WIDTH-1:0] previous_output_data;

    logic expected_in_ready;
    logic expected_out_valid;


    always @(posedge clk or negedge rst_n) begin

        if (!rst_n) begin

            // Reset discards all pending transactions.

            // discarded_count - means the number of accepted transactions that 
            // were removed from the skid buffer because of reset
            discarded_count =
                discarded_count + expected_queue.size();

            expected_queue.delete();

            previous_input_stall  = 1'b0;
            previous_output_stall = 1'b0;

            previous_input_data  = '0;
            previous_output_data = '0;

        end else begin

            if ((in_ready !== 1'b0) &&
                (in_ready !== 1'b1))

                $fatal(1,
                    "[%s] in_ready contains X/Z",
                    current_test);

            if ((out_valid !== 1'b0) &&
                (out_valid !== 1'b1))

                $fatal(1,
                    "[%s] out_valid contains X/Z",
                    current_test);

            expected_in_ready =
                (expected_queue.size() < BUFFER_CAPACITY);

            expected_out_valid =
                (expected_queue.size() != 0);

            if (in_ready !== expected_in_ready)

                $fatal(1,
                    "[%s] READY mismatch: Expected=%b Actual=%b Occupancy=%0d",
                    current_test,
                    expected_in_ready,
                    in_ready,
                    expected_queue.size());

            if (out_valid !== expected_out_valid)

                $fatal(1,
                    "[%s] VALID mismatch: Expected=%b Actual=%b Occupancy=%0d",
                    current_test,
                    expected_out_valid,
                    out_valid,
                    expected_queue.size());

            if (previous_input_stall) begin

                if (in_valid !== 1'b1)

                    $fatal(1,
                        "[%s] INPUT VALID dropped during stall",
                        current_test);

                if (in_data !== previous_input_data)

                    $fatal(1,
                        "[%s] INPUT DATA changed during stall",
                        current_test);

            end

            if (previous_output_stall) begin

                if (out_valid !== 1'b1)

                    $fatal(1,
                        "[%s] OUTPUT VALID dropped during stall",
                        current_test);

                if (out_data !== previous_output_data)

                    $fatal(1,
                        "[%s] OUTPUT DATA changed during stall",
                        current_test);

            end

            if (out_valid) begin

                if (expected_queue.size() == 0)

                    $fatal(1,
                        "[%s] Unexpected valid output",
                        current_test);

                if (out_data !== expected_queue[0])

                    $fatal(1,
                        "[%s] DATA mismatch: Expected=%h Actual=%h",
                        current_test,
                        expected_queue[0],
                        out_data);

            end

            if (in_valid && in_ready &&
                out_valid && out_ready)

                simultaneous_count =
                    simultaneous_count + 1;

            if (out_valid && !out_ready)

                stall_count = stall_count + 1;

            if (expected_queue.size() == BUFFER_CAPACITY)

                full_count = full_count + 1;

            if (out_valid && out_ready) begin

                if (expected_queue.size() == 0)

                    $fatal(1,
                        "[%s] Unexpected output transaction",
                        current_test);

                expected_data =
                    expected_queue.pop_front();

                if (out_data !== expected_data)

                    $fatal(1,
                        "[%s] DATA mismatch: Expected=%h Actual=%h",
                        current_test,
                        expected_data,
                        out_data);

                output_count = output_count + 1;

            end

            if (in_valid && in_ready) begin

                expected_queue.push_back(in_data);

                input_count = input_count + 1;

            end

            if (expected_queue.size() > BUFFER_CAPACITY)

                $fatal(1,
                    "[%s] Buffer capacity exceeded: %0d",
                    current_test,
                    expected_queue.size());


            if (input_count !=
                (output_count +
                 discarded_count +
                 expected_queue.size()))

                $fatal(1,
                    "[%s] Transaction accounting mismatch",
                    current_test);


            previous_input_stall =
                in_valid && !in_ready;

            previous_output_stall =
                out_valid && !out_ready;

            previous_input_data  = in_data;
            previous_output_data = out_data;

        end

    end


    // ========================================================
    // 8. REUSABLE TESTBENCH TASKS
    // ========================================================


    task automatic start_test(input string test_name);

        current_test = test_name;

        $display("");
        $display("========================================");
        $display("RUNNING: %s", current_test);
        $display("========================================");

    endtask

    task automatic pass_test;

        tests_passed = tests_passed + 1;

        $display("PASS: %s", current_test);

    endtask

    task automatic apply_reset;

        @(negedge clk);

        rst_n     = 1'b0;
        in_valid  = 1'b0;
        in_data   = '0;
        out_ready = 1'b0;

        #1;

        if (out_valid !== 1'b0)

            $fatal(1,
                "[%s] out_valid not cleared during reset",
                current_test);

        if (in_ready !== 1'b0)

            $fatal(1,
                "[%s] in_ready not cleared during reset",
                current_test);

        repeat (3) @(posedge clk);

        @(negedge clk);

        rst_n = 1'b1;

        #1;

        if (out_valid !== 1'b0)

            $fatal(1,
                "[%s] out_valid asserted after reset",
                current_test);

        if (in_ready !== 1'b1)

            $fatal(1,
                "[%s] in_ready not asserted after reset",
                current_test);

        if (expected_queue.size() != 0)

            $fatal(1,
                "[%s] Scoreboard not empty after reset",
                current_test);

    endtask

    task automatic drive_cycle(
        input logic                  valid_value,
        input logic [DATA_WIDTH-1:0] data_value,
        input logic                  ready_value
    );

        @(negedge clk);

        in_valid  = valid_value;
        in_data   = data_value;
        out_ready = ready_value;

        @(posedge clk);

        #1;

    endtask

    task automatic send_data(
        input logic [DATA_WIDTH-1:0] data_value,
        input logic                  ready_value
    );

        @(negedge clk);

        in_valid  = 1'b1;
        in_data   = data_value;
        out_ready = ready_value;

        // Hold valid and data until input handshake.

        @(posedge clk);

        while (in_ready !== 1'b1)

            @(posedge clk);

        #1;

        @(negedge clk);

        in_valid = 1'b0;

        #1;

    endtask

    task automatic check_occupancy(
        input int expected_occupancy
    );

        if (expected_queue.size() != expected_occupancy)

            $fatal(1,
                "[%s] Occupancy mismatch: Expected=%0d Actual=%0d",
                current_test,
                expected_occupancy,
                expected_queue.size());

        if (in_ready !==
            (expected_occupancy < BUFFER_CAPACITY))

            $fatal(1,
                "[%s] Unexpected in_ready",
                current_test);

        if (out_valid !==
            (expected_occupancy != 0))

            $fatal(1,
                "[%s] Unexpected out_valid",
                current_test);

    endtask

    task automatic drain_buffer;

        // Call only when no unaccepted source transaction
        // is pending.

        repeat (4) begin

            drive_cycle(1'b0, '0, 1'b1);

        end

        if (expected_queue.size() != 0)

            $fatal(1,
                "[%s] DATA LOSS: %0d pending transactions",
                current_test,
                expected_queue.size());

        if (out_valid !== 1'b0)

            $fatal(1,
                "[%s] Unexpected valid after drain",
                current_test);

    endtask

    task automatic check_counts(
        input int expected_inputs,
        input int expected_outputs
    );

        if (input_count != expected_inputs)

            $fatal(1,
                "[%s] Input count mismatch: Expected=%0d Actual=%0d",
                current_test,
                expected_inputs,
                input_count);

        if (output_count != expected_outputs)

            $fatal(1,
                "[%s] Output count mismatch: Expected=%0d Actual=%0d",
                current_test,
                expected_outputs,
                output_count);

    endtask

    int initial_inputs;
    int initial_outputs;
    int initial_discarded;
    int initial_simultaneous;


    initial begin

        rst_n     = 1'b0;
        in_valid  = 1'b0;
        in_data   = '0;
        out_ready = 1'b0;

        $display("");
        $display("========================================");
        $display("SKID BUFFER DIRECTED VERIFICATION");
        $display("DATA_WIDTH = %0d", DATA_WIDTH);
        $display("CAPACITY   = %0d", BUFFER_CAPACITY);
        $display("========================================");

        start_test("SB-01: Initial reset");

        apply_reset();

        check_occupancy(0);

        pass_test();

        start_test("SB-02: Empty buffer");

        initial_inputs  = input_count;
        initial_outputs = output_count;

        repeat (5)
            drive_cycle(1'b0, '0, 1'b1);

        repeat (5)
            drive_cycle(1'b0, '0, 1'b0);

        check_occupancy(0);

        check_counts(
            initial_inputs,
            initial_outputs
        );

        pass_test();

        start_test("SB-03: Single transaction");

        initial_inputs  = input_count;
        initial_outputs = output_count;

        drive_cycle(
            1'b1,
            DATA_WIDTH'('hA5),
            1'b1
        );

        check_occupancy(1);

        // Input accepted, but no output transfer yet.

        check_counts(
            initial_inputs + 1,
            initial_outputs
        );

        drive_cycle(1'b0, '0, 1'b1);

        // Transaction must emerge on the next rising edge.

        check_occupancy(0);

        check_counts(
            initial_inputs  + 1,
            initial_outputs + 1
        );

        pass_test();

        start_test("SB-04: Continuous traffic");

        initial_inputs  = input_count;
        initial_outputs = output_count;

        for (int i = 0; i < 20; i++) begin

            drive_cycle(
                1'b1,
                DATA_WIDTH'(i),
                1'b1
            );

            check_occupancy(1);

            check_counts(
                initial_inputs + i + 1,
                initial_outputs + i
            );

        end

        drain_buffer();

        check_counts(
            initial_inputs  + 20,
            initial_outputs + 20
        );

        pass_test();

        start_test("SB-05: Sudden backpressure");

        initial_inputs  = input_count;
        initial_outputs = output_count;

        drive_cycle(1'b1, '0, 1'b1);

        check_occupancy(1);

        drive_cycle(1'b1, '1, 1'b0);

        check_occupancy(2);

        check_counts(
            initial_inputs + 2,
            initial_outputs
        );

        drain_buffer();

        check_counts(
            initial_inputs  + 2,
            initial_outputs + 2
        );

        pass_test();

        start_test("SB-06: Full buffer");

        initial_inputs  = input_count;
        initial_outputs = output_count;

        drive_cycle(1'b1, '0, 1'b0);
        drive_cycle(1'b1, '1, 1'b0);

        check_occupancy(2);

        // A third transaction is offered while full.
        // It must remain stable until accepted.

        repeat (5) begin

            drive_cycle(1'b1, '0, 1'b0);

            check_occupancy(2);

        end

        check_counts(
            initial_inputs + 2,
            initial_outputs
        );

        // Release downstream backpressure.
        // First edge: output only.

        drive_cycle(1'b1, '0, 1'b1);

        check_counts(
            initial_inputs  + 2,
            initial_outputs + 1
        );

        check_occupancy(1);

        // Second edge: accept pending input and send output.

        drive_cycle(1'b1, '0, 1'b1);

        check_counts(
            initial_inputs  + 3,
            initial_outputs + 2
        );

        drain_buffer();

        check_counts(
            initial_inputs  + 3,
            initial_outputs + 3
        );

        pass_test();

        start_test("SB-07: Long downstream stall");

        initial_inputs  = input_count;
        initial_outputs = output_count;

        drive_cycle(1'b1, '0, 1'b0);
        drive_cycle(1'b1, '1, 1'b0);

        check_occupancy(2);

        repeat (50) begin

            drive_cycle(1'b0, '0, 1'b0);

            check_occupancy(2);

        end

        check_counts(
            initial_inputs + 2,
            initial_outputs
        );

        drain_buffer();

        check_counts(
            initial_inputs  + 2,
            initial_outputs + 2
        );

        pass_test();

        start_test("SB-08: Full buffer recovery");

        initial_inputs  = input_count;
        initial_outputs = output_count;

        drive_cycle(1'b1, '0, 1'b0);
        drive_cycle(1'b1, '1, 1'b0);

        check_occupancy(2);

        drive_cycle(1'b0, '0, 1'b1);

        check_occupancy(1);

        check_counts(
            initial_inputs  + 2,
            initial_outputs + 1
        );

        drive_cycle(1'b0, '0, 1'b1);

        check_occupancy(0);

        check_counts(
            initial_inputs  + 2,
            initial_outputs + 2
        );

        pass_test();

        start_test("SB-09: Simultaneous push and pop");

        initial_inputs       = input_count;
        initial_outputs      = output_count;
        initial_simultaneous = simultaneous_count;

        drive_cycle(1'b1, '0, 1'b1);

        for (int i = 0; i < 10; i++) begin

            drive_cycle(
                1'b1,
                DATA_WIDTH'(i),
                1'b1
            );

            check_occupancy(1);

        end

        if (simultaneous_count !=
            (initial_simultaneous + 10))

            $fatal(1,
                "[%s] Simultaneous transaction count mismatch",
                current_test);

        drain_buffer();

        check_counts(
            initial_inputs  + 11,
            initial_outputs + 11
        );

        pass_test();

        start_test("SB-10: Intermittent backpressure");

        initial_inputs  = input_count;
        initial_outputs = output_count;

        for (int i = 0; i < 10; i++) begin

            // Accept first transaction.

            drive_cycle(
                1'b1,
                DATA_WIDTH'(2*i),
                1'b1
            );

            // Accept additional transaction during stall.

            drive_cycle(
                1'b1,
                DATA_WIDTH'(2*i + 1),
                1'b0
            );

            check_occupancy(2);

            // Destination remains stalled.

            drive_cycle(1'b0, '0, 1'b0);

            // Destination becomes ready.

            drive_cycle(1'b0, '0, 1'b1);
            drive_cycle(1'b0, '0, 1'b1);

            check_occupancy(0);

        end

        check_counts(
            initial_inputs  + 20,
            initial_outputs + 20
        );

        pass_test();


        start_test("SB-11: Input valid gaps");

        initial_inputs  = input_count;
        initial_outputs = output_count;

        for (int i = 0; i < 10; i++) begin

            send_data(DATA_WIDTH'(i), 1'b1);

            repeat (3)
                drive_cycle(1'b0, '0, 1'b1);

            check_occupancy(0);

        end

        check_counts(
            initial_inputs  + 10,
            initial_outputs + 10
        );

        pass_test();

        start_test("SB-12: Reset during BUSY");

        initial_inputs    = input_count;
        initial_outputs   = output_count;
        initial_discarded = discarded_count;

        drive_cycle(1'b1, '1, 1'b0);

        check_occupancy(1);

        apply_reset();

        check_occupancy(0);

        if (discarded_count != initial_discarded + 1)

            $fatal(1,
                "[%s] Incorrect reset discard count",
                current_test);

        // Ensure old transaction does not reappear.

        drain_buffer();

        check_counts(
            initial_inputs + 1,
            initial_outputs
        );

        // Verify normal operation after reset.

        drive_cycle(1'b1, '0, 1'b1);

        drain_buffer();

        check_counts(
            initial_inputs  + 2,
            initial_outputs + 1
        );

        pass_test();

        start_test("SB-13: Reset during FULL");

        initial_inputs    = input_count;
        initial_outputs   = output_count;
        initial_discarded = discarded_count;

        drive_cycle(1'b1, '0, 1'b0);
        drive_cycle(1'b1, '1, 1'b0);

        check_occupancy(2);

        apply_reset();

        check_occupancy(0);

        if (discarded_count != initial_discarded + 2)

            $fatal(1,
                "[%s] Incorrect reset discard count",
                current_test);

        drain_buffer();

        check_counts(
            initial_inputs + 2,
            initial_outputs
        );

        // Verify normal operation after reset.

        drive_cycle(1'b1, '1, 1'b1);

        drain_buffer();

        check_counts(
            initial_inputs  + 3,
            initial_outputs + 1
        );

        pass_test();

        start_test("SB-14: Complete buffer drain");

        initial_inputs  = input_count;
        initial_outputs = output_count;

        drive_cycle(1'b1, '0, 1'b0);
        drive_cycle(1'b1, '1, 1'b0);

        check_occupancy(2);

        drain_buffer();

        check_occupancy(0);

        repeat (10)
            drive_cycle(1'b0, '0, 1'b1);

        check_counts(
            initial_inputs  + 2,
            initial_outputs + 2
        );

        pass_test();

        start_test("SB-15: Identical payloads");

        initial_inputs  = input_count;
        initial_outputs = output_count;

        for (int i = 0; i < 20; i++) begin

            drive_cycle(
                1'b1,
                '1,
                1'b1
            );

        end

        drain_buffer();

        check_counts(
            initial_inputs  + 20,
            initial_outputs + 20
        );

        pass_test();

        if (expected_queue.size() != 0)

            $fatal(1,
                "Pending transactions remain at end of test");

        if (input_count !=
            (output_count + discarded_count))

            $fatal(1,
                "Final transaction accounting mismatch");

        if (tests_passed != 15)

            $fatal(1,
                "Not all directed tests completed");


        $display("");
        $display("========================================");
        $display("SKID BUFFER VERIFICATION SUMMARY");
        $display("========================================");

        $display("DATA_WIDTH             : %0d",
                 DATA_WIDTH);

        $display("Directed tests passed  : %0d / 15",
                 tests_passed);

        $display("Input transactions     : %0d",
                 input_count);

        $display("Output transactions    : %0d",
                 output_count);

        $display("Discarded during reset : %0d",
                 discarded_count);

        $display("Pending transactions   : %0d",
                 expected_queue.size());

        $display("Simultaneous push/pop  : %0d",
                 simultaneous_count);

        $display("Output stall cycles    : %0d",
                 stall_count);

        $display("Full buffer cycles     : %0d",
                 full_count);

        $display("========================================");

        $display("ALL DIRECTED SKID BUFFER TESTS PASSED");

        $finish;

    end


    initial begin

        #100000;

        $fatal(1,
            "Simulation timeout: possible deadlock");

    end


endmodule