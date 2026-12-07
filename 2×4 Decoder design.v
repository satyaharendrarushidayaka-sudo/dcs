module decoder_2x4(
    input [1:0] A,
    input EN,
    output reg [3:0] Y
);

always @(*) begin
    if(EN)
        Y = 4'b0001 << A;
    else
        Y = 4'b0000;
end

endmodule
