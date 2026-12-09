# Parameterized Priority Encoder — RTL Design, Verification & RTL-to-GDSII

## 1. Project Overview

This project implements a parameterized, fixed-priority encoder using SystemVerilog. It supports 4-bit and 8-bit request configurations, with the lowest-index active request receiving the highest priority.

The project includes RTL design, independent functional verification, lint checks, elaboration, logic synthesis, SKY130 technology mapping, gate-level schematic generation, and an automated RTL-to-GDSII flow using OpenLane 2.

```text
priority_encoder
├── CHANGELOG.md
├── constraints
│   └── constraint.sdc
├── docs
│   ├── architecture.md
│   ├── integration_guide.md
│   ├── Priority Encoder Solution Document.docx
│   ├── specification.md
│   └── verification_plan.md
├── flows
│   └── openlane2
│       └── config.json
├── Makefile
├── README.md
├── reports
│   ├── elaboration
│   │   ├── priority_encoder_elab.log
│   │   └── priority_encoder_elab.net
│   ├── lint
│   │   ├── priority_encoder_verible.log
│   │   └── priority_encoder_verilator.log
│   ├── rtl-to-gds
│   │   ├── Priority_encoder_rtl_to_gds.png
│   │   └── runs
│   ├── simulation
│   │   ├── priority_encoder_fault.log
│   │   └── priority_encoder.log
│   └── synthesis
│       ├── netlists
│       ├── schematics
│       └── synthesis.log
├── rtl
│   ├── faulty_priority_encoder.sv
│   └── priority_encoder.sv
├── scripts
│   └── view_layout.sh
├── synth
│   ├── synth.ys
│   └── view_netlist.sh
├── tb
│   ├── priority_encoder_checker.sv
│   └── tb_priority_encoder.sv
├── tests
│   ├── exhaustive_test.sv
│   └── random_test.sv
└── waves
    ├── priority_encoder.gtkw
    ├── priority_encoder.vcd
    └── Priority_Encoder_Wave.png
```

## 2. Design Features

- Parameterized request width (`REQ_WIDTH = 4` or `8`)
- Active-high request inputs
- Lowest-index request has highest priority
- One-hot-or-zero grant output
- Valid output indicates at least one active request
- Purely combinational implementation
- No clock or reset required
- No fairness, buffering, or handshake mechanism

### Module Interface

| Signal  | Direction | Width       | Description                     |
|---------|-----------|-------------|---------------------------------|
| `req`   | Input     | `REQ_WIDTH` | Request vector                  |
| `grant` | Output    | `REQ_WIDTH` | One-hot-or-zero winning request |
| `valid` | Output    | 1           | Indicates an active request     |

Example:

```text
req   = 4'b1010
grant = 4'b0010
valid = 1'b1
```

## 3. Functional Verification

The verification environment contains:

- Independent reference model
- Self-checking scoreboard
- Exhaustive 4-bit test sequence
- Directed and randomized 8-bit test sequences
- Intentional fault-injection test
- Waveform generation using VCD

The reference model computes the expected grant using:

```systemverilog
expected_grant = req & (~req + 1'b1);
expected_valid = |req;
```

### Verification Coverage

| Test                        | Test Vectors           | Result   |
|-----------------------------|------------------------|----------|
| 4-bit exhaustive            | 16                     | PASS     |
| 8-bit directed              | 12                     | PASS     |
| 8-bit randomized            | 256                    | PASS     |
| **Total**                   | **284**                | **PASS** |
| Intentional fault injection | Separate negative test | Detected |

The scoreboard compares expected and actual grant/valid outputs. Any mismatch produces a detailed error report and terminates simulation.

## 4. Tools Used

| Tool           | Purpose                                   |
|----------------|-------------------------------------------|
| Icarus Verilog | SystemVerilog compilation and simulation  |
| GTKWave        | Waveform visualization                    |
| Verible        | RTL coding-style lint                     |
| Verilator      | Structural RTL lint                       |
| Yosys          | Logic synthesis                           |
| ABC            | Logic optimization and technology mapping |
| Graphviz       | Gate-level schematic generation           |
| OpenLane 2     | Automated RTL-to-GDSII implementation     |
| OpenROAD       | Physical implementation within OpenLane   |
| KLayout        | GDSII layout visualization                |
| Netgen         | Layout-versus-schematic verification      |
| SKY130         | Target process and standard-cell library  |

