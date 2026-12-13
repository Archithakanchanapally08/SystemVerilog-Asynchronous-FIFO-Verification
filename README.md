## Project Overview
Designed and verified a parameterized asynchronous FIFO using Verilog RTL and SystemVerilog. The FIFO supports independent read and write clock domains for reliable data transfer between asynchronous domains.

## Key Features
- Designed an 8-bit wide, 16-depth asynchronous FIFO.
- Implemented independent read and write clock domains.
- Verified FIFO read/write operations and full/empty flag conditions.
- Developed a SystemVerilog testbench with separate read and write agents.
- Implemented generators, BFMs, monitors, scoreboard, and functional coverage.

## Verification Results
- Functional Coverage: **100%**
- Verified read/write operations and FIFO status conditions.
- Checked data integrity using the scoreboard.

## Tools & Technologies
- **HDL:** Verilog
- **Verification Language:** SystemVerilog
- **Simulation Tool:** QuestaSim / ModelSim and Synopsys

## Testbench Architecture
The testbench architecture is available in [`asynch_fifo_tb_arch.pdf`](asynch_fifo_tb_arch.pdf).

## Author
**Architha Kanchanapally**

[GitHub](https://github.com/Archithakanchanapally08) | [LinkedIn](https://www.linkedin.com/in/archithakanchanapally/)
