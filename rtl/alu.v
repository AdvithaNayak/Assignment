
module alu (
	input wire clk,
	input wire [7:0] a, b,
	output wire [7:0] result
);
	wire [7:0] temp;
	wire unused_net;
	assign temp = a + b;   // 'unused_net' is declared but never used
endmodule
