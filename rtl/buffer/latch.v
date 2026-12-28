module LATCH (D, clk, Q); 
input D, clk; 
output reg Q; 
	always @(D, clk) begin
		if (clk) 
			Q = D; 
	end
	

endmodule 