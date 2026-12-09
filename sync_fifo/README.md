# Synchronous FIFO — RTL Design, Verification & Physical Implementation

## 1. Project Overview

This project implements a configurable synchronous FIFO for buffering data between producer and consumer logic operating on the same clock.

The project covers the complete digital design workflow:

1. Requirements and microarchitecture specification
2. Parameterized RTL implementation
3. Directed and randomized functional verification
4. Reference-model-based self-checking
5. Parameter and corner-case regression
6. Negative testing of illegal parameter configurations
7. Fault-injection testing
8. Code coverage analysis
9. RTL linting and synthesis
10. Static timing constraints and RTL-to-GDSII implementation

## 2. Design Features

- Parameterized data width (`DATA_WIDTH`)
- Parameterized FIFO depth (`FIFO_DEPTH`)
- Single-clock synchronous operation
- FIFO storage with read and write pointers
- Full and empty status indicators
- Occupancy tracking
- Overflow and underflow protection
- Simultaneous read/write support
- Configurable hardware generation through synthesis parameters

Detailed behavioral definitions, including reset, read latency, simultaneous operations, and legal parameter values, are documented in:

- [Requirements](docs/requirement.md)
- [Specification](docs/specification.md)
- [Architecture](docs/architecture.md)

## 3. Architecture

The FIFO consists of:

- Storage array
- Write pointer
- Read pointer
- Occupancy tracking logic
- Full and empty detection
- Read/write control logic
- Output data and validity logic

### Microarchitecture Diagram

![Synchronous FIFO Microarchitecture](docs/Synchronous_FIFO_Microarchitecture.png)

## 4. RTL Implementation

**Top module:** `sync_fifo`

**RTL source:** `rtl/sync_fifo.sv`

The implementation uses synthesizable SystemVerilog and supports parameterized configurations.

The primary physical-design configuration targets:

| Parameter             | Value           |
|-----------------------|-----------------|
| DATA_WIDTH            | 8 bits          |
| FIFO_DEPTH            | 16 entries      |
| Clock period          | 20 ns           |
| Clock frequency       | 50 MHz          |
| Standard-cell library | sky130_fd_sc_hd |
| PDK                   | sky130A         |

The FIFO has a logical storage capacity of 128 bits for this configuration, excluding control registers and associated logic.

## 5. Verification Methodology

Verification uses a self-checking SystemVerilog testbench with an independent reference model and scoreboard.

The scoreboard checks FIFO behavior against expected results and reports mismatches automatically.

### Directed Verification

Test scenarios include:

- Reset and initial state
- First write and first read
- FIFO fill and drain
- Full and empty boundary conditions
- Overflow attempts
- Underflow attempts
- Simultaneous read/write operations
- Read and write pointer wraparound
- Data ordering and integrity
- Output validity and occupancy behavior

### Parameter Regression

The following configurations were exercised:

| Configuration | Data Width | FIFO Depth |
|---------------|------------|------------|
| W8_D16        | 8          | 16         |
| W8_D32        | 8          | 32         |
| W16_D32       | 16         | 32         |

### Invalid-Parameter Testing

Negative tests were created for:

- `FIFO_DEPTH = 0`
- `FIFO_DEPTH = 1`
- `FIFO_DEPTH = 10`
- `DATA_WIDTH = 0`

The purpose of these tests is to verify that unsupported configurations are rejected with appropriate diagnostics.

### Fault-Injection Verification

A deliberately faulty FIFO implementation is included under:

`tests/faults/sync_fifo_faulty.sv`

Fault-injection testing is used to evaluate whether the verification environment detects incorrect DUT behavior.

### Code Coverage

Code coverage analysis is performed using Verilator.

Coverage results should be reviewed alongside the verification plan to identify untested RTL behavior.

See [Verification Plan](docs/verification_plan.md).

## 6. Verification Evidence

One recorded regression produced the following statistics:

| Metric                                       | Count |
|----------------------------------------------|-------|
| Accepted writes                              | 381   |
| Accepted reads                               | 381   |
| Rejected writes                              | 176   |
| Rejected reads                               | 171   |
| Simultaneous operations at empty             | 3     |
| Simultaneous operations at full              | 1     |
| Simultaneous operations at partial occupancy | 78    |
| Write pointer wraps                          | 23    |
| Read pointer wraps                           | 23    |
| Idle cycles                                  | 78    |
| Scoreboard checks                            | 1,106 |

These statistics describe one recorded regression execution and are not universal coverage guarantees.

## 7. RTL-to-GDSII Physical Design

The design was processed through OpenLane 2 using the SKY130 PDK.

The flow includes:

1. RTL synthesis
2. Static timing analysis
3. Floorplanning
4. IO placement
5. Global placement
6. Detailed placement
7. Clock-tree synthesis
8. Global routing
9. Detailed routing
10. Physical verification and final layout generation

### Physical-Design Configuration

