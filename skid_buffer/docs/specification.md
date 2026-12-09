# Skid Buffer — Functional Specification

## Purpose and scope

The skid buffer decouples a synchronous ready/valid source from a destination that can apply backpressure. It stores up to two data beats, preserves their order and prevents a stalled output from being overwritten. The design is a registered, single-clock buffer, not an asynchronous FIFO or a combinational bypass buffer.

## Interface

| Signal | Direction | Width | Description |
|---|---|---|---|
| `clk` | Input | 1 | Rising-edge sampling clock |
| `rst_n` | Input | 1 | Active-low asynchronous reset |
| `in_valid` | Input | 1 | Source presents a valid beat |
| `in_ready` | Output | 1 | Buffer can accept a beat |
| `in_data` | Input | DATA_WIDTH | Source payload |
| `out_valid` | Output | 1 | Buffer presents a valid beat |
| `out_ready` | Input | 1 | Destination can accept a beat |
| `out_data` | Output | DATA_WIDTH | Oldest pending payload |

`DATA_WIDTH` defaults to 8 and must be a positive integer. Storage capacity is fixed at two beats, independent of width. Invalid-parameter rejection is not claimed; the current RTL does not contain an explicit parameter guard.

## Ready/valid contract

A transfer occurs only at a rising edge with both valid and ready asserted while reset is inactive. Define `push = in_valid && in_ready` and `pop = out_valid && out_ready`. A source must not wait for ready before presenting an available valid beat; once valid is asserted, it must hold valid and data stable until acceptance or reset. The buffer applies the same obligation at its output. Data is not meaningful when its corresponding valid is low. Ready may change independently of valid.

The destination may stall for an arbitrary number of cycles. No new beat is accepted when the buffer is full. Accepted beats are delivered exactly once and in order unless reset discards pending beats. A simultaneous push and pop is allowed when occupancy is one.

## Occupancy and observable behavior

| Occupancy before edge | State | in_ready | out_valid | Allowed transfers |
|---:|---|---:|---:|---|
| 0 | EMPTY | 1 | 0 | Push only or idle |
| 1 | BUSY | 1 | 1 | Push, pop, both or idle |
| 2 | FULL | 0 | 1 | Pop only or idle |

The table assumes `rst_n=1`. During reset both handshake outputs are low, state becomes EMPTY and both payload registers are cleared asynchronously. Pending beats are discarded. Reset assertion and release are not data transactions; the system must ensure safe reset deassertion relative to the clock.

## Performance contract

An accepted beat entering an empty buffer becomes visible after that rising edge and can be consumed at the following rising edge: minimum transfer-to-transfer latency is one clock cycle. Sustained throughput is one beat per cycle when the source and destination are continuously active after initial fill. When FULL, a pop frees capacity for the next cycle; the buffer does not accept a replacement beat at that same edge. There is no combinational data bypass or downstream-ready to upstream-ready path.

## Acceptance requirements

| ID | Requirement |
|---|---|
| RV-01 | Transfers occur only on valid/ready handshakes. |
| RV-02 | Output valid and payload remain stable under stall. |
| RV-03 | Input backpressure reflects capacity. |
| RV-04 | No loss, duplication or reordering during normal operation. |
| RV-05 | Reset empties the buffer and disables handshakes. |
| RV-06 | Simultaneous transfer in BUSY sustains one beat per clock. |
| RV-07 | Width is parameterized without changing capacity or protocol. |

See [architecture](architecture.md), [integration](integration.md) and [verification plan](verification_plan.md) for implementation and validation details.
