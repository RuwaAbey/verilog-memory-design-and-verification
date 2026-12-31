# Synchronous FIFO Design and Verification

## Overview

Implementation of a synchronous FIFO using Verilog HDL
to transfer data between a producer and a consumer
operating at different processing rates.

## Architecture

Module A → FIFO → Module B

- Module A produces data every clock cycle.
- The FIFO buffers incoming data.
- Module B uses a three-state FSM to request data
  every third clock cycle.

## Specifications

| Parameter | Value |
|---|---|
| Memory depth | 8 locations |
| Usable capacity | 7 elements |
| Data width | 8 bits |
| Clock frequency | 100 MHz (simulation) |
| FIFO type | Synchronous |
| Reset | Active-high synchronous |
| Status signals | Full, Empty |

## Build and Run

Requirements: Vivado 2024.2, GNU Make, Bash and Linux.

```bash
./build.sh
```

| Command | Description |
|---|---|
| `./build.sh` | Generate and open the project |
| `./build.sh build` | Generate the Vivado project |
| `./build.sh open` | Open Vivado |
| `./build.sh clean` | Remove generated files |

## Simulation

Run Behavioral Simulation in Vivado to observe FIFO
read/write operations and FSM-controlled data transfer.

![FIFO Simulation](simulation/waveform.png)


