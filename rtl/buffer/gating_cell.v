module GATING_CELL(clk, power, gated_clk);



	input clk;
	input power;         //0 active, 1 off
	output gated_clk;

	wire latched_power;

	LATCH latch(power, clk, latched_power);
	assign gated_clk=clk||latched_power;



endmodule