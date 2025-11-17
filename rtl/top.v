
module top;
	wire [7:0] x, y, z;
	wire clk;
	alu u1 (
	.clk(clk),
	.a(x),
	.b(y),
	.result(z)
	);
	alu u2 (
	.clk(clk),
	.a(x),
	.b(),		// <-- Unconnected input
	.result()	// <-- Unconnected output


	);
endmodule
