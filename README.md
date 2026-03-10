# Pipelined MIPS32 Processor Architecture

### Project Context
*This repository contains the complete RTL (Register-Transfer Level) design and implementation of a 32-bit Pipelined MIPS Processor. Designed in Verilog, this architecture features full hazard resolution and data forwarding, and is benchmarked using complex assembly-level video processing algorithms.*

## System Overview
This project implements a classic 5-stage MIPS pipeline (Instruction Fetch, Instruction Decode, Execute, Memory Access, Write Back). The architecture is designed to handle control hazards and data dependencies dynamically, ensuring high throughput without requiring compiler-level `NOP` insertions. 

To validate the processor's performance and accuracy, it executes a **Variable Block Size Motion Estimation (VBSME)** algorithm written in native MIPS assembly (`vbsme_final.s`), which calculates the optimal frame window offsets for video compression.

## Hardware Architecture & Subsystems
The processor is constructed from modular Verilog components, allowing for strict timing control and clear signal routing:
* **Pipeline Registers:** Dedicated boundary registers (`IF_ID`, `ID_EX`, `EX_MEM`, `MEM_WB`) to isolate stage logic and propagate control signals.
* **Hazard Detection Unit:** Monitors register allocation in the Decode stage to identify load-use data hazards, triggering pipeline stalls when necessary.
* **Data Forwarding Unit:** Intercepts execution and memory-stage outputs, dynamically routing data back to the ALU to resolve Read-After-Write (RAW) data dependencies.
* **ALU & Execution:** A 32-bit Arithmetic Logic Unit capable of standard arithmetic, logical, and shift operations, controlled by a dedicated `ALUMux`.
* **Memory Architecture:** Split `InstructionMemory` and `DataMemory` modules, simulated with pre-loaded `.mem` files to establish the initial program state.

## Tech Stack & Languages
* **Hardware Description:** Verilog (RTL design, testbenches, and module instantiation)
* **Software Workload:** MIPS Assembly (`vbsme_final.s` and `private_testcases_d2l.s`)
* **Memory Management:** Java (`InstructionReader.java`, `MemoryReader.java`) utilized for hex-to-binary memory file parsing and initialization.

## Application Workload: VBSME
Instead of running arbitrary arithmetic tests, this processor's computational accuracy is validated against a **Variable Block Size Motion Estimation** algorithm. 
* The assembly script (`vbsme_final.s`) searches a reference frame to find the closest matching pixel block for a target window.
* It calculates the Sum of Absolute Differences (SAD) across multiple test cases, heavily utilizing branch logic, nested loops, and continuous memory access.
* Successfully executing this algorithm proves the processor's ability to handle high-density data workloads and complex spatial calculations without pipeline failure.

## Simulation & Deployment
The repository includes a top-level testbench (`Top_Level_tb.v`) for behavioral simulation.

**To run the simulation:**
1. Initialize the memory modules using `instruction_mem_final.mem` and `data_memory.mem`.
2. Compile the Verilog modules utilizing a standard HDL simulator (e.g., ModelSim, Vivado).
3. Execute `Top_Level_tb.v` to observe the pipeline state and verify the VBSME memory outputs against expected SAD calculations.
