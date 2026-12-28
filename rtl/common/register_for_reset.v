module REG_for_reset( clk, d, q);

	input  clk;
	input  d;
	output reg q;

	always @( posedge  clk )
	begin
		q<=d;
	end

endmodule
