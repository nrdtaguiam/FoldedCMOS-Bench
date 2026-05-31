`timescale 1ns / 1ps

module tb_logic_folding;

    reg clk;
    reg a;
    reg b;
    wire out_trad;
    wire out_fold;

    traditional_pipeline u_trad (
        .clk(clk),
        .a(a),
        .b(b),
        .out(out_trad)
    );

    folded_pipeline u_fold (
        .clk(clk),
        .a(a),
        .b(b),
        .out(out_fold)
    );

    // Clock generation: 4 ns period (2 ns high, 2 ns low)
    initial begin
        clk = 0;
        forever #2 clk = ~clk;
    end

    initial begin
        $dumpfile("sim_dump_clk.vcd");
        $dumpvars(0, tb_logic_folding);

        a = 0; b = 0;
        
        // Wait for first negedge to start applying data
        @(negedge clk);
        
        $display("Time: %0t | Applying inputs a=1, b=1", $time);
        a = 1; b = 1;

        @(negedge clk);
        $display("Time: %0t | Applying inputs a=1, b=0", $time);
        a = 1; b = 0;

        @(negedge clk);
        $display("Time: %0t | Applying inputs a=0, b=1", $time);
        a = 0; b = 1;
        
        @(negedge clk);
        $display("Time: %0t | Applying inputs a=1, b=1", $time);
        a = 1; b = 1;
        
        @(negedge clk);
        $display("Time: %0t | Applying inputs a=0, b=0", $time);
        a = 0; b = 0;

        #20;
        $finish;
    end

    // Monitor
    always @(negedge clk) begin
        $display("Time: %0t | Captured values -> trad_out: %b | fold_out: %b", $time, out_trad, out_fold);
    end

endmodule