## 5. Build and Verification Commands

Execute these commands from the Priority Encoder project directory.

### Compile Testbench

```bash
make compile DESIGN=priority_encoder
```

Compiles the DUT, reference model, scoreboard, exhaustive test, randomized test, and top-level testbench using Icarus Verilog.

### RTL Elaboration

```bash
make elaborate DESIGN=priority_encoder
```

Checks the RTL hierarchy and elaborates the design using Icarus Verilog.

The standalone elaboration target uses the default `REQ_WIDTH=4`. Both supported widths are elaborated during verification compilation.

### Functional Simulation

```bash
make sim DESIGN=priority_encoder
```

Runs the complete functional verification regression.

Expected result:

```text
4-bit Exhaustive Test : PASS
8-bit Randomized Test : PASS
PRIORITY ENCODER REGRESSION PASS
```

### Intentional Fault Injection

```bash
make sim DESIGN=priority_encoder FAULT=1
```

Runs the same verification environment against an intentionally faulty RTL implementation.

**Expected outcome:** Simulation reports a scoreboard mismatch and terminates with a nonzero exit status.

This is an expected negative-test result, not a successful functional simulation.

### RTL Lint

```bash
make lint DESIGN=priority_encoder
```

Runs Verible and Verilator checks.

Individual commands:

```bash
make lint-verible DESIGN=priority_encoder
make lint-verilator DESIGN=priority_encoder
```

### Generic RTL Synthesis

```bash
make synth DESIGN=priority_encoder
```

Runs Yosys synthesis and generates generic logic-cell statistics.

This command does not perform SKY130 technology mapping.

### Open Waveform

```bash
make wave DESIGN=priority_encoder
```

Runs the functional simulation and opens the generated VCD waveform in GTKWave.

### Run All Makefile Checks

```bash
make all DESIGN=priority_encoder
```

Runs lint, elaboration, functional simulation, and generic synthesis.

### Clean Temporary Build Files

```bash
make clean
```

Removes the temporary `builds/` directory.

## 6. SKY130 Technology-Mapped Synthesis

The project also supports standalone synthesis using the SKY130 high-density standard-cell library.

Run:

```bash
yosys -s synth/synth.ys \
      -l reports/synthesis/synthesis.log
```

This flow performs:

1. RTL reading and elaboration
2. Generic synthesis
3. ABC technology mapping using SKY130 Liberty
4. Structural checks
5. Mapped netlist generation
6. Cell utilization and area reporting

The generated netlist is stored at:

```text
reports/synthesis/netlists/priority_encoder_mapped.v
```

The standalone mapped netlist is separate from the synthesis output generated by OpenLane.

## 7. Gate-Level Schematic

Generate a graphical schematic of the standalone SKY130-mapped netlist:

```bash
./synth/view_netlist.sh
```

This script uses Yosys and Graphviz to generate:

```text
physical_design/schematics/priority_encoder.dot
physical_design/schematics/priority_encoder.svg
physical_design/schematics/priority_encoder.png
```

The schematic shows standard-cell instances and their signal connections.

## 8. RTL-to-GDSII Flow

The physical implementation uses OpenLane 2 with the SKY130A PDK and `sky130_fd_sc_hd` standard-cell library.

Activate the environment:

```bash
source ~/purple_workspace/tools/openlane_venv/bin/activate
```

Run the complete flow:

```bash
openlane --dockerized \
	 --design-dir reports/rtl-to-gds \
	  flows/openlane2/config.json
```

The OpenLane Classic flow performs:

1. Logic synthesis
2. Floorplanning
3. IO placement
4. Power distribution
5. Global and detailed placement
6. Routing
7. Parasitic extraction and timing-related analysis
8. DRC, LVS, and antenna checks
9. GDSII generation

Clock Tree Synthesis is not applicable because the design contains no clocked elements.

### Physical Verification Results

