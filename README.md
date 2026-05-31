# Logic Folding Timing Simulation

This project is a Verilog-based simulation designed to demonstrate the timing benefits and Maximum Operating Frequency (Fmax) advantages of **Logic Folding** (a technique popularized by Huawei) compared to a traditional flat physical layout. 

By modeling logic delays parametrically, this repository illustrates how reducing wire length through 3D or vertical layout folding directly alleviates critical path delays, eliminates setup violations, and allows a circuit to be clocked at much higher frequencies.

## Project Overview

In standard flat VLSI physical layouts, logic gates placed far apart suffer from parasitic RC delays due to long interconnect wires. "Logic Folding" reduces these wire lengths by folding the layout vertically or optimally packing logic blocks, severely cutting down on propagation delay.

This repository models a synchronous logic pipeline using two identical logical structures with completely different physical delay profiles:
1. **Traditional Pipeline (`traditional_pipeline.v`)**: Represents a flat layout with long-wire parasitic RC delays (5 ns total combinational delay).
2. **Folded Pipeline (`folded_pipeline.v`)**: Represents a folded layout with significantly reduced wire lengths (1 ns total combinational delay).

The testbench drives a high-frequency **4 ns clock (250 MHz)** through both pipelines. Because the traditional pipeline has a 5 ns delay, it suffers from **setup violations** and samples outdated/metastable data. The folded pipeline, having only 1 ns of delay, comfortably meets the setup time requirements and captures the data perfectly.

## File Structure
- `traditional_pipeline.v`: Synchronous Verilog module modeling a long critical path with traditional wire delays.
- `folded_pipeline.v`: Synchronous Verilog module modeling the same combinatorial logic but with minimized wire delays to simulate Logic Folding.
- `tb_logic_folding.v`: The main testbench that generates the system clock, synchronized stimulus data, instantiates both pipelines, and monitors their outputs.
- `run_sim.sh`: A Bash script to automate compiling and executing the simulation via Icarus Verilog.

## Prerequisites
To compile and run this simulation, you will need the following installed on a Linux environment or Windows Subsystem for Linux (WSL):
- **Icarus Verilog (`iverilog`)**: For compiling the Verilog code.
- **GTKWave (`gtkwave`)**: For viewing the generated Value Change Dump (VCD) waveform traces.

## How to Run

1. Open your terminal (or WSL).
2. Clone this repository and navigate to the project directory.
3. Ensure the run script is executable:
   ```bash
   chmod +x run_sim.sh
   ```
4. Execute the simulation:
   ```bash
   ./run_sim.sh
   ```
   *(If you are running from Windows PowerShell via WSL, use `wsl bash run_sim.sh`)*

5. You should see output in your terminal indicating the compilation status and the simulated time ticks where the traditional output captures outdated data compared to the folded output.

## Viewing Results in GTKWave
The simulation automatically dumps waveform traces into a file named `sim_dump_clk.vcd`. You can visually inspect the clock, stimulus, and outputs by launching GTKWave:

```bash
gtkwave sim_dump_clk.vcd
```
*(If on Windows via WSL: `wsl gtkwave sim_dump_clk.vcd`)*

### What to look for in the waveforms:
- Expand the `tb_logic_folding` module in the SST window.
- Append `clk`, inputs `a` and `b`, and the outputs `out_trad` and `out_fold`.
- Observe how data inputs transition on the negative edge of the clock.
- **Setup Violation**: Notice at the positive edge of the clock that `out_fold` accurately captures the new logic state, while `out_trad` fails to update in time and captures the previous cycle's outdated data due to its 5 ns propagation delay failing the 4 ns clock period.

## License
MIT License. Feel free to use this as an educational tool for understanding physical layout impacts on digital timing analysis.
