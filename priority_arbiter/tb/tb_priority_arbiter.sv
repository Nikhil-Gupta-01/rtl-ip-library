
`timescale 1ns/1ps
`default_nettype none

module tb_priority_arbiter;

    logic done_exhaustive;
    logic done_random;

    string vcd_file;

    // 4-bit exhaustive test
    exhaustive_test u_exhaustive (
        .done(done_exhaustive)
    );

    // 8-bit randomized test
    random_test u_random (
        .done(done_random)
    );

    // Waveform generation
    initial begin
        if (!$value$plusargs("VCD=%s", vcd_file))
            vcd_file = "priority_arbiter.vcd";

        $dumpfile(vcd_file);
        $dumpvars(0, tb_priority_arbiter);
    end

    // Main test controller
    initial begin

        wait(done_exhaustive && done_random);

        $display("================================");
        $display("PRIORITY ENCODER REGRESSION PASS");
        $display("4-bit Exhaustive Test : PASS");
        $display("8-bit Randomized Test : PASS");
        $display("================================");

        $finish;

    end

endmodule

`default_nettype wire
