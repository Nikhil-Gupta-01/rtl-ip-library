`timescale 1ns/1ps
`default_nettype none

module skid_buffer#(
     parameter integer DATA_WIDTH = 8
)(
    input  logic                  clk,
    input  logic                  rst_n,

    // Input interface
    input  logic                  in_valid,
    output logic                  in_ready,
    input  logic [DATA_WIDTH-1:0] in_data,

    // Output interface
    output logic                  out_valid,
    input  logic                  out_ready,
    output logic [DATA_WIDTH-1:0] out_data
);

    logic [DATA_WIDTH-1:0] output_reg;
    logic [DATA_WIDTH-1:0] skid_reg;

    logic push;
    logic pop;

    typedef enum logic [1:0]{
        EMPTY = 2'b00,
        BUSY = 2'b01,
        FULL = 2'b10
    } state_t;

    state_t current_state;
    state_t next_state;

    assign in_ready = rst_n && (current_state != FULL);
    assign out_valid = rst_n && (current_state != EMPTY);
    assign out_data = output_reg;
    assign push = in_ready && in_valid;
    assign pop = out_ready && out_valid;


    always_ff @(posedge clk or negedge rst_n) begin

        if (!rst_n)
            current_state <= EMPTY;
        else
            current_state <= next_state;

    end

    always_comb begin

        next_state = current_state;

        case (current_state)

            EMPTY: begin

                if (push)
                    next_state = BUSY;

            end


            BUSY: begin

                case ({push, pop})

                    2'b00: next_state = BUSY;

                    2'b01: next_state = EMPTY;

                    2'b10: next_state = FULL;

                    2'b11: next_state = BUSY;

                    default: next_state = BUSY;

                endcase

            end


            FULL: begin

                if (pop)
                    next_state = BUSY;

            end


            default: begin

                next_state = EMPTY;

            end

        endcase

    end

    always_ff @(posedge clk  or negedge rst_n) begin

        if (!rst_n) begin
             output_reg <= '0;
             skid_reg <= '0;
        end

        else begin

        case (current_state)

                EMPTY: begin

                    if (push)
                        output_reg <= in_data;

                end


                BUSY: begin

                    case ({push, pop})

                        2'b10: begin

                            skid_reg <= in_data;

                            `ifdef FAULT_DATA_HOLD
                                output_reg <= in_data;
                            `endif

                        end


                        2'b11: begin

                            output_reg <= in_data;

                        end


                        default: begin

                            // Retain existing register values.

                        end

                    endcase

                end


                FULL: begin

                    if (pop)
                        output_reg <= skid_reg;

                end


                default: begin

                    // Retain existing register values.

                end

            endcase

           end

    end

endmodule

`default_nettype wire
