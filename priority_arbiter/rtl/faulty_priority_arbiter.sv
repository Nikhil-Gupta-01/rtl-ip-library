`timescale 1ns/1ps
`default_nettype none


module priority_arbiter #(
    parameter int REQ_WIDTH = 4
)(
    input  logic [REQ_WIDTH-1:0] REQ,
    output logic [REQ_WIDTH-1:0] Grant,
    output logic                 valid
);

    always_comb begin
        Grant = '0;

        for (int i = 0; i < REQ_WIDTH; i++) begin
            if (REQ[i]) begin
                Grant = REQ_WIDTH'(0);
                Grant[i] = 1'b1;
            end
        end
    end

    assign valid = |REQ;

endmodule


`default_nettype wire
