`timescale 1ns/1ps
`default_nettype none


module priority_arbiter #(
    parameter integer REQ_WIDTH = 4
)
(
    input logic [REQ_WIDTH-1:0] REQ,
    output logic [REQ_WIDTH-1:0] Grant,
    output logic valid
);
integer i;

always_comb begin
    Grant = 0;
    for (i = 0; i<REQ_WIDTH; i = i + 1) begin
        if(REQ[i] && (Grant == 0)) begin
            Grant[i] = 1'b1;
        end

    end
end

assign valid = |REQ;

endmodule

`default_nettype wire
