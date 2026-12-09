# skid_buffer — EDA Execution Report

Generated: 2026-12-09T12:15:39.566209+05:30

Configuration: `W8`

## 1. Parameter Configuration

| Parameter | Value |
|---|---|
| DATA_WIDTH | 8 |

## 2. RTL and Front-End Execution

| Stage | Status | Evidence |
|---|---|---|
| Elaboration | PASS | `reports/elaboration/W8/elaboration.log` |
| Verible lint | PASS | `reports/lint/W8/verible.log` |
| Verilator lint | PASS | `reports/lint/W8/verilator.log` |
| Compilation | PASS | `reports/compile/W8/compile.log` |
| Directed simulation | PASS | `reports/simulation/W8/simulation.log` |
| Generic synthesis | PASS | `reports/synthesis/W8/generic.log` |
| Technology mapping | PASS | `reports/synthesis/W8/technology_mapping.log` |
| Schematic generation | NOT RUN | `reports/synthesis/W8/schematic.log` |

## 3. Verification Results

| Operation | Status | Results |
|---|---|---|
| Regression | PASS | PASS: 15 |
| Coverage | PASS | PASS: 15 |
| Negative testing | NOT RUN | N/A |
| Fault injection | NOT RUN | N/A |

- Regression evidence: `reports/regression`

- Coverage evidence: `reports/code_coverage`

## 4. Code Coverage

| Configuration | Run | Line coverage |
|---|---|---:|
| W1 | seed_101 | 86.67% |
| W1 | seed_202 | 86.67% |
| W1 | seed_303 | 86.67% |
| W1 | Merged (3 runs) | 91.67% |
| W16 | seed_101 | 86.67% |
| W16 | seed_202 | 86.67% |
| W16 | seed_303 | 86.67% |
| W16 | Merged (3 runs) | 91.67% |
| W32 | seed_101 | 86.67% |
| W32 | seed_202 | 86.67% |
| W32 | seed_303 | 86.67% |
| W32 | Merged (3 runs) | 91.67% |
| W64 | seed_101 | 86.67% |
| W64 | seed_202 | 86.67% |
| W64 | seed_303 | 86.67% |
| W64 | Merged (3 runs) | 91.67% |
| W8 | seed_101 | 86.67% |
| W8 | seed_202 | 86.67% |
| W8 | seed_303 | 86.67% |
| W8 | Merged (3 runs) | 91.67% |

Coverage above refers to the LCOV line metric.
It does not establish verification completeness.

## 5. Synthesis Results

| Metric | Generic | Technology mapped |
|---|---:|---:|
| Wires | N/A | N/A |
| Wire Bits | N/A | N/A |
| Cells | N/A | N/A |
| Memories | N/A | N/A |
| Memory Bits | N/A | N/A |
| Processes | N/A | N/A |
| Reported Cell Area | N/A | 815.7824 |

## 6. Physical Design

Execution status: INCONCLUSIVE

Run directory: `reports/physical_design/runs/RUN_W8`

### Timing

| Metric | Value |
|---|---:|
| Setup worst slack | 5.5380289 ns |
| Hold worst slack | 0.20427316 ns |
| Setup TNS | 0 ns |
| Hold TNS | 0 ns |

### Area

| Metric | Value |
|---|---:|
| Standard-cell area | 1631.56 um² |
| Core area | 33344.5 um² |
| Die area | 40000 um² |
| Utilization | 4.89306 % |
| Instance count | 552 |

### Power

| Metric | Value |
|---|---:|
| Internal power | 0.27112337 mW |
| Switching power | 0.17005129 mW |
| Leakage power | 3.2273022e-06 mW |
| Total power | 0.44117789 mW |

### Physical Verification

| Metric | Value |
|---|---:|
| Magic DRC | 0 |
| KLayout DRC | 0 |
| LVS errors | 0 |
| Antenna violations | 0 |
| Routed wirelength | 3249 um |

## 7. Physical Design Artifacts

- `reports/physical_design/runs/RUN_W8/final/klayout_gds/skid_buffer.klayout.gds`
- `reports/physical_design/runs/RUN_W8/final/gds/skid_buffer.gds`
- `reports/physical_design/runs/RUN_W8/final/mag_gds/skid_buffer.magic.gds`

## 8. Recorded Tool Environment

Tool version log is unavailable.

## 9. Evidence and Limitations

- Missing numerical metrics are reported as N/A.
- Execution success does not establish sign-off.
- Power values depend on analysis assumptions.
- Selected stage results may originate from separate runs.
- Current YAML may differ from historical run configurations.
- Engineering conclusions require examination of raw reports.
