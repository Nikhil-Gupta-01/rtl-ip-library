# Skid Buffer — Microarchitecture

## Design overview

The RTL module `skid_buffer` implements a two-entry, fully registered ready/valid buffer. The architecture separates occupancy control from payload storage. The output register holds the oldest beat and the skid register holds the second beat when backpressure prevents immediate delivery.

```mermaid
flowchart LR
    I[in_data] --> M[Output register input mux]
    I --> S[skid_reg]
    S --> M
    M --> O[output_reg]
    O --> D[out_data]
    V[in_valid] --> C[FSM and handshake control]
    R[out_ready] --> C
    C --> IR[in_ready]
    C --> OV[out_valid]
    C -->|write enable| S
    C -->|select and enable| M
```

## Storage and control

| Element | Function |
|---|---|
| `output_reg[DATA_WIDTH-1:0]` | Stores the oldest pending beat |
| `skid_reg[DATA_WIDTH-1:0]` | Stores the second pending beat |
| `current_state` | Registered occupancy state |
| `next_state` | Combinational next-state calculation |
| `push`, `pop` | Accepted input and output handshake indicators |

Both payload registers and the FSM have active-low asynchronous reset. The state type is a two-bit SystemVerilog enum with EMPTY=`00`, BUSY=`01`, FULL=`10`. Synthesis may recode the FSM. Logical storage is two payload words plus state; mapped cell count and area depend on synthesis and physical implementation.

```systemverilog
assign in_ready  = rst_n && (current_state != FULL);
assign out_valid = rst_n && (current_state != EMPTY);
assign out_data  = output_reg;
assign push      = in_ready && in_valid;
assign pop       = out_ready && out_valid;
```

## State machine

```mermaid
stateDiagram-v2
    [*] --> EMPTY
    EMPTY --> EMPTY: no push
    EMPTY --> BUSY: push
    BUSY --> EMPTY: pop only
    BUSY --> BUSY: idle or push and pop
    BUSY --> FULL: push only
    FULL --> FULL: no pop
    FULL --> BUSY: pop
```

Reset returns any state to EMPTY. The combinational next-state block defaults to the current state and returns an illegal state to EMPTY; this default is not a claim of complete fault tolerance.

| Current state | push | pop | Next state | Payload action |
|---|---:|---:|---|---|
| EMPTY | 0 | 0 | EMPTY | Hold |
| EMPTY | 1 | 0 | BUSY | `output_reg <= in_data` |
| BUSY | 0 | 0 | BUSY | Hold |
| BUSY | 0 | 1 | EMPTY | Hold (payload no longer valid) |
| BUSY | 1 | 0 | FULL | `skid_reg <= in_data`; hold output |
| BUSY | 1 | 1 | BUSY | `output_reg <= in_data` |
| FULL | 0 | 0 | FULL | Hold |
| FULL | 0 | 1 | BUSY | `output_reg <= skid_reg` |

Other handshake combinations are unreachable in legal operation.

## Backpressure example

Values are sampled immediately before each rising edge; storage and next state describe the result after the edge. A, B and C represent distinct beats. Reset is inactive.

| Edge | State before | Input valid/data | out_ready | Push | Pop/data | State after | Pending beats after |
|---:|---|---|---:|---:|---|---|---|
| 1 | EMPTY | 1/A | 1 | 1 | 0 | BUSY | A |
| 2 | BUSY | 1/B | 0 | 1 | 0 | FULL | A, B |
| 3 | FULL | 1/C | 0 | 0 | 0 | FULL | A, B |
| 4 | FULL | 1/C | 1 | 0 | 1/A | BUSY | B |
| 5 | BUSY | 1/C | 1 | 1 | 1/B | BUSY | C |
| 6 | BUSY | 0/– | 1 | 0 | 1/C | EMPTY | None |

The source holds C during edges 3–5 until accepted. The output holds A throughout the stall and promotes B only after A is consumed. This preserves order and output stability.

## RTL and implementation considerations

Sequential logic uses nonblocking assignments; next-state logic uses blocking assignments and a default assignment to avoid unintended latches. The output is directly driven by registered payload storage, and upstream ready is derived from registered occupancy, breaking the downstream-ready combinational path. The additional storage costs DATA_WIDTH bits relative to a one-entry register, but absorbs one extra beat during backpressure. Asynchronous reset on both payload registers also influences area, reset fanout and recovery/removal timing.

The `FAULT_DATA_HOLD` compile-time macro intentionally overwrites `output_reg` in BUSY on push-only, violating output stability. It must remain undefined during normal synthesis and verification.

Physical implementation uses Yosys and OpenLane 2 with SKY130. The standalone timing target discussed for the block is 100 MHz (10 ns); actual timing closure and maximum frequency must be established from implementation reports, not inferred from this target.
