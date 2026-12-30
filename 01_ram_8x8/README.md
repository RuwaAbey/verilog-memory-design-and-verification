# 8×8 RAM Design and Verification

## Overview

Implementation of an 8×8 Random Access Memory (RAM) using Verilog HDL, with a testbench for functional verification using AMD Xilinx Vivado.

## Specifications

| Parameter | Description |
|---|---|
| Memory depth | 8 locations |
| Data width | 8 bits |
| Memory capacity | 64 bits |
| Valid addresses | 0–7 |
| Reset | Active high |
| Operations | Read and write |
| Testbench clock frequency | 100 MHz |

## Repository Structure

```text
01_ram_8x8/
├── rtl/
│   └── RAM8_8.v
├── tb/
│   └── ram_8_8_tb.v
├── scripts/
│   └── create_project.tcl
├── simulation/
├── build.sh
├── Makefile
└── README.md
```

## Prerequisites

- AMD Xilinx Vivado 2024.2
- GNU Make
- Bash
- Linux

No physical FPGA board is required for behavioral simulation.

## Build and Run

Make the build script executable:

```bash
chmod +x build.sh
```

Generate the Vivado project and open the GUI:

```bash
./build.sh
```

### Available Commands

| Command | Description |
|---|---|
| `./build.sh` | Create and open the project |
| `./build.sh build` | Generate the Vivado project |
| `./build.sh open` | Open the Vivado GUI |
| `./build.sh clean` | Remove generated files |

### Vivado Installation Path

The default installation settings path is:

```text
/tools/Xilinx/Vivado/2024.2/settings64.sh
```

For a different installation location:

```bash
VIVADO_SETTINGS=/path/to/settings64.sh ./build.sh
```

## Build Workflow

```text
build.sh
    |
    v
Vivado Environment Setup
    |
    v
Makefile
    |
    v
create_project.tcl
    |
    v
Vivado Project Generation
    |
    v
Vivado GUI
```

Generated project files are stored in `build/` and excluded from Git.

## Functional Verification

The Verilog testbench provides directed stimulus to evaluate memory operations through behavioral simulation and waveform inspection.

To run the simulation:

1. Execute `./build.sh`.
2. Select **Run Simulation → Run Behavioral Simulation**.
3. Inspect the simulation waveforms and verify the expected memory behavior.

## Simulation Results

Simulation waveform screenshots are stored in the `simulation/` directory.

![8x8 RAM Behavioral Simulation](simulation/waveform.png)

