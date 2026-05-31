#!/bin/bash

echo "Compiling synchronous Verilog files..."
iverilog -o sim_clk_executable traditional_pipeline.v folded_pipeline.v tb_logic_folding.v

if [ $? -eq 0 ]; then
    echo "Compilation successful. Running simulation..."
    vvp sim_clk_executable
else
    echo "Compilation failed."
    exit 1
fi
