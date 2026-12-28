module REG_for_clk( clk, q);

	input  clk;
	output reg signed q;

	always @( clk )
	begin
		q<=clk;
	end

endmodule
