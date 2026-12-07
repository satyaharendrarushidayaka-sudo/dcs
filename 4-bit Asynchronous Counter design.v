module async_counter_4bit(
    input CLK, RESET,
    output reg [3:0] Q
);

always @(negedge RESET or posedge CLK) begin
    if(!RESET)
        Q <= 4'b0000;
    else
        Q <= Q + 1'b1;
end

endmodule
