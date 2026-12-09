# Parameterized Skid Buffer — RTL Design and Verification

A two-entry, single-clock SystemVerilog skid buffer implementing a registered ready/valid interface. The project includes self-checking verification, seeded regression, code coverage, fault injection, synthesis, physical design and a reusable Docker-based regression environment.

## Design summary

| Property | Implementation |
|---|---|
| RTL top | `skid_buffer` |
| Parameter | `DATA_WIDTH`, default 8 |
| Capacity | Two data beats |
| Control | EMPTY, BUSY, FULL occupancy FSM |
| Reset | Active-low asynchronous reset of state and both payload registers |
| Minimum latency | One clock cycle |
| Sustained throughput | One beat per cycle after initial fill |
| Backpressure | No combinational `out_ready` to `in_ready` path |

## Documentation

- [Functional specification](docs/specification.md)
- [Microarchitecture](docs/architecture.md)
- [Integration guide](docs/integration.md)
- [Verification plan](docs/verification_plan.md)

## Project organization

```text
skid_buffer/
├── rtl/skid_buffer.sv
├── tb/
│   ├── tb_skid_buffer.sv
│   └── tb_skid_buffer_regression.sv
├── scripts/
│   ├── flow.sh
│   └── flow.py
├── constraint/constraint.sdc
├── openlane/config.json
├── docs/
├── Makefile
├── config.yaml
├── Dockerfile
├── .dockerignore
├── README.md
├── builds/                  # Generated
├── reports/                 # Generated
└── waves/                   # Generated
```

## Quick start — Docker regression

From the project directory, with Docker Engine and GNU Make installed:

```bash
make docker-regression
```

The target builds/reuses `rtl-eda:202612`, starts a fresh container, mounts the project, prints tool versions and runs lint, directed simulation and seeded regression. The container uses its own EDA tools and Python packages, independent of host installations. First build requires network access and disk space.

For execution without host Make, use the following shell command:

```bash
docker build -t rtl-eda:202612 . && \
docker run --rm --user "$(id -u):$(id -g)" \
  -v "$PWD:/project" -w /project rtl-eda:202612 \
  bash -c 'make versions && make lint && make sim && make regression'
```

The image is based on Ubuntu 22.04 and OSS CAD Suite 20261204, with Verible v0.0-4298-g085eef05 installed separately. Verible permissions are made accessible to non-root users. Tool release identifiers are fixed in the Dockerfile; Ubuntu base tags and APT dependencies are not fully immutable. Record image ID and package versions for strict reproducibility.

`make docker-build` builds the image; `make docker-run` starts an interactive container. Generated files remain in the mounted project after the container exits. Native and Docker runs share output paths and may overwrite matching results.

## Native execution

| Command | Function |
|---|---|
| `make doctor` | Check tool availability |
| `make versions` | Log tool versions |
| `make lint` | Static RTL linting |
| `make sim CONFIG=W8` | Directed simulation |
| `make regression` | Seeded randomized regression |
| `make coverage` | Verilator code coverage |
| `make fault-injection` | Validate detection of intentional RTL fault |
| `make synth CONFIG=W8` | Generic synthesis |
| `make synth-tech CONFIG=W8` | Technology-mapped synthesis |
| `make physical CONFIG=W8` | OpenLane physical implementation |
| `make dashboard` | Generate graphical implementation summary |

Tool selection and parameter configurations are defined in `config.yaml`. Use portable executable names and a compatible native PATH. Yosys 0.9 is incompatible with the enum typedef in this RTL; the upgraded Yosys 0.71+205 successfully parsed it. OpenLane runs in its separate environment; physical design is not part of the verification container.

## Verification and implementation status

The directed suite contains 15 scenarios. The randomized plan contains five widths (1, 8, 16, 32, 64), three seeds (101, 202, 303) and 1,000 randomized cycles per run, giving 15 planned runs and 15,000 planned randomized cycles. The self-checking scoreboard detects ordering, stability, capacity and conservation violations. Macro-based fault injection exercises the output data hold check.

Directed simulation, regression, code coverage, fault injection, physical design, dashboard generation and Docker regression were reported working during development. Final numerical coverage, timing, power, area, DRC and LVS results must be read from the actual generated reports. A 10 ns timing target is not proof of timing closure or maximum frequency. Invalid parameter testing was deferred. Clean-checkout execution and actual failure exit propagation remain acceptance checks to document once verified.

## Reports and exit status

`reports/ENV/versions.log` records tool versions. Other reports, builds and waveforms are retained under `reports/`, `builds/` and `waves/`. Physical design artifacts are stored under `reports/physical_design/runs/`.

The regression command is designed to return zero when all stages succeed and nonzero when a stage fails. Run `echo $?` immediately after execution to inspect status. A full acceptance check includes a clean checkout and a deliberately failing verification run in a disposable copy, without modifying the working RTL.
