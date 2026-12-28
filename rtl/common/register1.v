module REG1( clk, rst, d, q);

	input  clk, rst;
	input  d;
	output reg  q;

	always @(  posedge clk )
	begin
		if (rst==1) q<=0;
		else q<=d;
	end

endmodule
