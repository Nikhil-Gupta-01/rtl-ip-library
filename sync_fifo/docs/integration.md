# Synchronous FIFO — Integration Notes

**Module:** `sync_fifo`  
**RTL:** `rtl/sync_fifo.sv`  
**Purpose:** Integrate a parameterized, single-clock FIFO into a producer/consumer datapath.

## 1. Integration overview

The FIFO buffers data written by a producer and read by a consumer using the **same clock domain**. It is **not** an asynchronous clock-domain-crossing FIFO. Do not use it directly between unrelated clocks.

```text
       Producer                 sync_fifo                  Consumer
  data / write request ---> [ storage + pointers ] ---> data / read result
                                  |      |
                               full    empty
                                  occupancy
                         shared clock and reset
```

## 2. Parameterization

| Parameter | Meaning | Exercised values |
|---|---|---|
| `DATA_WIDTH` | Bits per FIFO entry | 8, 16 |
| `FIFO_DEPTH` | Number of entries | 16, 32 |

The physical-design configuration discussed for this project is **8-bit × 16-entry**, with **20 ns** clock period (50 MHz). Supported parameter values must follow `docs/specification.md`; the project includes negative tests for depth 0, 1, 10 and width 0.

When instantiating the module, pass parameters explicitly where appropriate. Verify exact port names, widths, reset polarity and timing against the module declaration in `rtl/sync_fifo.sv` before connecting another block.

## 3. Interface contract checklist

| Interface concept | Integration responsibility |
|---|---|
| `clk` | Drive the FIFO with its single operating clock. |
| Reset | Match the RTL's exact reset port name, polarity, synchronous/asynchronous behavior and required duration. |
| Write request / input data | Present valid data and a write request according to the RTL's sampling edge and acceptance policy. |
| `full` | Use the FIFO's full indication to avoid unsupported write attempts. |
| Read request | Request a read only when permitted by the specified empty/simultaneous-operation policy. |
| `empty` | Use the FIFO's empty indication to avoid unsupported reads. |
| Output data | Sample only according to the specified read latency and validity behavior. |
| `rd_valid` | Use validity to distinguish accepted read results from invalid/idle cycles. |
| Occupancy | Interpret as the number of stored entries; confirm the actual signal name and bit width in RTL. |

**Important:** Do not assume that a simultaneous read/write at `full` or `empty` is automatically accepted. The FIFO specification and scoreboard define the authoritative policy.

## 4. Cycle-level integration rules

1. Drive inputs with adequate setup and hold time relative to the active clock edge.
2. Treat a write as committed only when the FIFO's documented acceptance conditions are satisfied.
3. Treat a read as committed only when its documented acceptance conditions are satisfied.
4. Do not infer data validity from `data_out` alone; use the defined `rd_valid` timing.
5. During reset, suppress upstream/downstream transactions until the specified reset-release conditions are met.
6. Check simultaneous operation and full/empty boundary behavior when connecting ready/valid or request/acknowledge protocols.

## 5. Example parameterized instantiation template

The following is **illustrative**, not copy/paste-ready until port names are checked against the RTL:

```systemverilog
sync_fifo #(
    .DATA_WIDTH(8),
    .FIFO_DEPTH(16)
) u_sync_fifo (
    // Connect ports using the exact declarations in rtl/sync_fifo.sv.
);
```

## 6. Timing and physical-design integration

- SDC: `constraint/constraint.sdc`
- OpenLane configuration: `openlane/config.json`
- Target PDK: `sky130A`
- Standard-cell library: `sky130_fd_sc_hd`
- Target clock period: **20 ns**
- Demonstration die-area setting: **200 µm × 200 µm** (not an optimized area claim)

The SDC's input/output delays and uncertainty are design assumptions. When integrating into a larger chip, replace them with budgets derived from the actual upstream/downstream timing paths. Reset paths and timing exceptions must be justified explicitly.

## 7. Verification before integration

Before connecting this FIFO to another RTL block:

- Run directed and self-checking regression tests.
- Run seeded randomized tests using **101, 202 and 303**.
- Exercise supported parameter configurations W8_D16, W8_D32 and W16_D32.
- Confirm overflow, underflow, wraparound and simultaneous read/write behavior.
- Check negative parameter tests for the expected failure messages.
- Review code coverage and fault-injection results.
- For ASIC integration, review lint, setup/hold timing, DRC and LVS results; do not equate flow completion with sign-off.

## 8. Repository references

| Artifact | Location |
|---|---|
| RTL | `rtl/sync_fifo.sv` |
| Specification | `docs/specification.md` |
| Microarchitecture | `docs/architecture.md` |
| Requirements | `docs/requirement.md` |
| Verification plan | `docs/verification_plan.md` |
| Directed TB | `tb/tb_sync_fifo.sv` |
| Regression TB | `tb/tb_sync_fifo_regression.sv` |
| Regression script | `scripts/regression.sh` |
| Invalid parameter script | `scripts/invalid_params.sh` |
| Coverage script | `scripts/code_coverage.sh` |
| Flow automation | `Makefile`, `flow.yaml`, `scripts/flow.py` |

## 9. Known limitations / sign-off notes

This FIFO is single-clock only. The layout-viewer workflow remains to be corrected. A completed OpenLane run reported lint and tool/PDK warnings; final timing closure, DRC, LVS and any production-grade integration assumptions must be checked from the generated reports.
