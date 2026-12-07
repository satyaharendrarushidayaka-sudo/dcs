module tb_async_counter_4bit;

reg CLK, RESET;
wire [3:0] Q;

async_counter_4bit uut(CLK, RESET, Q);

always #5 CLK = ~CLK;

initial begin
    CLK=0;
    RESET=0;

    $monitor("Time=%0t RESET=%b CLK=%b Q=%b",
    $time, RESET, CLK, Q);

    #10 RESET=1;
    #180 RESET=0;
    #10 RESET=1;
    #50;

    $finish;
end

endmodule
