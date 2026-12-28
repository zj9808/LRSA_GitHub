// Data buffer shared by all 22 positions (a0-a7, b0-b7, b9, b10, b12-b15).
// Reset clears every word; test data is loaded by the testbench.
module BUFFER(clk, reset, controller_reset, power, state, address, write_in_data, write_out_data, dummy_out);

	input clk;
	input reset;             //1 reset
	input controller_reset;
	input power;             //0 active, 1 off
	input state;             //0 write, 1 read
	input [5:0] address;     //0 to 62

	input signed [15:0] write_in_data;
	output signed [15:0] write_out_data;
	output dummy_out;        //keeps the bank from being optimised away

	reg signed [15:0] bank[62:0];
	reg signed [15:0] reg_write_out_data;
	wire gated_clk;
	wire temp;
	integer i;

	assign temp=power||reset;

	GATING_CELL clk_gate(clk, power, gated_clk);
	REG1 dummy_reg(clk, temp, bank[61][0], dummy_out);
	REG16 out(clk, temp, reg_write_out_data, write_out_data);

	always@(posedge gated_clk) begin
		if(reset && !controller_reset) begin
			for(i=0;i<63;i=i+1) bank[i]<=16'd0;
			reg_write_out_data<=16'd0;
		end
		else if(state) begin  //read
			reg_write_out_data<=bank[address];
		end
		else begin            //write
			bank[address]<=write_in_data;
			reg_write_out_data<=16'd0;
		end
	end

endmodule