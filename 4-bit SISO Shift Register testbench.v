module tb_SISO_4bit;

reg CLK, RESET, SI;
wire SO;

SISO_4bit uut(CLK, RESET, SI, SO);

always #5 CLK = ~CLK;

initial begin
    CLK=0;
    RESET=1;
    SI=0;

    $monitor("Time=%0t RESET=%b SI=%b SO=%b",
    $time, RESET, SI, SO);

    #10 RESET=0;

    SI=1; #10;
    SI=0; #10;
    SI=1; #10;
    SI=1; #10;
    SI=0; #10;
    SI=0; #10;

    $finish;
end

endmodule
