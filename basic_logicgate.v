// 2026,11,25, author aixda

// 反向器

module inv(
A,
Y
);
input A;
output Y;

assign Y=~A;

endmodule


//------testbench of inv ------//
module inv_tb;
inv inv()
endmodule