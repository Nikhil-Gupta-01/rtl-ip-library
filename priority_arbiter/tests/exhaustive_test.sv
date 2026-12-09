
`timescale 1ns/1ps
`default_nettype none

module exhaustive_test (
    output logic done
);

    localparam int REQ_WIDTH = 4;
    localparam int TOTAL_VECTORS = (1 << REQ_WIDTH);

    // Instantiate the reusable checker
    priority_arbiter_checker #(
        .REQ_WIDTH(REQ_WIDTH)
    ) u_checker();

    // Exhaustive test sequence
    initial begin

        done = 1'b0;

        $display("================================");
        $display("Starting 4-bit Exhaustive Test");
        $display("================================");

        for (int i = 0; i < TOTAL_VECTORS; i = i + 1) begin

            u_checker.check_request(REQ_WIDTH'(i));

        end

        if (u_checker.test_count != TOTAL_VECTORS) begin
            $fatal(1, "Incomplete exhaustive testing");
        end

        $display("================================");
        $display("PASS: 4-bit Exhaustive Test");
        $display("Total vectors checked: %0d",u_checker.test_count);
        $display("================================");

        done = 1'b1;

    end

endmodule

`default_nettype wire
