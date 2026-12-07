module SISO_4bit(
    input CLK, RESET, SI,
    output SO
);

reg [3:0] Q;

always @(posedge CLK or posedge RESET) begin
    if(RESET)
        Q <= 4'b0000;
    else
        Q <= {Q[2:0], SI};
end

assign SO = Q[3];

endmodule
