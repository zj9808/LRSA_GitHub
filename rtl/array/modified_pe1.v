module MODIFIED_PE1 ( clk, rst, os_complete, store_complete, enable, dataflow_controller,
					 input_horizon_controller, input_vertical_controller, output_dia_up_controller,
					 output_dia_down_controller, wire_input_left, wire_input_right, wire_input_up,
					 wire_input_buffer, wire_input_dia_left_above, wire_input_dia_left_down,
					 wire_output_horizon, wire_output_down, 
					 wire_output_dia_right_down, wire_output_dia_right_up, os_complete_output_controller);

//common signals
	input clk;
	input rst;
	input os_complete;
	input store_complete;
	input enable;

//input data
	input signed [15:0] wire_input_left;
	input signed [15:0] wire_input_right;
	input signed [15:0] wire_input_up;
	input signed [15:0] wire_input_buffer;
	input signed [15:0] wire_input_dia_left_above;	
	input signed [15:0] wire_input_dia_left_down;

//output data
	output signed [15:0] wire_output_horizon;
	output signed [15:0] wire_output_down;
	output signed [15:0] wire_output_dia_right_down;
	output signed [15:0] wire_output_dia_right_up;


//input controller
	input [1:0] dataflow_controller;
	input [1:0] input_horizon_controller;
	input input_vertical_controller;
	input output_dia_up_controller;
	input output_dia_down_controller;
	input os_complete_output_controller;



//input controller
	wire wire_in_mux1_controller;
	wire wire_in_mux2_controller;
	wire wire_in_mux3_controller;
	wire wire_in_mux4_controller;
	reg reg_in_mux1_controller;
	reg reg_in_mux2_controller;
	reg reg_in_mux3_controller;
	reg reg_in_mux4_controller;

//output controller
	wire wire_out_mux1_controller;
	wire wire_out_mux2_controller;
	wire wire_out_mux3_controller;
	reg reg_out_mux1_controller;
	reg reg_out_mux2_controller;
	reg reg_out_mux3_controller;

	

//mac controller
	wire wire_out_mac_mux_vertical_controller;
	wire wire_out_mac_mux_horizon_controller;
	wire wire_in_mac_cross1_2cross_controller;
	wire wire_in_mac_cross1_2mac_controller;
	wire wire_in_mac_cross2_2mul_controller;
	wire wire_in_mac_cross2_2acc_controller;
	wire wire_out_mac_cross3_vertical_controller;
	wire wire_out_mac_cross3_horizon_controller;
	reg reg_out_mac_mux_vertical_controller;
	reg reg_out_mac_mux_horizon_controller;
	reg reg_in_mac_cross1_2cross_controller;
	reg reg_in_mac_cross1_2mac_controller;
	reg reg_in_mac_cross2_2mul_controller;
	reg reg_in_mac_cross2_2acc_controller;
	reg reg_out_mac_cross3_vertical_controller;
	reg reg_out_mac_cross3_horizon_controller;



//internal input wires
	wire signed [15:0] wire_in_horizon;
	wire signed [15:0] wire_in_mac_from_horizon;
	wire signed [15:0] wire_in_vertical;
	wire signed [15:0] wire_in_dia;


//internal output wires
	wire signed [15:0] wire_out_down;
	wire signed [15:0] wire_out_dia_right_down;
	wire signed [15:0] wire_out_dia_right_up;
	wire signed [15:0] wire_out_horizon;

