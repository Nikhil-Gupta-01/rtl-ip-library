# Parameterized Synchronous FIFO — Microarchitecture

## 1. Architecture Overview

The synchronous FIFO is a single-clock, parameterized
memory-based buffer.

It follows a first-in-first-out data ordering policy.

The design uses:

- FIFO memory array
- Extended write pointer
- Extended read pointer
- Full and empty detection
- Pointer-derived occupancy
- Read/write acceptance logic
- Registered data output
- Registered read-valid output

The RTL shall follow docs/specification.md.

## 2. Parameters

The design uses:

    DATA_WIDTH = 8
    FIFO_DEPTH = 16

These are default values, not fixed design constants.

Derived values:

    ADDR_WIDTH = $clog2(FIFO_DEPTH)
    PTR_WIDTH  = ADDR_WIDTH + 1

Legal configurations:

    DATA_WIDTH >= 1
    FIFO_DEPTH >= 2
    FIFO_DEPTH must be a power of two

No fixed pointer or memory address widths are used.

## 3. FIFO Memory

Memory is organized as:

    logic [DATA_WIDTH-1:0] memory [0:FIFO_DEPTH-1];

The write pointer selects the write address.

    write_address = wr_ptr[ADDR_WIDTH-1:0]

The read pointer selects the read address.

    read_address = rd_ptr[ADDR_WIDTH-1:0]

Memory is updated only when a write is accepted.

Memory is not reset. Pointer reset invalidates its
previously stored contents.

## 4. Extended Pointers

Both pointers have PTR_WIDTH bits.

    logic [PTR_WIDTH-1:0] wr_ptr;
    logic [PTR_WIDTH-1:0] rd_ptr;

The lower ADDR_WIDTH bits select a memory entry.

The most significant bit is the wrap bit.

For FIFO_DEPTH = 16:

    ADDR_WIDTH = 4
    PTR_WIDTH  = 5

    Pointer [4]   = wrap bit
    Pointer [3:0] = memory address

An accepted write increments wr_ptr.

An accepted read increments rd_ptr.

Because FIFO_DEPTH is a power of two, fixed-width
binary arithmetic provides automatic wraparound.

## 5. Empty Detection

Requirement: FIFO-REQ-011

The FIFO is empty when both extended pointers match.

    empty = (wr_ptr == rd_ptr)

When empty:

- Reads are rejected.
- Write operations may be accepted.
- Occupancy equals zero.

## 6. Full Detection

Requirement: FIFO-REQ-012

The FIFO is full when:

1. Lower pointer address bits match.
2. Pointer wrap bits differ.

    full =
        (wr_ptr[PTR_WIDTH-1] != rd_ptr[PTR_WIDTH-1])
        &&
        (wr_ptr[ADDR_WIDTH-1:0] ==
         rd_ptr[ADDR_WIDTH-1:0])

When full:

- Writes are rejected.
- Read operations may be accepted.
- Occupancy equals FIFO_DEPTH.

## 7. Occupancy Calculation

Requirement: FIFO-REQ-013

Occupancy is derived from extended pointers.

    occupancy = wr_ptr - rd_ptr

The result uses PTR_WIDTH-bit unsigned arithmetic.

For FIFO_DEPTH = 16, the subtraction wraps modulo 32.

For valid FIFO operation:

    0 <= occupancy <= FIFO_DEPTH

No separate occupancy counter register is required.

## 8. Operation Acceptance

A write is accepted when:

    wr_accept = wr_en && !full

A read is accepted when:

    rd_accept = rd_en && !empty

These signals determine whether memory, pointers,
data_out, and rd_valid update.

Acceptance is determined using the FIFO state
immediately before the active clock edge.

## 9. Write Operation

Requirement: FIFO-REQ-004

On an accepted write:

    memory[wr_ptr[ADDR_WIDTH-1:0]] <= data_in;

    wr_ptr <= wr_ptr + 1'b1;

