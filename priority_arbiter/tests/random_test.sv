
`timescale 1ns/1ps
`default_nettype none

module random_test (
    output logic done
);

    localparam int REQ_WIDTH = 8;
    localparam int NUM_RANDOM_TESTS = 256;
    localparam int NUM_DIRECTED_TESTS = REQ_WIDTH + 4;

    logic [REQ_WIDTH-1:0] random_req;

    // Reusable checker for 8-bit configuration
    priority_arbiter_checker #(
        .REQ_WIDTH(REQ_WIDTH)
    ) u_checker();

    initial begin

        done = 1'b0;

        $display("================================");
        $display("Starting 8-bit Verification");
        $display("================================");

        // Test 1: No active requests
        u_checker.check_request('0);

        // Test 2: All requests active
        u_checker.check_request('1);

        // Test 3: Each request individually
        for (int i = 0; i < REQ_WIDTH; i++) begin
            u_checker.check_request(REQ_WIDTH'(1 << i));
        end

        // Test 4: Selected multi-hot requests
        u_checker.check_request(8'b1010_1010);
        u_checker.check_request(8'b1100_0000);

        // Test 5: Randomized request patterns
        for (int i = 0; i < NUM_RANDOM_TESTS; i++) begin

            random_req = REQ_WIDTH'($urandom);

            u_checker.check_request(random_req);

        end

        // Confirm the number of checked vectors
        if (u_checker.test_count !=
            (NUM_DIRECTED_TESTS + NUM_RANDOM_TESTS)) begin
            $fatal(1, "8-bit test count mismatch");
        end

        $display("================================");
        $display("PASS: 8-bit Verification");
        $display("Directed vectors: %0d",
                 NUM_DIRECTED_TESTS);
        $display("Random vectors: %0d",
                 NUM_RANDOM_TESTS);
        $display("Total vectors: %0d",
                 u_checker.test_count);
        $display("================================");

        done = 1'b1;

    end

endmodule

`default_nettype wire
