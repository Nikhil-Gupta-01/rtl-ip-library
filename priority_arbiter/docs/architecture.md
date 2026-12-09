# Parameterized Priority Encoder - Architecture

## 1. Overview

The Priority Encoder is a parameterized combinational RTL module
implemented in SystemVerilog.

It accepts multiple active-high requests and selects one request
according to a fixed-priority scheme.

The lowest-index active request always has the highest priority.

The design supports the following configurations:

- REQ_WIDTH = 4 (default)
- REQ_WIDTH = 8

The module does not require a clock or reset.

## 2. Block Diagram

                    +---------------------------+
                    |                           |
    req[N-1:0] ---->|   PRIORITY SELECTION      |----> grant[N-1:0]
                    |                           |
                    |   Lowest index wins       |
                    |                           |
                    +---------------------------+
                               |
                               |
                               v
                       +---------------+
                       | Valid Logic   |
                       |   OR of req   |
                       +---------------+
                               |
                               v
                             valid

Note: N = REQ_WIDTH.

The priority-selection logic generates the grant vector.
The valid signal is generated using reduction OR of the
request vector.

## 3. Module Interface

Module Name: priority_encoder

Parameter:
    REQ_WIDTH = 4

Inputs:
    req[REQ_WIDTH-1:0]

Outputs:
    grant[REQ_WIDTH-1:0]
    valid

## 4. Priority Scheme

The design follows fixed priority.

For REQ_WIDTH = 4:

    req[0] > req[1] > req[2] > req[3]

Here, '>' means higher priority.

If req[0] is asserted, request 0 wins regardless of
the other request bits.

If req[0] is zero and req[1] is asserted, request 1 wins.

This continues until the lowest-index active request
is identified.

## 5. Internal RTL Architecture

The implementation uses an always_comb block and a for loop.

The algorithm is:

1. Initialize the grant vector to zero.
2. Examine request bits starting from index 0.
3. If the current request is asserted and no grant has
   been issued, assert the corresponding grant bit.
4. Continue evaluating the remaining request bits.
5. Generate valid using reduction OR of all requests.

RTL logic:

    always_comb begin
        grant = '0;

        for (int i = 0; i < REQ_WIDTH; i = i + 1) begin
            if (req[i] && (grant == '0))
                grant[i] = 1'b1;
        end
    end

    assign valid = |req;

The for loop is synthesizable.

During elaboration, the loop bounds are determined using
the REQ_WIDTH parameter.

The circuit is combinational and does not execute the
loop over multiple clock cycles.

## 6. Functional Example

Configuration: REQ_WIDTH = 4

Input:

    req = 4'b1010

Active requests:

    req[1] = 1
    req[3] = 1

Since request 1 has higher priority than request 3,
request 1 is selected.

Output:

    grant = 4'b0010
    valid = 1'b1

Another example:

    req   = 4'b1111
    grant = 4'b0001
    valid = 1'b1

When no requests are active:

    req   = 4'b0000
    grant = 4'b0000
    valid = 1'b0

## 7. Output Properties

One-Hot-or-Zero:

The grant vector shall contain at most one asserted bit.

Valid:

    valid = |req

The valid signal is zero only when all request bits are zero.

Grant Selection:

The grant corresponds to the lowest-index asserted
request bit.

## 8. Parameterization

The same RTL module supports different request widths.

For REQ_WIDTH = 4:

    req[3:0]
    grant[3:0]

For REQ_WIDTH = 8:

    req[7:0]
    grant[7:0]

No changes to the priority-selection algorithm are required.

## 9. Design Characteristics

Design Type:
    Combinational

Priority Type:
    Fixed priority

Highest Priority:
    Request 0

Clock:
    Not required

Reset:
    Not required

State Elements:
    None

Output Encoding:
    One-hot-or-zero

## 10. Limitations

- The design does not provide round-robin arbitration.
- It does not guarantee fairness between requesters.
- A continuously asserted high-priority request can
  prevent lower-priority requests from receiving grants.
- Functional verification assumes binary request values.
- No request buffering or handshake is implemented.

## 11. Verification Requirements

The implementation must be verified for:

- REQ_WIDTH = 4
- REQ_WIDTH = 8
- Zero request
- Every individual one-hot request
- All multi-hot request patterns
- One-hot-or-zero grant output
- Correct valid generation
- Lowest-index priority selection

The verification methodology is documented separately
in docs/verification_plan.md.

