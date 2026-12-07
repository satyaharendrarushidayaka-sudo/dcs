module tb_decoder_2x4;

reg [1:0] A;
reg EN;
wire [3:0] Y;

decoder_2x4 uut(A, EN, Y);

integer i;

initial begin
    $monitor("EN=%b A=%b Y=%b", EN, A, Y);

    EN=1;
    for(i=0; i<4; i=i+1) begin
        A=i;
        #10;
    end

    EN=0;
    A=2'b00;
    #10;

    $finish;
end

endmodule
