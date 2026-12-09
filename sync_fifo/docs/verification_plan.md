# Synchronous FIFO — Verification Plan

**Project:** PurpleCodeAI  
**Jira:** PCRTL-008 (directed verification), PCRTL-009 (parameter/corner-case regression)  
**DUT:** `sync_fifo` | **Primary approach:** self-checking SystemVerilog testbench with independent reference model and scoreboard.

## 1. Objectives

Verify FIFO ordering, accepted/rejected transactions, reset, status flags, occupancy, output validity, pointer wraparound, simultaneous operations, legal parameterizations and rejection of unsupported configurations. Assess verification effectiveness with fault injection and code coverage.

## 2. Testbench architecture

- **Stimulus:** directed sequences plus reproducible seeded randomized transactions.
- **Reference model:** tracks expected queue contents and occupancy independently of DUT implementation details.
- **Scoreboard:** compares expected versus observed data, `rd_valid`, `empty`, `full` and occupancy, with cycle-appropriate checks.
- **Diagnostics:** print configuration, seed, cycle, operation, expected and actual values on mismatch.
- **Exit behavior:** a real DUT mismatch must cause a nonzero test exit; negative parameter tests pass only when the DUT rejects an illegal configuration as expected.

Implementation files: `tb/tb_sync_fifo.sv`, `tb/tb_sync_fifo_regression.sv`.

## 3. Directed test matrix

| Test ID | Scenario | Expected checks |
|---|---|---|
| FIFO-T-001 | Reset from startup | Empty state, occupancy zero, full deasserted, output-valid behavior per specification |
| FIFO-T-002 | First accepted write | Occupancy increments; no premature read result |
| FIFO-T-003 | First accepted read | Correct data returned at specified latency; occupancy decrements |
| FIFO-T-004 | Fill to capacity | Data order maintained; full asserts at depth |
| FIFO-T-005 | Drain to empty | Data order maintained; empty asserts at zero |
| FIFO-T-006 | Write attempt while full | Rejected write does not corrupt data or state |
| FIFO-T-007 | Read attempt while empty | Rejected read does not corrupt state; output-valid behavior correct |
| FIFO-T-008 | Simultaneous read/write at partial occupancy | Both operations and occupancy follow specification; correct ordering |
| FIFO-T-009 | Simultaneous read/write at empty | Exact accepted/rejected policy and outputs follow specification |
| FIFO-T-010 | Simultaneous read/write at full | Exact accepted/rejected policy and outputs follow specification |
| FIFO-T-011 | Repeated write-pointer wraparound | No address or ordering corruption |
| FIFO-T-012 | Repeated read-pointer wraparound | No address or ordering corruption |
| FIFO-T-013 | Idle cycles | State remains stable as specified |
| FIFO-T-014 | Mixed burst traffic | Ordering, flags, occupancy and output validity agree with scoreboard |
| FIFO-T-015 | Reset during populated operation | State clears according to documented reset contract |

**Traceability:** FIFO-T-001–015 cover functional requirements FIFO-F-001–012 in `docs/requirement.md`. The exact boundary and output-latency policies must be taken from `docs/specification.md` and the RTL, not inferred from generic FIFO conventions.

## 4. Parameter regression

| Configuration | DATA_WIDTH | FIFO_DEPTH | Verification focus |
|---|---:|---:|---|
| W8_D16 | 8 | 16 | Baseline directed and randomized scenarios |
| W8_D32 | 8 | 32 | Deeper storage and pointer wraparound |
| W16_D32 | 16 | 32 | Wider data and deeper storage |

### Random seeds

Use and record these reproducible regression seeds:

- **101**
- **202**
- **303**

For each supported configuration, archive the command, seed, tool version, result and any failure log. Confirm that `scripts/regression.sh` actually passes each seed to the simulator; merely naming the seeds in documentation is not evidence of execution.

## 5. Invalid parameter tests

| Test ID | Parameter override | Expected result |
|---|---|---|
| FIFO-N-001 | `FIFO_DEPTH=0` | Rejected with expected diagnostic |
| FIFO-N-002 | `FIFO_DEPTH=1` | Rejected with expected diagnostic |
| FIFO-N-003 | `FIFO_DEPTH=10` | Rejected with expected diagnostic |
| FIFO-N-004 | `DATA_WIDTH=0` | Rejected with expected diagnostic |

Use `scripts/invalid_params.sh`. Evidence locations include `reports/invalid_params/` for compile and simulation logs and `builds/invalid_params/` for generated executables (not normally committed).

## 6. Fault-injection test

Use `tests/faults/sync_fifo_faulty.sv` as a deliberately incorrect DUT. Run the same relevant checker against it and confirm the test fails for the intended functional discrepancy. This demonstrates scoreboard sensitivity; it does not by itself establish complete mutation coverage.

## 7. Code coverage

Collect code coverage using `scripts/code_coverage.sh` and Verilator. Review available line, toggle, branch or other coverage categories according to the actual tool configuration. Investigate uncovered regions and document justified exclusions. Do **not** claim 100% coverage without a saved coverage report supporting it.

## 8. Recorded regression statistics

One previously recorded run reported:

| Metric | Count |
|---|---:|
| Accepted writes | 381 |
| Accepted reads | 381 |
| Rejected writes (overflow) | 176 |
| Rejected reads (underflow) | 171 |
| Simultaneous at empty | 3 |
| Simultaneous at full | 1 |
| Simultaneous at partial occupancy | 78 |
| Write pointer wraps | 23 |
| Read pointer wraps | 23 |
| Idle cycles | 78 |
| Scoreboard checks | 1,106 |

These are **observed counts from one run**, not targets or proof of full scenario coverage across all configurations/seeds.

## 9. Pass/fail criteria

A verification configuration passes only when:

1. Compilation/elaboration succeeds for legal parameters.
2. All scoreboard comparisons and required directed checks pass.
3. The simulation exits successfully with no unexpected assertion or fatal error.
4. Invalid-parameter cases produce their **expected** failure behavior.
5. The regression runner returns nonzero if any required test fails.
6. Configuration, seed, tool versions and results are recorded for reproducibility.

Coverage review and fault injection are additional quality gates; they must be reported separately from basic functional pass/fail.

## 10. Evidence and traceability

| Requirement / Jira | Evidence |
|---|---|
| PCRTL-008 / FIFO-V-001, 002 | Directed TB, scoreboard, test logs |
| PCRTL-009 / FIFO-V-003, 004 | `scripts/regression.sh`, parameter matrix, seeds 101/202/303 |
| FIFO-V-005 | `scripts/invalid_params.sh`, invalid-parameter logs |
| FIFO-V-006 | Faulty RTL and expected-failure test logs |
| FIFO-V-007 | `scripts/code_coverage.sh`, coverage report |
| FIFO-I-001–004 | Lint, synthesis, SDC and OpenLane reports (separate physical-design sign-off) |

## 11. Remaining review items

- Verify that all three seed values appear in archived regression execution logs.
- Add exact measured coverage percentages and exclusions from the generated report.
- Review outstanding OpenLane lint warnings and record disposition.
- Record final STA, DRC and LVS results separately; RTL-to-GDSII execution alone is not proof of physical sign-off.
