# sync_fifo — EDA Execution Report

Generated: 2026-12-09T12:57:35.517217+05:30

Configuration: `W8_D16`

## 1. Parameter Configuration

| Parameter | Value |
|---|---|
| DATA_WIDTH | 8 |
| FIFO_DEPTH | 16 |

## 2. RTL and Front-End Execution

| Stage | Status | Evidence |
|---|---|---|
| Elaboration | PASS | `reports/elaboration/W8_D16/elaboration.log` |
| Verible lint | PASS | `reports/lint/W8_D16/verible.log` |
| Verilator lint | PASS | `reports/lint/W8_D16/verilator.log` |
| Compilation | PASS | `reports/compile/W8_D16/compile.log` |
| Directed simulation | PASS | `reports/simulation/W8_D16/simulation.log` |
| Generic synthesis | PASS | `reports/synthesis/W8_D16/generic.log` |
| Technology mapping | PASS | `reports/synthesis/W8_D16/technology_mapping.log` |
| Schematic generation | NOT RUN | `reports/synthesis/W8_D16/schematic.log` |

## 3. Verification Results

| Operation | Status | Results |
|---|---|---|
| Regression | PASS | PASS: 9 |
| Coverage | PASS | PASS: 9 |
| Negative testing | PASS | PASS: 4 |
| Fault injection | NOT RUN | N/A |

- Regression evidence: `reports/regression`

- Coverage evidence: `reports/code_coverage`

- Negative testing evidence: `reports/invalid_params`

## 4. Code Coverage

| Configuration | Run | Line coverage |
|---|---|---:|
| W16_D32 | seed_101 | 77.78% |
| W16_D32 | seed_202 | 77.78% |
| W16_D32 | seed_303 | 77.78% |
| W16_D32 | Merged (3 runs) | 77.78% |
| W8_D16 | seed_101 | 75.68% |
| W8_D16 | seed_202 | 75.68% |
| W8_D16 | seed_303 | 78.38% |
| W8_D16 | Merged (3 runs) | 78.38% |
| W8_D32 | seed_101 | 75.68% |
| W8_D32 | seed_202 | 75.68% |
| W8_D32 | seed_303 | 75.68% |
| W8_D32 | Merged (3 runs) | 78.38% |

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
| Reported Cell Area | N/A | 5612.8832 |

## 6. Physical Design

Execution status: INCONCLUSIVE

Run directory: `reports/physical_design/runs/RUN_W8_D16`

### Timing

| Metric | Value |
|---|---:|
| Setup worst slack | 13.403045 ns |
| Hold worst slack | 0.18857547 ns |
| Setup TNS | 0 ns |
| Hold TNS | 0 ns |

### Area

| Metric | Value |
|---|---:|
| Standard-cell area | 7558.5 um² |
| Core area | 33344.5 um² |
| Die area | 40000 um² |
| Utilization | 22.6679 % |
| Instance count | 952 |

### Power

| Metric | Value |
|---|---:|
| Internal power | 0.61873609 mW |
| Switching power | 0.20988974 mW |
| Leakage power | 8.3456868e-06 mW |
| Total power | 0.82863413 mW |

### Physical Verification

| Metric | Value |
|---|---:|
| Magic DRC | 0 |
| KLayout DRC | 0 |
| LVS errors | 0 |
| Antenna violations | 0 |
| Routed wirelength | 17189 um |

## 7. Physical Design Artifacts

- `reports/physical_design/runs/RUN_W8_D16/final/klayout_gds/sync_fifo.klayout.gds`
- `reports/physical_design/runs/RUN_W8_D16/final/gds/sync_fifo.gds`
- `reports/physical_design/runs/RUN_W8_D16/final/mag_gds/sync_fifo.magic.gds`

## 8. Recorded Tool Environment

Tool version log is unavailable.

## 9. Evidence and Limitations

- Missing numerical metrics are reported as N/A.
- Execution success does not establish sign-off.
- Power values depend on analysis assumptions.
- Selected stage results may originate from separate runs.
- Current YAML may differ from historical run configurations.
- Engineering conclusions require examination of raw reports.
