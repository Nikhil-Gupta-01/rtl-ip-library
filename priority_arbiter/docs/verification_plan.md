# Parameterized Priority Encoder - Verification Plan

## 1. Objective

Verify the functionality of the parameterized priority encoder
for REQ_WIDTH = 4 and REQ_WIDTH = 8.

The verification checks:
- Lowest-index request receives highest priority.
- Grant output is one-hot or zero.
- Valid is asserted when at least one request is active.
- Incorrect DUT behavior is detected by the scoreboard.

## 2. Verification Methodology

A self-checking SystemVerilog testbench is used.

The verification environment consists of:
- Test stimulus generation
- Reference model
- Scoreboard
- Design Under Test (DUT)

The reference model calculates the expected grant using:

    expected_grant = req & (~req + 1'b1);
    expected_valid = |req;

The scoreboard compares actual and expected outputs.
Any mismatch is reported using $fatal.

## 3. Test Scenarios

| Test | Configuration | Description |
|------|---------------|-------------|
| Exhaustive | REQ_WIDTH=4 | All 16 input combinations |
| Directed | REQ_WIDTH=8 | Zero, all-one, one-hot and multi-hot |
| Randomized | REQ_WIDTH=8 | 256 random input vectors |
| Fault Injection | REQ_WIDTH=4/8 | Verify scoreboard detects incorrect RTL |

Total checks in the passing regression:
- 4-bit exhaustive: 16
- 8-bit directed: 12
- 8-bit randomized: 256
- Total: 284

## 4. Test Execution

Run from the priority-encoder directory.

Correct RTL simulation:

    make sim DESIGN=priority_encoder

Intentional fault simulation:

    make sim DESIGN=priority_encoder FAULT=1

The correct RTL must pass all tests.
The intentionally faulty RTL must trigger a scoreboard failure.

## 5. Verification Results

| Test | Result |
|------|--------|
| 4-bit exhaustive | PASS |
| 8-bit directed and randomized | PASS |
| Reference model comparison | PASS |
| Intentional fault detection | PASS |

Observed fault detection:

    INPUT REQ      = 11111111
    EXPECTED GRANT = 00000001
    ACTUAL GRANT   = 10000000
    EXPECTED VALID = 1
    ACTUAL VALID   = 1

The scoreboard successfully detected the mismatch
and terminated the faulty simulation.

## 6. Verification Evidence

Simulation reports:
- reports/simulation/priority_encoder.log
- reports/simulation/priority_encoder_fault.log

Waveform evidence:
- waves/priority_encoder.vcd
- waves/priority_encoder.gtkw

## 7. Conclusion

The priority encoder passed the 4-bit exhaustive and
8-bit directed/randomized verification tests.

Intentional fault injection confirmed that the
scoreboard detects incorrect DUT behavior.


