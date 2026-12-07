module tb_encoder_8x3;

reg [7:0] D;
wire [2:0] Y;

encoder_8x3 uut(D, Y);

integer i;

initial begin
    $monitor("D=%b Y=%b", D, Y);

    for(i=0; i<8; i=i+1) begin
        D=1 << i;
        #10;
    end

    $finish;
end

endmodule
