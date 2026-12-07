module comparator_4bit(
    input [3:0] A, B,
    output Greater, Equal, Less
);

assign Greater = (A > B);
assign Equal   = (A == B);
assign Less    = (A < B);

endmodule
