module tb_logic_gates;

reg A, B;
wire AND_out, OR_out, NOT_out;
wire NAND_out, NOR_out, XOR_out, XNOR_out;

logic_gates uut(
    A, B, AND_out, OR_out, NOT_out,
    NAND_out, NOR_out, XOR_out, XNOR_out
);

initial begin
    $monitor("A=%b B=%b AND=%b OR=%b NOT=%b NAND=%b NOR=%b XOR=%b XNOR=%b",
    A,B,AND_out,OR_out,NOT_out,NAND_out,NOR_out,XOR_out,XNOR_out);

    A=0; B=0; #10;
    A=0; B=1; #10;
    A=1; B=0; #10;
    A=1; B=1; #10;

    $finish;
end

endmodule
