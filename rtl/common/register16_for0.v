module REG16_FOR0( clk, q);

	input  clk;
	output reg signed [15:0]q;

	always @(  posedge clk )
	begin
		q<=16'd0;
	end

endmodule