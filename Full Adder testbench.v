module tb_full_adder;

reg A, B, Cin;
wire Sum, Cout;

full_adder uut(A, B, Cin, Sum, Cout);

integer i;

initial begin
    $monitor("A=%b B=%b Cin=%b Sum=%b Cout=%b",
    A, B, Cin, Sum, Cout);

    for(i=0; i<8; i=i+1) begin
        {A,B,Cin}=i;
        #10;
    end

    $finish;
end

endmodule
