module REG_for_state( clk, rst, d, q);

	input  clk, rst;
	input signed d;
	output reg signed q;

	always @(  posedge clk )
	begin
		if (rst==1) q<=1;
		else q<=d;
	end

endmodule
