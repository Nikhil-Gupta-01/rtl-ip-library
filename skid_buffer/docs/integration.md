# Skid Buffer — Integration Guide

## RTL instantiation

```systemverilog
skid_buffer #(.DATA_WIDTH(32)) u_skid_buffer (
    .clk       (clk),
    .rst_n     (rst_n),
    .in_valid  (src_valid),
    .in_ready  (src_ready),
    .in_data   (src_data),
    .out_valid (dst_valid),
    .out_ready (dst_ready),
    .out_data  (dst_data)
);
```

Both interfaces operate in the same clock domain. Connect upstream valid/data to the input and upstream ready to `in_ready`; connect downstream ready to `out_ready` and downstream valid/data to the outputs. Source and destination payload widths must match DATA_WIDTH. This block must not be used as a clock-domain crossing synchronizer.

```mermaid
flowchart LR
    A[Source] -->|valid and data| B[Skid buffer]
    B -->|ready| A
    B -->|valid and data| C[Destination]
    C -->|ready| B
```

The source must hold its valid/data while stalled. The destination may apply backpressure arbitrarily. Reset discards queued transactions; system-level logic must coordinate reset and ensure safe deassertion. The block does not supply a reset synchronizer.

## Native EDA flow

Execute from the `skid_buffer/` project directory. Required tools for verification are Bash, GNU Make, Python 3 with PyYAML, Icarus Verilog/VVP, Verilator and Verible. Additional synthesis and physical design stages require Yosys, Graphviz, OpenLane 2, SKY130 and Matplotlib as applicable.

```bash
make doctor
make versions
make lint
make sim CONFIG=W8
make regression
make coverage
make fault-injection
make synth CONFIG=W8
make synth-tech CONFIG=W8
make physical CONFIG=W8
make dashboard
```

Use `config.yaml` to select RTL/TB files, parameters, seeds, tools and output paths. Keep executable names portable (e.g. `yosys`) and ensure the native PATH selects a compatible installation. Yosys 0.9 failed to parse the enum typedef; Yosys 0.71+205 was verified to parse it. Avoid globally changing the entire toolchain PATH if only Yosys needs replacement. Technology mapping requires a valid local SKY130 Liberty path; the containerized verification flow does not require the PDK.

## Docker verification

The reusable image `rtl-eda:202612` contains Ubuntu 22.04 user space, OSS CAD Suite release 20261204, separately installed Verible v0.0-4298-g085eef05, Python dependencies and build utilities. The Dockerfile must retain the Verible installation, `/opt/verible/bin` in PATH, and the permission fix `RUN chmod -R a+rX /opt/verible` so non-root regression can locate it. The image does not contain the project or host PDK.

```bash
make docker-regression
```

This target builds/reuses the image, launches a fresh container, mounts the current project at `/project`, runs as the host UID/GID, prints versions and runs lint, directed simulation and randomized regression. The container is removed afterward. For a host without GNU Make, use Docker directly from a shell in the project directory:

```bash
docker build -t rtl-eda:202612 . && \
docker run --rm --user "$(id -u):$(id -g)" \
  -v "$PWD:/project" -w /project rtl-eda:202612 \
  bash -c 'make versions && make lint && make sim && make regression'
```

The host needs Docker and access to the image/build downloads, not host Python packages. The Makefile shortcut additionally needs host Make. Commands are written for a Linux shell. The `&&` chain stops on the first failing stage. `echo $?` immediately afterward shows the command exit status. Actual failure propagation through the entire flow and clean-checkout execution should be checked before acceptance.

## Output locations

| Path relative to project | Contents |
|---|---|
| `builds/` | Compiled simulation and intermediate build artifacts |
| `reports/` | Lint, regression, synthesis, coverage and implementation reports |
| `reports/ENV/versions.log` | Tool version log |
| `waves/` | Simulation waveforms |
| `reports/physical_design/runs/` | Physical implementation outputs |

Native and Docker runs share these paths; matching filenames may be overwritten. Docker `--rm` does not remove bind-mounted outputs. OpenLane physical implementation remains separate from the regression container.

## Physical integration constraints

Use `constraint/constraint.sdc` and `openlane/config.json` to define the clock, I/O timing and electrical assumptions. The proposed standalone clock period is 10 ns, with 2 ns maximum input/output delays, 0.2 ns setup uncertainty and 0.1 ns hold uncertainty. These are initial assumptions rather than interface guarantees. Verify the actual SDC used by OpenLane, load units, PVT corners and reset recovery/removal. A broad reset false path can hide recovery/removal and reset-to-output timing; it requires explicit integration justification and separate validation before sign-off.