| Setting               | Value                     |
|-----------------------|---------------------------|
| Top module            | sync_fifo                 |
| PDK                   | sky130A                   |
| Standard-cell library | sky130_fd_sc_hd           |
| Clock                 | clk                       |
| Clock period          | 20 ns                     |
| Die area              | 200 × 200 µm²             |
| SDC                   | constraint/constraint.sdc |

The physical-design flow completed with warnings that require review, including lint and routing-related diagnostics.

Successful flow completion alone does not establish timing closure, DRC cleanliness, or LVS correctness.

### Timing Constraints

The SDC defines clock and interface timing assumptions for static timing analysis.

See `constraint/constraint.sdc`.

## 8. Project Structure

```text
synchronous_fifo/
├── builds
│   ├── coverage
│   │   └── W8_D16
│   ├── invalid_params
│   │   ├── depth_0.vvp
│   │   ├── depth_10.vvp
│   │   ├── depth_1.vvp
│   │   └── width_0.vvp
│   ├── regression
│   │   ├── W16_D32
│   │   ├── W8_D16
│   │   └── W8_D32
│   ├── W16_D32
│   │   └── tb_sync_fifo.vvp
│   ├── W8_D16
│   │   └── tb_sync_fifo.vvp
│   ├── W8_D16_FAULTY
│   │   └── tb_sync_fifo.vvp
│   └── W8_D32
│       └── tb_sync_fifo.vvp
├── constraint
│   └── constraint.sdc
├── docs
│   ├── architecture.md
│   ├── integration.md
│   ├── requirement.md
│   ├── specification.md
│   ├── Synchronous_FIFO_Microarchitecture.png
│   └── verification_plan.md
├── flow.yaml
├── Makefile
├── openlane
│   └── config.json
├── README.md
├── reports
│   ├── compilation
│   │   ├── W16_D32
│   │   ├── W8_D16
│   │   ├── W8_D16_FAULTY
│   │   └── W8_D32
│   ├── coverage
│   │   └── W8_D16
│   ├── elaboration
│   │   ├── W16_D32
│   │   ├── W8_D16
│   │   └── W8_D32
│   ├── invalid_params
│   │   ├── depth_0_compile.log
│   │   ├── depth_0_simulation.log
│   │   ├── depth_10_compile.log
│   │   ├── depth_10_simulation.log
│   │   ├── depth_1_compile.log
│   │   ├── depth_1_simulation.log
│   │   ├── width_0_compile.log
│   │   └── width_0_simulation.log
│   ├── lint
│   │   ├── W8_D16
│   │   └── W8_D32
│   ├── regression
│   │   ├── W16_D32
│   │   ├── W8_D16
│   │   └── W8_D32
│   ├── rtl-to-gds
│   │   └── runs
│   ├── simulation
│   │   ├── W16_D32
│   │   ├── W8_D16
│   │   ├── W8_D16_FAULTY
│   │   └── W8_D32
│   └── synthesis
│       └── W8_D16
├── rtl
│   └── sync_fifo.sv
├── scripts
│   ├── code_coverage.sh
│   ├── config.json
│   ├── coverage_dut.vlt
│   ├── flow.py
│   ├── invalid_params.sh
│   └── regression.sh
├── tb
│   ├── tb_sync_fifo_regression.sv
│   └── tb_sync_fifo.sv
├── tests
│   └── faults
│       └── sync_fifo_faulty.sv
└── waves
    ├── coverage
    │   └── W8_D16
    ├── regression
    │   ├── W16_D32
    │   ├── W8_D16
    │   └── W8_D32
    ├── W16_D32
    │   └── sync_fifo.vcd
    ├── W8_D16
    │   ├── sync_fifo.vcd
    │   └── Sync_FIFO_WAVE.png
    ├── W8_D16_FAULTY
    │   └── sync_fifo.vcd
    └── W8_D32
        └── sync_fifo.vcd

```

Generated simulation binaries, waveform files, and large physical-design run directories can be kept outside version control.

## 9. Tools

| Tool           | Purpose                             |
|----------------|-------------------------------------|
| Icarus Verilog | RTL simulation                      |
| Verilator      | Linting and code coverage           |
| GTKWave        | Waveform analysis                   |
| Yosys          | RTL synthesis                       |
| OpenLane 2     | RTL-to-GDSII automation             |
| OpenROAD       | Physical design and timing analysis |
| SKY130         | Open-source semiconductor PDK       |
| Python         | Flow orchestration                  |
| GNU Make       | Build and verification automation   |
| Bash           | Regression and utility scripts      |

## 10. Reproducing the Project

Clone the repository and enter the project directory.

```bash
git clone <repository-url>
cd synchronous_fifo
```

Inspect the available project commands:

```bash
make
```

The project uses a Makefile and a Python flow controller to execute supported verification and implementation tasks.

Review `flow.yaml` for tool and flow configuration.

For OpenLane execution, ensure the required Python environment, Docker setup, and SKY130 PDK are available.

## 11. Engineering Documentation

- [Requirements](docs/requirement.md)
- [Design Specification](docs/specification.md)
- [Microarchitecture](docs/architecture.md)
- [Verification Plan](docs/verification_plan.md)
- [Integration Notes](docs/integration.md)

