`timescale 1ns / 1ps

module folded_pipeline (
    input wire clk,
    input wire a,
    input wire b,
    output reg out
);
    reg a_reg;
    reg b_reg;

    always @(posedge clk) begin
        a_reg <= a;
        b_reg <= b;
    end

    wire n1, n2, n3, comb_out;

    // Total delay = 0.2 + 0.2 + 0.3 + 0.3 = 1.0 ns
    assign #0.2 n1 = ~a_reg;
    assign #0.2 n2 = ~n1;
    assign #0.3 n3 = ~n2;
    assign #0.3 comb_out = n3 ^ b_reg;

    // Output register
    always @(posedge clk) begin
        out <= comb_out;
    end
endmodule
