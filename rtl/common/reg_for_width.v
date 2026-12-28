module REG_for_width( clk, d, q);

	input  clk;
	input  [1:0] d;
	output reg  [1:0] q;

	always @(  posedge clk )
	begin
		q<=d;
	end

endmodule
