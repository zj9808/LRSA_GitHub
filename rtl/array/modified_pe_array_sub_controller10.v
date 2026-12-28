module modified_pe_array_sub_controller10(
	clk, controller_reset, system_array_width, system_dataflow_controller,
	os_complete, store_complete,
	input_horizon_controller20, input_vertical_controller20, output_dia_up_controller20, output_dia_down_controller20, os_complete_output_controller20,
	input_horizon_controller21, input_vertical_controller21, output_dia_up_controller21, output_dia_down_controller21, os_complete_output_controller21,
	input_horizon_controller30, input_vertical_controller30, output_dia_up_controller30, output_dia_down_controller30, os_complete_output_controller30,
	input_horizon_controller31, input_vertical_controller31, output_dia_controller31, os_complete_output_controller31, mux_for_pe20_controller
	);

input clk;
input controller_reset;
input [1:0] system_array_width;
input [1:0] system_dataflow_controller;

input os_complete;
input store_complete;


output [1:0] input_horizon_controller20;
output input_vertical_controller20;
output output_dia_up_controller20;
output output_dia_down_controller20;
output os_complete_output_controller20;

output [1:0] input_horizon_controller21;
output input_vertical_controller21;
output output_dia_up_controller21;
output output_dia_down_controller21;
output os_complete_output_controller21;

output [1:0] input_horizon_controller30;
output input_vertical_controller30;
output output_dia_up_controller30;
output output_dia_down_controller30;
output os_complete_output_controller30;

output [1:0] input_horizon_controller31;
output input_vertical_controller31;
output output_dia_controller31;
output os_complete_output_controller31;

output mux_for_pe20_controller;

reg [1:0] reg_input_horizon_controller20;
reg reg_input_vertical_controller20;
reg reg_output_dia_up_controller20;
reg reg_output_dia_down_controller20;
reg reg_os_complete_output_controller20;

reg [1:0] reg_input_horizon_controller21;
reg reg_input_vertical_controller21;
reg reg_output_dia_up_controller21;
reg reg_output_dia_down_controller21;
reg reg_os_complete_output_controller21;

reg [1:0] reg_input_horizon_controller30;
reg reg_input_vertical_controller30;
reg reg_output_dia_up_controller30;
reg reg_output_dia_down_controller30;
reg reg_os_complete_output_controller30;

reg [1:0] reg_input_horizon_controller31;
reg reg_input_vertical_controller31;
reg reg_output_dia_controller31;
reg reg_os_complete_output_controller31;

reg reg_mux_for_pe20_controller;


REG2 r1( clk, controller_reset, reg_input_horizon_controller20, input_horizon_controller20);
REG1 r2( clk, controller_reset, reg_input_vertical_controller20, input_vertical_controller20);
REG1 r3( clk, controller_reset, reg_output_dia_up_controller20, output_dia_up_controller20);
REG1 r4( clk, controller_reset, reg_output_dia_down_controller20, output_dia_down_controller20);
REG1 r5( clk, controller_reset, reg_os_complete_output_controller20, os_complete_output_controller20);

REG2 r6( clk, controller_reset, reg_input_horizon_controller21, input_horizon_controller21);
REG1 r7( clk, controller_reset, reg_input_vertical_controller21, input_vertical_controller21);
REG1 r8( clk, controller_reset, reg_output_dia_up_controller21, output_dia_up_controller21);
REG1 r9( clk, controller_reset, reg_output_dia_down_controller21, output_dia_down_controller21);
REG1 r10( clk, controller_reset, reg_os_complete_output_controller21, os_complete_output_controller21);


REG2 r11( clk, controller_reset, reg_input_horizon_controller30, input_horizon_controller30);
REG1 r12( clk, controller_reset, reg_input_vertical_controller30, input_vertical_controller30);
REG1 r13( clk, controller_reset, reg_output_dia_up_controller30, output_dia_up_controller30);
REG1 r14( clk, controller_reset, reg_output_dia_down_controller30, output_dia_down_controller30);
REG1 r15( clk, controller_reset, reg_os_complete_output_controller30, os_complete_output_controller30);


REG2 r16( clk, controller_reset, reg_input_horizon_controller31, input_horizon_controller31);
REG1 r17( clk, controller_reset, reg_input_vertical_controller31, input_vertical_controller31);
REG1 r18( clk, controller_reset, reg_output_dia_controller31, output_dia_controller31);
REG1 r19( clk, controller_reset, reg_os_complete_output_controller31, os_complete_output_controller31);


REG1 r20( clk, controller_reset, reg_mux_for_pe20_controller, mux_for_pe20_controller);

reg [7:0] counter;

