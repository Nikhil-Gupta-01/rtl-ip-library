`timescale 1ns/1ps
`default_nettype none


module priority_arbiter_checker #(
    parameter int REQ_WIDTH = 4
);
    // DUT Signals
    logic [REQ_WIDTH-1:0] REQ;
    logic [REQ_WIDTH-1:0] Grant;
    logic                 valid;

    integer test_count = 0;

    // Reference model outputs
    logic [REQ_WIDTH-1:0] expected_grant;
    logic                 expected_valid;

    priority_arbiter #(
        .REQ_WIDTH(REQ_WIDTH)
    ) dut (
        .REQ(REQ),
        .Grant(Grant),
        .valid(valid)
    );

    // Reference Model
    function automatic logic [REQ_WIDTH-1:0] predict_grant(
        input logic [REQ_WIDTH-1:0] request
    );
        predict_grant = request & (~request + 1'b1);
    endfunction

    task automatic check_request (
        input logic [REQ_WIDTH-1:0] req_in
    );

    logic [REQ_WIDTH-1:0] expected_grant;
    logic expected_valid;

        begin
            REQ = req_in;


            expected_grant = predict_grant(req_in);
            expected_valid = |req_in;

            #1;

            if ((Grant !== expected_grant) ||
                (valid !== expected_valid)) begin

                $display("================================");
                $display("SCOREBOARD FAILURE");
                $display("WIDTH          = %0d", REQ_WIDTH);
                $display("INPUT REQ      = %b", req_in);
                $display("EXPECTED GRANT = %b", expected_grant);
                $display("ACTUAL GRANT   = %b", Grant);
                $display("EXPECTED VALID = %b", expected_valid);
                $display("ACTUAL VALID   = %b", valid);
                $display("================================");

                $fatal(1, "Priority encoder mismatch");
            end

            test_count = test_count + 1;
        end

    endtask

endmodule


`default_nettype wire