When a write is rejected, memory and wr_ptr
remain unchanged.

## 10. Read Operation

Requirement: FIFO-REQ-006

On an accepted read:

    data_out <= memory[rd_ptr[ADDR_WIDTH-1:0]];

    rd_ptr <= rd_ptr + 1'b1;

    rd_valid <= 1'b1;

When a read is not accepted:

    rd_valid <= 1'b0;

    data_out retains its previous value.

The data output is registered.

The read result becomes available after the
rising clock edge that accepts the read.

No combinational read-data bypass is supported.

## 11. Simultaneous Read and Write

Requirement: FIFO-REQ-008

When the FIFO is neither full nor empty and both
write and read requests are asserted:

- wr_accept = 1
- rd_accept = 1
- Write and read occur on the same rising edge
- Both pointers increment
- Occupancy remains unchanged

The write and read addresses are distinct for
legal simultaneous operations in a nonempty,
nonfull FIFO.

### Full FIFO

Requirement: FIFO-REQ-009

When full and both requests are asserted:

- Read is accepted
- Write is rejected
- Only rd_ptr increments
- Occupancy decreases by one

### Empty FIFO

Requirement: FIFO-REQ-010

When empty and both requests are asserted:

- Write is accepted
- Read is rejected
- Only wr_ptr increments
- Occupancy increases by one

No simultaneous-operation bypass or full replacement
optimization is implemented.

## 12. Reset

Requirement: FIFO-REQ-003

Reset is active-low and synchronous.

When rst_n is low at a rising clock edge:

    wr_ptr   <= '0;
    rd_ptr   <= '0;
    data_out <= '0;
    rd_valid <= 1'b0;

Write and read requests are ignored during reset.

Full, empty, and occupancy are derived from the
reset pointer values.

Expected reset state:

    empty     = 1
    full      = 0
    occupancy = 0

The memory array is not reset.

## 13. Control-State Table

| Write accepted | Read accepted | wr_ptr | rd_ptr | Occupancy |
|----------------|---------------|--------|--------|-----------|
| 0              | 0             | Hold   | Hold   | Hold      |
| 1              | 0             | +1     | Hold   | +1        |
| 0              | 1             | Hold   | +1     | -1        |
| 1              | 1             | +1     | +1     | Hold      |

## 14. Timing Model

All state updates occur on the rising edge of clk.

The FIFO uses nonblocking assignments for
sequential logic.

Read and write acceptance is based on the
pre-edge values of full and empty.

The registered data_out changes after a
successful read edge.

rd_valid indicates whether the latest rising
edge accepted a read.

## 15. Implementation Notes

- Use synthesizable SystemVerilog.
- Use always_ff for sequential logic.
- Use combinational assignments for status signals.
- Derive all widths from parameters.
- Support power-of-two FIFO depths only.
- Do not infer unintended latches.
- Do not use a separate registered occupancy counter.
- Prevent writes when full.
- Prevent reads when empty.
- Preserve FIFO data ordering.
- Reject unsupported parameter configurations.

## 16. Verification Traceability

Verification will cover:

FIFO-REQ-001: DATA_WIDTH parameter validity
FIFO-REQ-002: FIFO_DEPTH parameter validity
FIFO-REQ-003: Synchronous reset behavior
FIFO-REQ-004: Accepted write operation
FIFO-REQ-005: Write rejection when full
FIFO-REQ-006: Accepted read operation
FIFO-REQ-007: Read rejection when empty
FIFO-REQ-008: Simultaneous read/write operation
FIFO-REQ-009: Simultaneous requests while full
FIFO-REQ-010: Simultaneous requests while empty
FIFO-REQ-011: Empty detection
FIFO-REQ-012: Full detection
FIFO-REQ-013: Occupancy calculation
FIFO-REQ-014: Registered output timing
FIFO-REQ-015: Pointer wraparound

Each requirement shall be mapped to one or more
self-checking verification scenarios.