always@( posedge clk) begin
	
			case(os_complete)
				1'b1:begin
					reg_mux_for_pe20_controller<=1'b1;
					if(controller_reset==1)begin
						counter<=8'd0;
					end
					else begin
						case(system_array_width)
							2'b00:begin
								if(counter==8'd0)begin
									reg_os_complete_output_controller20<=1;
									reg_os_complete_output_controller21<=1;
									reg_os_complete_output_controller30<=1;
									reg_os_complete_output_controller31<=1;
									counter<=counter+1;
								end
								if(counter==8'd2) begin
									reg_os_complete_output_controller20<=1;
									reg_os_complete_output_controller21<=1;
									reg_os_complete_output_controller30<=1;
									reg_os_complete_output_controller31<=1;
									counter<=counter+1;
								end
								else if(counter==8'd4)begin
									reg_os_complete_output_controller20<=0;
									reg_os_complete_output_controller21<=0;
									reg_os_complete_output_controller30<=1;
									reg_os_complete_output_controller31<=1;
									counter<=counter+1;
								end
								else if(counter==8'd6)begin
									reg_os_complete_output_controller20<=1;
									reg_os_complete_output_controller21<=1;
									reg_os_complete_output_controller30<=0;
									reg_os_complete_output_controller31<=0;
									counter<=counter+1;
								end
								else begin
									counter<=counter+1;
								end
							end
							2'b01:begin
								if(counter==8'd0)begin
									reg_os_complete_output_controller20<=0;
									reg_os_complete_output_controller21<=0;
									reg_os_complete_output_controller30<=1;
									reg_os_complete_output_controller31<=1;
									counter<=counter+1;
								end
								else if(counter==8'd2) begin
									reg_os_complete_output_controller20<=1;
									reg_os_complete_output_controller21<=1;
									reg_os_complete_output_controller30<=0;
									reg_os_complete_output_controller31<=0;
									counter<=counter+1;
								end
								else begin
									counter<=counter+1;
								end
							end
							default:begin
								reg_os_complete_output_controller20<=0;
								reg_os_complete_output_controller21<=0;
								reg_os_complete_output_controller30<=0;
								reg_os_complete_output_controller31<=0;
							end
						endcase
					end
				end
				1'b0:begin
					counter<=8'd0;
					reg_os_complete_output_controller20<=1;
					reg_os_complete_output_controller21<=1;
					reg_os_complete_output_controller30<=1;
					reg_os_complete_output_controller31<=1;
					case(system_dataflow_controller)
						2'b01:begin
							reg_mux_for_pe20_controller<=1'b0;
						end
						default:begin
							reg_mux_for_pe20_controller<=1'b1;
						end
					endcase
					case(system_array_width)
						2'b00:begin  //4*4
							reg_input_horizon_controller20<=2'b01;
							reg_input_vertical_controller20<=1'b1;
							reg_output_dia_up_controller20<=1'b0;
							reg_output_dia_down_controller20<=1'b0;

							reg_input_horizon_controller21<=2'b01;
							reg_input_vertical_controller21<=1'b1;
							reg_output_dia_up_controller21<=1'b0;
							reg_output_dia_down_controller21<=1'b0;

							reg_input_horizon_controller30<=2'b01;
							reg_input_vertical_controller30<=1'b1;
							reg_output_dia_up_controller30<=1'b0;
							reg_output_dia_down_controller30<=1'b0;

							reg_input_horizon_controller31<=2'b01;
							reg_input_vertical_controller31<=1'b1;
							reg_output_dia_controller31<=1'b0;

							
						end
						2'b01:begin   //2*8
							reg_input_horizon_controller20<=2'b10;
							reg_input_vertical_controller20<=1'b0;
							reg_output_dia_up_controller20<=1'b1;
							reg_output_dia_down_controller20<=1'b0;

							reg_input_horizon_controller21<=2'b10;
							reg_input_vertical_controller21<=1'b0;
							reg_output_dia_up_controller21<=1'b0;
							reg_output_dia_down_controller21<=1'b0;

							reg_input_horizon_controller30<=2'b10;
							reg_input_vertical_controller30<=1'b1;
							reg_output_dia_up_controller30<=1'b1;
							reg_output_dia_down_controller30<=1'b0;

							reg_input_horizon_controller31<=2'b10;
							reg_input_vertical_controller31<=1'b1;
							reg_output_dia_controller31<=1'b0;

							
						end
						2'b10:begin   //1*13
							reg_input_horizon_controller20<=2'b00;
							reg_input_vertical_controller20<=1'b0;
							reg_output_dia_up_controller20<=1'b0;
							reg_output_dia_down_controller20<=1'b0;

							reg_input_horizon_controller21<=2'b00;
							reg_input_vertical_controller21<=1'b0;
							reg_output_dia_up_controller21<=1'b0;
							reg_output_dia_down_controller21<=1'b0;

							reg_input_horizon_controller30<=2'b10;
							reg_input_vertical_controller30<=1'b0;
							reg_output_dia_up_controller30<=1'b0;
							reg_output_dia_down_controller30<=1'b0;

							reg_input_horizon_controller31<=2'b10;
							reg_input_vertical_controller31<=1'b0;
							reg_output_dia_controller31<=1'b0;

							
						end
					endcase
				end
			endcase
		
end
endmodule