//internal MAC wires
	wire signed [15:0] wire_mac_cross1_2cross2;
	wire signed [15:0] wire_mac_cross1_2mul;
	wire signed [15:0] wire_mac_cross2_2mul;
	wire signed [15:0] wire_mac_cross2_2acc;

	wire signed [15:0] wire_mac_reg_2cross2;
	wire signed [15:0] wire_mac_acc_2cross3;
	wire signed [15:0] wire_mac_cross3_2vertical;
	wire signed [15:0] wire_mac_cross3_2horizon;

	wire signed [15:0] wire_mac_mul_2acc;
	wire signed [15:0] wire_psum;



	
	assign wire_in_mux1_controller=reg_in_mux1_controller;
	assign wire_in_mux2_controller=reg_in_mux2_controller;
	assign wire_in_mux3_controller=reg_in_mux3_controller;
	assign wire_out_mux1_controller=reg_out_mux1_controller;
	assign wire_out_mac_mux_vertical_controller=reg_out_mac_mux_vertical_controller;
	assign wire_out_mac_mux_horizon_controller=reg_out_mac_mux_horizon_controller;
	assign wire_in_mac_cross1_2cross_controller=reg_in_mac_cross1_2cross_controller;
	assign wire_in_mac_cross1_2mac_controller=reg_in_mac_cross1_2mac_controller;
	assign wire_in_mac_cross2_2mul_controller=reg_in_mac_cross2_2mul_controller;
	assign wire_in_mac_cross2_2acc_controller=reg_in_mac_cross2_2acc_controller;
	assign wire_out_mac_cross3_vertical_controller=reg_out_mac_cross3_vertical_controller;
	assign wire_out_mac_cross3_horizon_controller=reg_out_mac_cross3_horizon_controller;
	assign wire_in_mux4_controller=reg_in_mux4_controller;
	assign wire_out_mux2_controller=reg_out_mux2_controller;
	assign wire_out_mux3_controller=reg_out_mux3_controller;




	

	/*****************************state machine*************************************/

	always@( posedge clk) begin
		case(rst)
			1'b1:begin

				reg_in_mux1_controller<=1;
				reg_in_mux2_controller<=1;
				reg_in_mux3_controller<=1;
	

				reg_out_mac_mux_vertical_controller<=1;
				reg_out_mac_mux_horizon_controller<=1;
				reg_in_mac_cross1_2cross_controller<=1;
				reg_in_mac_cross1_2mac_controller<=0;
				reg_in_mac_cross2_2mul_controller<=1;
				reg_in_mac_cross2_2acc_controller<=0;
				reg_out_mac_cross3_vertical_controller<=1;
				reg_out_mac_cross3_horizon_controller<=0;
				reg_out_mux3_controller<=1;

			end
			1'b0:begin
				case(input_horizon_controller)
					2'b00:begin  //from dia_up
						reg_in_mux1_controller<=1;
						reg_in_mux2_controller<=0;
						reg_in_mux4_controller<=1;
					end
					2'b01:begin  //from left 
						reg_in_mux1_controller<=1;
						reg_in_mux2_controller<=1;
						reg_in_mux4_controller<=0;
					end
					2'b10:begin  //from right
						reg_in_mux1_controller<=0;
						reg_in_mux2_controller<=1;
						reg_in_mux4_controller<=0;
					end
					2'b11:begin //from dia_down
						reg_in_mux1_controller<=0;
						reg_in_mux2_controller<=0;
						reg_in_mux4_controller<=0;
					end
				endcase
				case(input_vertical_controller)
						1'b0:begin  //from buffer
							reg_in_mux3_controller<=1;
						end
						1'b1:begin  //from up
							reg_in_mux3_controller<=0;
						end
				endcase
				case(output_dia_down_controller)
					1'b0:begin  //output bypass
						reg_out_mux1_controller<=1;
					end
					1'b1:begin  //output psum
						reg_out_mux1_controller<=0;
					end
				endcase
				case(output_dia_up_controller)
					1'b0:begin  //output bypass
						reg_out_mux2_controller<=1;
					end
					1'b1:begin  //output psum
						reg_out_mux2_controller<=0;
					end
				endcase
				case(dataflow_controller)
					2'b00:begin  //os
						case(os_complete)
							1'b0:begin  //normal array
								reg_in_mac_cross1_2cross_controller<=0;
								reg_in_mac_cross1_2mac_controller<=1;
								reg_in_mac_cross2_2mul_controller<=0;
								reg_in_mac_cross2_2acc_controller<=1;
								reg_out_mac_cross3_vertical_controller<=0;
								reg_out_mac_cross3_horizon_controller<=1;
								reg_out_mac_mux_horizon_controller<=1;
								reg_out_mac_mux_vertical_controller<=1;
								reg_out_mux3_controller<=1;
							end
							1'b1:begin  //move results to buffer
								case(os_complete_output_controller)
									1'b0:begin  //from reg
										reg_in_mac_cross1_2cross_controller<=1;
										reg_in_mac_cross1_2mac_controller<=0;
										reg_in_mac_cross2_2mul_controller<=0;
										reg_in_mac_cross2_2acc_controller<=1;
										reg_out_mac_cross3_vertical_controller<=0;
										reg_out_mac_cross3_horizon_controller<=1;
										reg_out_mac_mux_horizon_controller<=1;
										reg_out_mac_mux_vertical_controller<=0;
									end
									1'b1:begin  //bypass
										reg_in_mac_cross1_2cross_controller<=1;
										reg_in_mac_cross1_2mac_controller<=0;
										reg_in_mac_cross2_2mul_controller<=0;
										reg_in_mac_cross2_2acc_controller<=1;
										reg_out_mac_cross3_vertical_controller<=0;
										reg_out_mac_cross3_horizon_controller<=1;
										reg_out_mac_mux_horizon_controller<=1;
										reg_out_mac_mux_vertical_controller<=1;
									end
								endcase
							end
						endcase
					end
					2'b01:begin  //short side
						case(store_complete)
							1'b0:begin  //load stationary data from buffer
								reg_in_mac_cross1_2cross_controller<=0;
								reg_in_mac_cross1_2mac_controller<=1;
								reg_in_mac_cross2_2mul_controller<=1;
								reg_in_mac_cross2_2acc_controller<=0;
								reg_out_mac_cross3_vertical_controller<=0;
								reg_out_mac_cross3_horizon_controller<=1;
								reg_out_mac_mux_horizon_controller<=1;
								reg_out_mac_mux_vertical_controller<=1;
							end
							1'b1:begin  //normal array
								reg_in_mac_cross1_2cross_controller<=1;
								reg_in_mac_cross1_2mac_controller<=0;
								reg_in_mac_cross2_2mul_controller<=1;
								reg_in_mac_cross2_2acc_controller<=0;
								reg_out_mac_cross3_vertical_controller<=1;
								reg_out_mac_cross3_horizon_controller<=0;
								reg_out_mac_mux_horizon_controller<=0;
								reg_out_mac_mux_vertical_controller<=1;
								reg_out_mux3_controller<=0;
							end
						endcase
					end
					2'b10:begin  //long side
						case(store_complete)
							1'b0:begin  //load stationary data from buffer
								reg_in_mac_cross1_2cross_controller<=0;
								reg_in_mac_cross1_2mac_controller<=1;
								reg_in_mac_cross2_2mul_controller<=1;
								reg_in_mac_cross2_2acc_controller<=0;
								reg_out_mac_cross3_vertical_controller<=0;
								reg_out_mac_cross3_horizon_controller<=1;
								reg_out_mac_mux_horizon_controller<=1;
								reg_out_mac_mux_vertical_controller<=1;
							end
							1'b1:begin  //normal array
								reg_in_mac_cross1_2cross_controller<=0;
								reg_in_mac_cross1_2mac_controller<=1;
								reg_in_mac_cross2_2mul_controller<=1;
								reg_in_mac_cross2_2acc_controller<=0;
								reg_out_mac_cross3_vertical_controller<=0;
								reg_out_mac_cross3_horizon_controller<=1;
								reg_out_mac_mux_horizon_controller<=1;
								reg_out_mac_mux_vertical_controller<=0;
								reg_out_mux3_controller<=1;
							end
						endcase	
					end
				endcase
			end
		endcase
	end




	/**********************************pe************************************/


	//input
	//1 input from left, 0 input from right
	assign wire_in_horizon=(wire_in_mux1_controller)?wire_input_left:wire_input_right;

	//1 input from horizon, 0 input from diagonal 
	assign wire_in_mac_from_horizon=(wire_in_mux2_controller)?wire_in_horizon:wire_in_dia;

	//1 input from buffer, 0 input from up
	assign wire_in_vertical=(wire_in_mux3_controller)? wire_input_buffer : wire_input_up;

	//1 input from upper-left diagonal, 0 input from lower-left diagonal
	assign wire_in_dia=(wire_in_mux4_controller)? wire_input_dia_left_above : wire_input_dia_left_down;



	//output
	assign wire_out_buffer=wire_out_down;
	//1 input is output, 0 mac is output
	REG16 reg_out_down(clk, rst, wire_out_down, wire_output_down);
	REG16 reg_out_dia(clk, rst, wire_out_dia_right_down, wire_output_dia_right_down);
	REG16 reg_out_horizon(clk, rst, wire_out_horizon, wire_output_horizon);
	REG16 reg_out_dia_up(clk, rst, wire_out_dia_right_up, wire_output_dia_right_up);
	assign wire_out_dia_right_down=(wire_out_mux1_controller)?wire_input_dia_left_above:wire_psum;
	assign wire_out_dia_right_up=(wire_out_mux2_controller)?wire_input_dia_left_down:wire_psum;
	//1 (input), o (psum)
	assign wire_psum=(wire_out_mux3_controller)?wire_out_horizon:wire_mac_acc_2cross3;

	
	//mac

	//01 horizon-mul  //10 vertical-mul
	CROSS cross_mac1( wire_in_mac_from_horizon, wire_in_vertical, wire_in_mac_cross1_2cross_controller, wire_in_mac_cross1_2mac_controller, wire_mac_cross1_2mul, wire_mac_cross1_2cross2);
	//01 cross1-mul  //10 reg-mul
	CROSS cross_mac2( wire_mac_cross1_2cross2, wire_mac_reg_2cross2, wire_in_mac_cross2_2mul_controller, wire_in_mac_cross2_2acc_controller, wire_mac_cross2_2mul, wire_mac_cross2_2acc);

	assign wire_mac_mul_2acc = wire_mac_cross1_2mul * wire_mac_cross2_2mul;
	assign wire_mac_acc_2cross3 = wire_mac_mul_2acc + wire_mac_cross2_2acc;

	REG_for_MAC reg_mac( clk, rst, enable, wire_mac_acc_2cross3, wire_mac_reg_2cross2);
	//01 cross1-horizon  //10 acc-horizon
	CROSS cross_mac3( wire_mac_cross1_2mul, wire_mac_acc_2cross3, wire_out_mac_cross3_vertical_controller, wire_out_mac_cross3_horizon_controller, wire_mac_cross3_2horizon, wire_mac_cross3_2vertical);
	//1 input is output, 0 mac is output
	assign wire_out_horizon = (wire_out_mac_mux_horizon_controller) ? wire_in_mac_from_horizon : wire_mac_cross3_2horizon ;
	//1 input is output, 0 mac is output
	assign wire_out_down = (wire_out_mac_mux_vertical_controller) ? wire_in_vertical : wire_mac_cross3_2vertical ;



endmodule




