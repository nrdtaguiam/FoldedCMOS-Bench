`timescale 1ns / 1ps

module traditional_pipeline (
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

    // Total delay = 1.0 + 1.0 + 1.5 + 1.5 = 5.0 ns for the 'a' path
    assign #1.0 n1 = ~a_reg;
    assign #1.0 n2 = ~n1;
    assign #1.5 n3 = ~n2;
    assign #1.5 comb_out = n3 ^ b_reg;

    // Output register
    always @(posedge clk) begin
        out <= comb_out;
    end
endmodule
