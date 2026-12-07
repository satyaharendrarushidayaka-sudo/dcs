module logic_gates(
    input A, B,
    output AND_out, OR_out, NOT_out,
    output NAND_out, NOR_out, XOR_out, XNOR_out
);

assign AND_out  = A & B;
assign OR_out   = A | B;
assign NOT_out  = ~A;
assign NAND_out = ~(A & B);
assign NOR_out  = ~(A | B);
assign XOR_out  = A ^ B;
assign XNOR_out = ~(A ^ B);

endmodule
