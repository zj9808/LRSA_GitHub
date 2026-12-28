module REG_for_dataflow( clk, d, q);

	input  clk;
	input signed [1:0]d;
	output reg signed [1:0]q;

	always @(  posedge clk )
	begin
		q<=d;
	end

endmodule
