# Skid Buffer — Verification Plan

## Objective and methodology

Verify the two-entry ready/valid skid buffer for functional correctness, ordering, output stability, backpressure, reset and parameter independence. Verification combines self-checking SystemVerilog directed tests, seeded random stimulus, queue-based reference modeling, functional event tracking, Verilator code coverage and compile-time fault injection.

## Testbench architecture

```mermaid
flowchart LR
    D[Source driver] -->|valid and data| U[DUT]
    U -->|ready| D
    U -->|valid and data| S[Sink driver]
    S -->|ready| U
    D -->|accepted input| Q[Reference queue and scoreboard]
    U -->|observed output and handshake| Q
    Q --> C[Checks and pass/fail]
```

`tb_skid_buffer.sv` implements directed tests. `tb_skid_buffer_regression.sv` implements seeded randomized tests. Drivers apply stimulus away from the rising sampling edge. The monitor evaluates handshakes at the rising edge before nonblocking state updates. The reference queue stores accepted inputs, compares the oldest item against the presented output and removes it on pop. For simultaneous transfers the existing output is checked and popped before the new input is pushed. Reset clears the reference queue and resets stall history; pending data are accounted as discarded.

Key checks include expected ready/valid from occupancy, X/Z handshake detection, output payload matching, stable valid/data during stall, and transaction conservation:

`accepted = delivered + reset_discarded + pending`

Input stability is also monitored to ensure the driver obeys the source protocol. Scoreboard depth must not exceed two. A fatal mismatch terminates the simulation with failure.

## Directed test matrix

| ID | Scenario | Expected outcome |
|---|---|---|
| SB-01 | Initial reset | Empty buffer; handshake outputs disabled in reset |
| SB-02 | Idle while empty | Ready high after reset; valid low |
| SB-03 | Single transfer | Correct data, one-cycle minimum latency |
| SB-04 | Continuous traffic | Ordered delivery, one beat/cycle after initial fill |
| SB-05 | Sudden downstream stall | Output remains unchanged; second beat captured |
| SB-06 | Full backpressure | No acceptance while FULL; source holds pending beat |
| SB-07 | Extended stall (50 cycles) | Valid/data stable throughout stall |
| SB-08 | Full recovery | Oldest beat delivered, skid payload promoted |
| SB-09 | Simultaneous push/pop | Occupancy unchanged; replacement payload correct |
| SB-10 | Intermittent traffic | No loss, duplication or reordering |
| SB-11 | Source gaps | Correct ready/valid and ordered delivery |
| SB-12 | Reset while BUSY | One pending beat discarded; clean restart |
| SB-13 | Reset while FULL | Two pending beats discarded; clean restart |
| SB-14 | Drain buffer | All remaining beats delivered; empty at completion |
| SB-15 | Identical payloads | Correct transfer accounting despite equal values |

## Seeded randomized regression

The regression uses independent source and sink stimulus decisions, a reproducible PRNG seed, source-hold behavior under backpressure and final draining. The configured matrix is:

| Configuration | DATA_WIDTH | Seeds | Randomized cycles per seed |
|---|---:|---|---:|
| W1 | 1 | 101, 202, 303 | 1000 |
| W8 | 8 | 101, 202, 303 | 1000 |
| W16 | 16 | 101, 202, 303 | 1000 |
| W32 | 32 | 101, 202, 303 | 1000 |
| W64 | 64 | 101, 202, 303 | 1000 |

Total planned runs: 5 × 3 = 15. Total planned randomized stimulus cycles: 15,000, excluding initialization and drain. Cycles are not equivalent to successful transactions. Each run must report its seed, configuration, pass/fail and log. The randomized testbench uses 80% source-valid and 60% destination-ready probabilities when applicable; a stalled source holds its beat. Reset scenarios are addressed by directed tests rather than claimed as randomized reset coverage.

```bash
make sim CONFIG=W8
make regression CONFIGS=W8 SEEDS=101 CYCLES=1000
make regression
```

## Coverage strategy

Track occupancy states EMPTY/BUSY/FULL and all eight legal state/handshake transitions. Record hits and inspect missing bins; a passing scoreboard does not imply all bins were reached. Run Verilator code coverage across the parameter/seed matrix and examine line, toggle and other coverage categories emitted by the configured tool. Unreachable or excluded logic requires justification. No numerical coverage percentage is claimed without the generated reports.

## Fault injection

Compile a separate faulty run using `FAULT_DATA_HOLD`. In BUSY, when push occurs without pop, the macro causes `output_reg` to be overwritten, violating stalled output stability. The baseline must pass, while the faulty directed simulation must fail with the expected diagnostic `OUTPUT DATA changed during stall`. The fault-injection harness should report success only when the intended failure is detected. A passing fault-injection harness is not itself evidence that a normal regression failure propagates to Docker.

```bash
make fault-injection
```

## Requirement traceability

| Requirement | Primary evidence |
|---|---|
| RV-01 handshake | SB-02/03/09 and scoreboard |
| RV-02 stall stability | SB-05/06/07 and fault injection |
| RV-03 capacity/backpressure | SB-05/06/08 and occupancy checks |
| RV-04 ordering/conservation | SB-04/10/11/14/15 and randomized scoreboard |
| RV-05 reset | SB-01/12/13 |
| RV-06 throughput | SB-04/09 |
| RV-07 parameter independence | Five-width randomized matrix |

## Execution and acceptance

Directed simulation, seeded regression, code coverage and fault injection were reported working during development; containerized regression was subsequently reported working after the Verible permission fix. Review actual logs for final pass counts, coverage and tool versions. Invalid parameter testing was deferred. Clean-checkout Docker execution, actual failure exit propagation and PR approval are not yet independently established. The verification plan does not claim formal proof or exhaustive coverage.
