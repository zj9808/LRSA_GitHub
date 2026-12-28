module REG_for_MAC( clk, rst, enable, d, q);

	input  clk, rst;
	input enable;
	input signed [15:0]d;
	output reg signed [15:0]q;
	reg signed [15:0] temp;

	always @(  posedge clk )
	begin
		case({rst, enable})

			2'b00:begin
				q<=temp;
			end

			2'b01:begin
				temp<=d;
				q<=d;
			end

			2'b10:begin
				temp<=16'b0000000000000000;
				q<=16'b0000000000000000;
			end

			2'b11:begin
				temp<=16'b0000000000000000;
				q<=16'b0000000000000000;
			end

		endcase
	end

endmodule
