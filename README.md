# FIFO-verilog
# 4×8 Synchronous FIFO using Verilog

## Description

Designed and verified a 4×8 synchronous FIFO using Verilog HDL.

The FIFO can store four 8-bit data values and follows the First-In First-Out (FIFO) principle.

## Features

- 4-depth FIFO
- 8-bit data width
- Read and write pointers
- FIFO count tracking
- Full and empty status flags
- Synchronous read/write operation
- Reset functionality
- Verilog testbench for functional verification
- Simulation and waveform analysis

## Project Structure

- `RTL/` – FIFO RTL design
- `Testbench/` – Verilog testbench
- `Waveforms/` – Simulation waveform
- `README.md` – Project documentation


- ## Post-Synthesis Schematic

The following schematic shows the synthesized gate-level representation of the 4×8 FIFO design generated using Xilinx Vivado.

## Tools Used

- Verilog HDL
- Xilinx Vivado

## Verification

The testbench verifies:
- Reset operation
- Writing data into FIFO
- Reading data from FIFO
- FIFO ordering
- Full and empty conditions
