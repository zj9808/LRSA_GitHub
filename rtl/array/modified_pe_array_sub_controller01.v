module modified_pe_array_sub_controller01(
	clk, controller_reset, system_array_width, system_dataflow_controller,
	os_complete, store_complete, 
	input_horizon_controller02, input_vertical_controller02, output_dia_up_controller02, output_dia_down_controller02, os_complete_output_controller02,
	input_horizon_controller03, input_vertical_controller03, output_dia_up_controller03, output_dia_down_controller03, os_complete_output_controller03,
	input_horizon_controller12, input_vertical_controller12, output_dia_up_controller12, output_dia_down_controller12, os_complete_output_controller12,
	input_horizon_controller13, input_vertical_controller13, output_dia_controller13, os_complete_output_controller13
	);

input clk;
input controller_reset;
input [1:0] system_array_width;
input [1:0] system_dataflow_controller;
input os_complete;
input store_complete;

output [1:0] input_horizon_controller02;
output input_vertical_controller02;
output output_dia_up_controller02;
output output_dia_down_controller02;
output os_complete_output_controller02;

output [1:0] input_horizon_controller03;
output input_vertical_controller03;
output output_dia_up_controller03;
output output_dia_down_controller03;
output os_complete_output_controller03;

output [1:0] input_horizon_controller12;
output input_vertical_controller12;
output output_dia_up_controller12;
output output_dia_down_controller12;
output os_complete_output_controller12;

output [1:0] input_horizon_controller13;
output input_vertical_controller13;
output output_dia_controller13;
output os_complete_output_controller13;

reg [1:0] reg_input_horizon_controller02;
reg reg_input_vertical_controller02;
reg reg_output_dia_up_controller02;
reg reg_output_dia_down_controller02;
reg reg_os_complete_output_controller02;


reg [1:0] reg_input_horizon_controller03;
reg reg_input_vertical_controller03;
reg reg_output_dia_up_controller03;
reg reg_output_dia_down_controller03;
reg reg_os_complete_output_controller03;


reg [1:0] reg_input_horizon_controller12;
reg reg_input_vertical_controller12;
reg reg_output_dia_up_controller12;
reg reg_output_dia_down_controller12;
reg reg_os_complete_output_controller12;


reg [1:0] reg_input_horizon_controller13;
reg reg_input_vertical_controller13;
reg reg_output_dia_controller13;
reg reg_os_complete_output_controller13;




REG2 r1( clk, controller_reset, reg_input_horizon_controller02, input_horizon_controller02);
REG1 r2( clk, controller_reset, reg_input_vertical_controller02, input_vertical_controller02);
REG1 r3( clk, controller_reset, reg_output_dia_up_controller02, output_dia_up_controller02);
REG1 r4( clk, controller_reset, reg_output_dia_down_controller02, output_dia_down_controller02);
REG1 r5( clk, controller_reset, reg_os_complete_output_controller02, os_complete_output_controller02);

REG2 r6( clk, controller_reset, reg_input_horizon_controller03, input_horizon_controller03);
REG1 r7( clk, controller_reset, reg_input_vertical_controller03, input_vertical_controller03);
REG1 r8( clk, controller_reset, reg_output_dia_up_controller03, output_dia_up_controller03);
REG1 r9( clk, controller_reset, reg_output_dia_down_controller03, output_dia_down_controller03);
REG1 r10( clk, controller_reset, reg_os_complete_output_controller03, os_complete_output_controller03);

REG2 r11( clk, controller_reset, reg_input_horizon_controller12, input_horizon_controller12);
REG1 r12( clk, controller_reset, reg_input_vertical_controller12, input_vertical_controller12);
REG1 r13( clk, controller_reset, reg_output_dia_up_controller12, output_dia_up_controller12);
REG1 r14( clk, controller_reset, reg_output_dia_down_controller12, output_dia_down_controller12);
REG1 r15( clk, controller_reset, reg_os_complete_output_controller12, os_complete_output_controller12);

REG2 r16( clk, controller_reset, reg_input_horizon_controller13, input_horizon_controller13);
REG1 r17( clk, controller_reset, reg_input_vertical_controller13, input_vertical_controller13);
REG1 r18( clk, controller_reset, reg_output_dia_controller13, output_dia_controller13);
REG1 r19( clk, controller_reset, reg_os_complete_output_controller13, os_complete_output_controller13);

reg [7:0] counter;


