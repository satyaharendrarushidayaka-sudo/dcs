module tb_JK_FF;

reg J, K, CLK;
wire Q, Qbar;

JK_FF uut(J, K, CLK, Q, Qbar);

always #5 CLK = ~CLK;

initial begin
    CLK=0;
    J=0; K=0;

    $monitor("J=%b K=%b CLK=%b Q=%b Qbar=%b",
    J,K,CLK,Q,Qbar);

    #10 J=0; K=0;
    #10 J=0; K=1;
    #10 J=1; K=0;
    #10 J=1; K=1;
    #10 J=1; K=1;
    #10;

    $finish;
end

endmodule
