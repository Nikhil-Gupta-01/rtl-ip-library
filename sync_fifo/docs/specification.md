# Parameterized Synchronous FIFO — Specification

## 1. Overview

The synchronous FIFO is a single-clock, first-in-first-out
data buffer implemented in synthesizable SystemVerilog.

It uses extended binary read and write pointers to track
memory locations and distinguish full and empty states.

## 2. Design Parameters

| Parameter  | Default            | Description                   |
|------------|--------------------|-------------------------------|
| DATA_WIDTH | 8                  | Width of one stored data word |
| FIFO_DEPTH | 16                 | Number of memory entries      |
| ADDR_WIDTH | $clog2(FIFO-DEPTH) | Memory address width          | 
| PTR_WIDTH  | ADDR-WIDTH+1       | Extended pointer width        |

### Parameter Restrictions

FIFO-REQ-001:
DATA_WIDTH must be greater than or equal to 1.

FIFO-REQ-002:
FIFO_DEPTH must be a power of two and greater than
or equal to 2.

Illegal parameter configurations shall be rejected
during simulation/elaboration checks.

## 3. Interface

| Port      | Direction | Width      | Description                  |
|-----------|-----------|------------|------------------------------|
| clk       | Input     | 1          | Rising-edge clock            |
| rst_n     | Input     | 1          | Active-low synchronous reset |
| wr_en     | Input     | 1          | Write request                |
| rd_en     | Input     | 1          | Read request                 |
| data_in   | Input     | DATA-WIDTH | Input data                   |
| data_out  | Output    | DATA-WIDTH | Registered read data         |
| full      | Output    | 1          | FIFO is full                 |
| empty     | Output    | 1          | FIFO is empty                |
| occupancy | Output    | PTR_WIDTH  | Stored entry count           |
| rd_valid  | Output    | 1          | Successful read indication   |

## 4. Internal Architecture

The FIFO contains:

- Memory array of FIFO_DEPTH entries.
- Extended write pointer.
- Extended read pointer.
- Full and empty detection logic.
- Pointer-derived occupancy logic.
- Registered data output.
- Registered read-valid output.

The lower ADDR_WIDTH pointer bits select the memory address.

The upper pointer bit tracks wraparound.

## 5. Reset Behavior

FIFO-REQ-003:

Reset is active-low and synchronous.

When rst_n is low at a rising clock edge:

- Read pointer becomes zero.
- Write pointer becomes zero.
- data_out becomes zero.
- rd_valid becomes zero.
- FIFO becomes empty.
- FIFO becomes not full.
- Occupancy becomes zero.

Memory contents are not reset.

Stored data is considered invalid after reset because
the FIFO pointers are reset.

## 6. Write Operation

FIFO-REQ-004:

A write is accepted when:

    wr_accept = wr_en && !full

On an accepted write:

- data_in is stored at memory[wr_ptr address].
- wr_ptr increments by one.

FIFO-REQ-005:

A write requested while full is rejected.

A rejected write must not modify memory or wr_ptr.

## 7. Read Operation

FIFO-REQ-006:

A read is accepted when:

    rd_accept = rd_en && !empty

On an accepted read:

- data_out captures memory[rd_ptr address].
- rd_ptr increments by one.
- rd_valid becomes one.

FIFO-REQ-007:

A read requested while empty is rejected.

On a rejected read:

- rd_ptr remains unchanged.
- data_out retains its previous value.
- rd_valid becomes zero.

## 8. Simultaneous Read and Write

FIFO-REQ-008:

If the FIFO is neither full nor empty and both
wr_en and rd_en are asserted:

- Both operations are accepted.
- Both pointers increment.
- Occupancy remains unchanged.
- The FIFO preserves first-in-first-out ordering.

FIFO-REQ-009:

If the FIFO is full and both requests are asserted:

- Read is accepted.
- Write is rejected.
- Occupancy decreases by one.

FIFO-REQ-010:

If the FIFO is empty and both requests are asserted:

- Write is accepted.
- Read is rejected.
- Occupancy increases by one.

No fall-through or bypass operation is supported.

## 9. Full and Empty Conditions

FIFO-REQ-011:

The FIFO is empty when the extended pointers match.

    empty = (wr_ptr == rd_ptr)

FIFO-REQ-012:

The FIFO is full when the lower address bits match
and the wrap bits differ.

    full =
        (wr_ptr[PTR_WIDTH-1] != rd_ptr[PTR_WIDTH-1])
        &&
        (wr_ptr[ADDR_WIDTH-1:0] == rd_ptr[ADDR_WIDTH-1:0])

## 10. Occupancy

FIFO-REQ-013:

Occupancy is calculated from extended pointer subtraction:

    occupancy = wr_ptr - rd_ptr

For FIFO_DEPTH = 16, PTR_WIDTH = 5.

The subtraction is interpreted modulo 32.

For every legal FIFO state:

    0 <= occupancy <= FIFO_DEPTH

No separate occupancy counter register is required.

## 11. Read Data Timing

FIFO-REQ-014:

data_out is registered.

When a read is accepted at a rising clock edge,
data_out updates immediately after that edge
according to nonblocking assignment semantics.

When no read is accepted, data_out retains its value.

rd_valid indicates whether the latest clock edge
accepted a read.

## 12. Pointer Wraparound

FIFO-REQ-015:

Pointers increment using fixed-width binary arithmetic.

For a power-of-two FIFO_DEPTH, the address bits wrap
naturally after FIFO_DEPTH increments.

The complete extended pointer wraps after
2 * FIFO_DEPTH increments.

## 13. Verification Requirements

The verification environment shall cover:

- Reset and reset during activity.
- First write and first read.
- FIFO fill and drain.
- Full and empty boundaries.
- Overflow and underflow attempts.
- Simultaneous read/write.
- Pointer wraparound.
- Data ordering.
- Occupancy correctness.
- Registered output and rd_valid behavior.
- At least three legal parameter configurations.
- Illegal parameter configurations.

Each requirement shall be mapped to one or more
self-checking verification scenarios.

## 14. Implementation Constraints

- Synthesizable SystemVerilog.
- One positive-edge clock.
- No unintended latches.
- No separate occupancy counter register.
- All parameter-derived widths computed automatically.
- FIFO_DEPTH must be a power of two.
- No asynchronous read-data bypass.