| Check                          | Result                   |
|--------------------------------|--------------------------|
| OpenLane Classic flow          | Completed — 78/78 stages |
| Design Rule Check (DRC)        | PASS                     |
| Layout Versus Schematic (LVS)  | PASS                     |
| Antenna checks                 | PASS                     |
| GDSII generation               | Completed                |

These results refer to the completed OpenLane run.


### Physical Design Visualization — OpenROAD GUI

The project provides an interactive Bash script, scripts/view_layout.sh, to visualize intermediate physical-design stages generated by the OpenLane 2 flow.

The viewer uses saved OpenLane design states to inspect floorplanning, IO placement, standard-cell placement, and routing without rerunning the complete RTL-to-GDSII flow.

Prerequisites

1. OpenLane 2 with Docker support
2. A previously completed OpenLane RTL-to-GDSII run
3. OpenROAD GUI access through the OpenLane Docker environment
4. Saved state_out.json files from the implementation stages
5. Launch the Layout Viewer

From the priority_encoder project directory, activate the OpenLane Python environment:

```bash
source ~/purple_workspace/tools/openlane_venv/bin/activate
```

Run the viewer:

```bash
./scripts/view_layout.sh
```

The script displays the following interactive menu:

```bash
========== OPENROAD LAYOUT VIEWER ==========
1. Floorplan
2. Floorplan with IO Placement
3. Global Placement
4. Detailed Placement
5. Global Routing
6. Detailed Routing
7. Exit
```

Select stage [1-7]:

Description

1. Stage 13 — Floorplan -- View die boundary, core area and placement rows
2. Stage 24 — IO Placement -- View floorplan with signal pin placement and power-grid structures
3. Stage 27 — Global Placement -- View approximate standard-cell placement
4. Stage 33 — Detailed Placement -- View legally placed standard cells
5. Stage 38 — Global Routing -- Inspect the design after global routing
6. Stage 43 — Detailed Routing -- View placed cells with detailed metal routing
7. Exit -- Close the viewer menu

Viewer Run Directory

The script uses the OpenLane OpenInOpenROAD flow with a separate run tag:

```bash
--run-tag VIEW_LAYOUT
```

This keeps GUI-session outputs separate from the original completed implementation run.

The viewer may create files under:

```bash
reports/rtl-to-gds/runs/VIEW_LAYOUT/
```

The script loads existing physical-design states rather than repeating synthesis, placement, routing, or GDSII generation.


### View GDSII

Open the final GDSII in KLayout:

```bash
klayout <path-to-generated-gds>
```

The GDSII contains the physical geometries, standard cells, metal routing, vias and other layout structures.

## 9. Project Documentation

| Document                    | Description                                   |
|-----------------------------|-----------------------------------------------|
| `docs/specification.md`     | Functional requirements and priority behavior |
| `docs/architecture.md`      | RTL architecture and selection logic          |
| `docs/verification_plan.md` | Verification methodology and results          |
| `docs/integration_guide.md` | Module integration instructions               |

Simulation evidence is available under `reports/simulation/`, and waveform evidence is maintained under `waves/`.

## 10. Known Limitations

- Only `REQ_WIDTH=4` and `REQ_WIDTH=8` have been functionally verified.
- Priority is fixed; round-robin arbitration is not implemented.
- The design does not guarantee fairness or prevent starvation.
- No request buffering or ready/valid handshake is implemented.
- Functional verification primarily covers two-state input values.
- Standalone Yosys technology mapping selected a special-purpose isolation cell; the OpenLane flow performs its own synthesis.
- OpenLane reported warnings relating to fallback timing constraints and virtual-clock handling.
- Dedicated STA constraint development, timing closure, and detailed PPA optimization are outside the current project scope.
- Completion of the RTL-to-GDSII flow does not imply tapeout readiness.

## 11. Summary

The project demonstrates the complete development of a parameterized priority encoder, beginning with synthesizable RTL and independent self-checking verification.

Both supported request-width configurations passed functional verification, and intentional fault injection confirmed that the scoreboard detects incorrect DUT behavior.

The design was synthesized using Yosys, mapped to SKY130 standard cells, and implemented through the OpenLane RTL-to-GDSII flow. Physical verification checks passed, and the resulting GDSII was inspected using KLayout.
