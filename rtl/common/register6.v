module REG6( clk, rst, d, q);

	input  clk, rst;
	input signed [5:0]d;
	output reg signed [5:0]q;

	always @(  posedge clk )
	begin
		if (rst==1) q<=0;
		else q<=d;
	end

endmodule
