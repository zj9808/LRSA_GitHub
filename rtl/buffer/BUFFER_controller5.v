module BUFFER_controller5(system_clk, controller_reset, system_complete, system_array_width, system_dataflow_controller, store_complete, os_complete, 
						  address0, power00, power01, power02, power03, state00, state01, state02, state03);

	input system_clk;
	input controller_reset;
	input store_complete;
	input [1:0] system_dataflow_controller;// 00 os, 01 short side, 10 long side
	input [1:0] system_array_width;//00 4*4, 01 2*8, 10 1*13
	input os_complete; //0 not yet, 1 complete
	input system_complete;

	output [5:0] address0;  //address from 63 to 0
	output power00;  //0 active, 1 off
	output power01;
	output power02;
	output power03;
	output state00;  //0 write, 1 read;
	output state01;
	output state02;
	output state03;

	reg [5:0] reg_address0;
	reg reg_power00;
	reg reg_power01;
	reg reg_power02;
	reg reg_power03;
	reg reg_state00;
	reg reg_state01;
	reg reg_state02;
	reg reg_state03;



	REG1 r0( system_clk, controller_reset, reg_power00, power00);
	REG1 r1( system_clk, controller_reset, reg_power01, power01);
	REG1 r2( system_clk, controller_reset, reg_power02, power02);
	REG1 r3( system_clk, controller_reset, reg_power03, power03);
	REG_for_state r4( system_clk, controller_reset, reg_state00, state00);
	REG_for_state r5( system_clk, controller_reset, reg_state01, state01);
	REG_for_state r6( system_clk, controller_reset, reg_state02, state02);
	REG_for_state r7( system_clk, controller_reset, reg_state03, state03);
	REG6 r8( system_clk, controller_reset, reg_address0, address0);


	always@(posedge system_clk) begin
		case({controller_reset,system_complete})
			2'b10:begin
				reg_address0<=6'd0;
				case(system_array_width)// 00 4*4, 01 2*8, 10 1*13
					2'b00:begin
						reg_power00<=0;  //0 active, 1 off
						reg_power01<=0;
						reg_power02<=0;
						reg_power03<=0;
					end
					2'b01:begin
						reg_power00<=0;  //0 active, 1 off
						reg_power01<=0;
						reg_power02<=0;
						reg_power03<=0;
					end
					2'b10:begin
						reg_power00<=0;  //0 active, 1 off
						reg_power01<=0;
						reg_power02<=0;
						reg_power03<=0;
					end
				endcase
				reg_state00<=1;  //0 write, 1 read;
				reg_state01<=1;
				reg_state02<=1;
				reg_state03<=1;
			end
			2'b00:begin
				reg_address0<=reg_address0+6'd1;
				case(system_array_width)
					2'b00:begin  //4*4
						case(system_dataflow_controller)// 00 os, 01 short side, 10 long side
							2'b00:begin
								case(os_complete)
									1'b0:begin	
										reg_state00<=1;  //0 write, 1 read;
										reg_state01<=1;
										reg_state02<=1;
										reg_state03<=1;
									end
									1'b1:begin
										reg_state00<=0;  //0 write, 1 read;
										reg_state01<=0;
										reg_state02<=0;
										reg_state03<=0;
									end
								endcase
							end
							default:begin
								case(store_complete)
									1'b0:begin
										reg_state00<=1;  //0 write, 1 read;
										reg_state01<=1;
										reg_state02<=1;
										reg_state03<=1;
									end
									1'b1:begin
										reg_state00<=0;  //0 write, 1 read;
										reg_state01<=0;
										reg_state02<=0;
										reg_state03<=0;
									end
								endcase
							end
						endcase
					end
					2'b01:begin  //2*8
						case(system_dataflow_controller)// 00 os, 01 short side, 10 long side
							2'b00:begin
								case(os_complete)
									1'b0:begin	
										reg_state00<=1;  //0 write, 1 read;
										reg_state01<=1;
										reg_state02<=1;
										reg_state03<=1;
									end
									1'b1:begin
										reg_state00<=0;  //0 write, 1 read;
										reg_state01<=0;
										reg_state02<=0;
										reg_state03<=0;
									end
								endcase
							end
							default:begin
								case(store_complete)
									1'b0:begin
										reg_state00<=1;  //0 write, 1 read;
										reg_state01<=1;
										reg_state02<=1;
										reg_state03<=1;
									end
									1'b1:begin
										reg_state00<=0;  //0 write, 1 read;
										reg_state01<=0;
										reg_state02<=0;
										reg_state03<=0;
									end
								endcase
							end
						endcase
					end
					2'b10:begin  //1*13
						case(system_dataflow_controller)// 00 os, 01 short side, 10 long side
							2'b00:begin
								case(os_complete)
									1'b0:begin
										reg_state00<=1;  //0 write, 1 read;
										reg_state01<=1;
										reg_state02<=1;
										reg_state03<=1;
									end
									1'b1:begin
										reg_state00<=0;  //0 write, 1 read;
										reg_state01<=0;
										reg_state02<=0;
										reg_state03<=0;
									end
								endcase
							end
							2'b10:begin
								case(store_complete)
									1'b0:begin
										reg_state00<=1;  //0 write, 1 read;
										reg_state01<=1;
										reg_state02<=1;
										reg_state03<=1;
									end
									1'b1:begin
										reg_state00<=0;  //0 write, 1 read;
										reg_state01<=0;
										reg_state02<=0;
										reg_state03<=0;
									end
								endcase
							end
							2'b01:begin
								reg_state00<=1;  //0 write, 1 read;
								reg_state01<=1;
								reg_state02<=1;
								reg_state03<=1;
							end
						endcase
					end
				endcase
			end
		endcase
	end


endmodule