always@( posedge clk) begin
	
			case(os_complete)
				1'b1:begin
					if(controller_reset==1)begin
						counter<=8'd0;
					end
					else begin
						case(system_array_width)
							2'b00:begin
								if(counter==8'd0)begin
									reg_os_complete_output_controller02<=0;
									reg_os_complete_output_controller03<=0;
									reg_os_complete_output_controller12<=1;
									reg_os_complete_output_controller13<=1;
									counter<=counter+1;
								end
								else if(counter==8'd2) begin
									reg_os_complete_output_controller02<=1;
									reg_os_complete_output_controller03<=1;
									reg_os_complete_output_controller12<=0;
									reg_os_complete_output_controller13<=0;
									counter<=counter+1;
								end
								else if(counter==8'd4)begin
									reg_os_complete_output_controller02<=1;
									reg_os_complete_output_controller03<=1;
									reg_os_complete_output_controller12<=1;
									reg_os_complete_output_controller13<=1;
									counter<=counter+1;
								end
								else if(counter==8'd6)begin
									reg_os_complete_output_controller02<=1;
									reg_os_complete_output_controller03<=1;
									reg_os_complete_output_controller12<=1;
									reg_os_complete_output_controller13<=1;
									counter<=counter+1;
								end
								else begin
									counter<=counter+1;
								end
							end
							2'b01:begin
								if(counter==8'd0)begin
									reg_os_complete_output_controller02<=0;
									reg_os_complete_output_controller03<=0;
									reg_os_complete_output_controller12<=1;
									reg_os_complete_output_controller13<=1;
									counter<=counter+1;
								end
								else if(counter==8'd2) begin
									reg_os_complete_output_controller02<=1;
									reg_os_complete_output_controller03<=1;
									reg_os_complete_output_controller12<=0;
									reg_os_complete_output_controller13<=0;
									counter<=counter+1;
								end
								else begin
									counter<=counter+1;
								end
							end
							default:begin
								reg_os_complete_output_controller02<=0;
								reg_os_complete_output_controller03<=0;
								reg_os_complete_output_controller12<=0;
								reg_os_complete_output_controller13<=0;
							end
						endcase
					end
				end
				1'b0:begin
					counter<=8'd0;
					reg_os_complete_output_controller02<=1;
					reg_os_complete_output_controller03<=1;
					reg_os_complete_output_controller12<=1;
					reg_os_complete_output_controller13<=1;
					
					case(system_array_width)
						2'b00:begin  //4*4
							reg_input_horizon_controller02<=2'b01;
							reg_input_vertical_controller02<=1'b0;
							reg_output_dia_up_controller02<=1'b0;
							reg_output_dia_down_controller02<=1'b0;

							reg_input_horizon_controller03<=2'b01;
							reg_input_vertical_controller03<=1'b0;
							reg_output_dia_up_controller03<=1'b0;
							reg_output_dia_down_controller03<=1'b0;

							reg_input_horizon_controller12<=2'b01;
							reg_input_vertical_controller12<=1'b1;
							reg_output_dia_up_controller12<=1'b0;
							reg_output_dia_down_controller12<=1'b0;

							reg_input_horizon_controller13<=2'b01;
							reg_input_vertical_controller13<=1'b1;
							reg_output_dia_controller13<=1'b0;
						end
						2'b01:begin   //2*8
							reg_input_horizon_controller02<=2'b11;
							reg_input_vertical_controller02<=1'b0;
							reg_output_dia_up_controller02<=1'b0;
							reg_output_dia_down_controller02<=1'b0;

							reg_input_horizon_controller03<=2'b01;
							reg_input_vertical_controller03<=1'b0;
							reg_output_dia_up_controller03<=1'b0;
							reg_output_dia_down_controller03<=1'b0;

							reg_input_horizon_controller12<=2'b11;
							reg_input_vertical_controller12<=1'b1;
							reg_output_dia_up_controller12<=1'b0;
							reg_output_dia_down_controller12<=1'b0;

							reg_input_horizon_controller13<=2'b01;
							reg_input_vertical_controller13<=1'b1;
							reg_output_dia_controller13<=1'b0;
						end
						2'b10:begin   //1*13
							reg_input_horizon_controller02<=2'b01;
							reg_input_vertical_controller02<=1'b0;
							reg_output_dia_up_controller02<=1'b0;
							reg_output_dia_down_controller02<=1'b1;

							reg_input_horizon_controller03<=2'b01;
							reg_input_vertical_controller03<=1'b0;
							reg_output_dia_up_controller03<=1'b0;
							reg_output_dia_down_controller03<=1'b0;

							reg_input_horizon_controller12<=2'b10;
							reg_input_vertical_controller12<=1'b0;
							reg_output_dia_up_controller12<=1'b0;
							reg_output_dia_down_controller12<=1'b0;

							reg_input_horizon_controller13<=2'b00;
							reg_input_vertical_controller13<=1'b0;
							reg_output_dia_controller13<=1'b0;
						end
					endcase
				end
			endcase
		
end



endmodule