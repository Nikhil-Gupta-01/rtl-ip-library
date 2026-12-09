`timescale 1ns/1ps
`default_nettype none


module sync_fifo #(
    parameter integer DATA_WIDTH = 8,
    parameter integer FIFO_DEPTH = 16
)(
    input  logic                         clk,
    input  logic                         rst_n,

    input  logic                         wr_en,
    input  logic                         rd_en,
    input  logic [DATA_WIDTH-1:0]        data_in,

    output logic [DATA_WIDTH-1:0]        data_out,
    output logic                         full,
    output logic                         empty,
    output logic                         rd_valid,
    output logic [$clog2(FIFO_DEPTH):0]  occupancy
);

    localparam integer ADDR_WIDTH = (FIFO_DEPTH >= 2) ? $clog2(FIFO_DEPTH) : 1;
    localparam integer PTR_WIDTH  = ADDR_WIDTH + 1;

    logic [DATA_WIDTH-1:0] memory [0:FIFO_DEPTH-1];

    logic [PTR_WIDTH-1:0] wr_ptr;
    logic [PTR_WIDTH-1:0] rd_ptr;

    logic wr_accept;
    logic rd_accept;


    assign empty = (wr_ptr == rd_ptr);

    assign full =
        (wr_ptr[PTR_WIDTH-1] != rd_ptr[PTR_WIDTH-1]) &&
        (wr_ptr[ADDR_WIDTH-1:0] == rd_ptr[ADDR_WIDTH-1:0]);

    assign occupancy = wr_ptr - rd_ptr;

    assign wr_accept = wr_en && !full;
    assign rd_accept = rd_en && !empty;


    always_ff @(posedge clk) begin
        if (!rst_n) begin
            wr_ptr <= '0;
        end
        else if (wr_accept) begin
            memory[wr_ptr[ADDR_WIDTH-1:0]] <= data_in;
            wr_ptr <= wr_ptr + 1'b1;
        end
    end


    always_ff @(posedge clk) begin
        if (!rst_n) begin
            rd_ptr   <= '0;
            data_out <= '0;
            rd_valid <= 1'b0;
        end
        else begin
            rd_valid <= rd_accept;

            if (rd_accept) begin
                data_out <= memory[rd_ptr[ADDR_WIDTH-1:0]];
                rd_ptr   <= rd_ptr + 1'b1;
            end
        end
    end


    `ifndef SYNTHESIS
        initial begin
            if (DATA_WIDTH < 1) begin
                $fatal(1, "DATA_WIDTH must be >= 1");
            end

            if (FIFO_DEPTH < 2 ||
                (FIFO_DEPTH & (FIFO_DEPTH - 1)) != 0) begin
                $fatal(1,
                    "FIFO_DEPTH must be a power of 2 and >= 2");
            end
        end
    `endif


endmodule


`default_nettype wire
