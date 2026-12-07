module tb_mux_8x1;

reg [7:0] I;
reg [2:0] S;
wire Y;

mux_8x1 uut(I, S, Y);

integer i;

initial begin
    I = 8'b10110101;

    $monitor("I=%b S=%b Y=%b", I, S, Y);

    for(i=0; i<8; i=i+1) begin
        S=i;
        #10;
    end

    $finish;
end

endmodule
