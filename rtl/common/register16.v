module REG16( clk, rst, d, q);

	input  clk, rst;
	input signed [15:0]d;
	output reg signed [15:0]q;

	always @(  posedge clk )
	begin
		if (rst==1) q<=0;
		else q<=d;
	end

endmodule
