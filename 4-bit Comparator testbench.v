module tb_comparator_4bit;

reg [3:0] A, B;
wire Greater, Equal, Less;

comparator_4bit uut(A, B, Greater, Equal, Less);

initial begin
    $monitor("A=%d B=%d Greater=%b Equal=%b Less=%b",
    A, B, Greater, Equal, Less);

    A=4; B=2; #10;
    A=3; B=3; #10;
    A=1; B=9; #10;
    A=15; B=0; #10;
    A=0; B=15; #10;

    $finish;
end

endmodule
