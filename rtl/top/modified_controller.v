module modified_controller( system_clk, system_reset, system_array_width, 
					   system_dataflow_controller,
					   os_complete, store_complete, enable, controller_reset,system_complete, dummy_a0,
					   dummy_a1, dummy_a2, dummy_a3, dummy_a4, dummy_a5, dummy_a6, dummy_a7, dummy_b0,
					   dummy_b1, dummy_b2, dummy_b3, dummy_b4, dummy_b5, dummy_b6, dummy_b7, dummy_b9,
					   dummy_b10, dummy_b12, dummy_b13, dummy_b14, dummy_b15			   
	);

	//input
	input system_clk;
	input system_reset;
	input [1:0] system_array_width;
	input [1:0] system_dataflow_controller;

	//output	
	output os_complete;
	output store_complete;
	output enable;
	output controller_reset;

	output system_complete;

	input dummy_a0;
	input dummy_a1;
	input dummy_a2;
	input dummy_a3;
	input dummy_a4;
	input dummy_a5;
	input dummy_a6;
	input dummy_a7;
	input dummy_b0;
	input dummy_b1;
	input dummy_b2;
	input dummy_b3;
	input dummy_b4;
	input dummy_b5;
	input dummy_b6;
	input dummy_b7;
	input dummy_b9;
	input dummy_b10;
	input dummy_b12;
	input dummy_b13;
	input dummy_b14;
	input dummy_b15;
	


	//registers
	reg reg_os_complete;
	reg reg_store_complete;
	reg reg_enable;
	reg reg_system_complete; //0 not yet, 1 complete
	reg reg_controller_reset;

	wire temp;


	//wire assignments


	REG1 r0( system_clk, system_reset, reg_controller_reset, controller_reset);
	REG1 r1( system_clk, system_reset, reg_os_complete, os_complete);
	REG1 r2( system_clk, system_reset, reg_store_complete, store_complete);
	REG1 r3( system_clk, system_reset, reg_enable, enable);
	REG1 r4( system_clk, system_reset, temp, system_complete);


	assign temp=reg_system_complete||dummy_a0||dummy_a1||dummy_a2||dummy_a3||dummy_a4||dummy_a5||dummy_a6||dummy_a7||dummy_b0||dummy_b1||dummy_b2||dummy_b3||dummy_b4||dummy_b5||dummy_b6||dummy_b7||dummy_b9||dummy_b10||dummy_b12||dummy_b13||dummy_b14||dummy_b15;


	//control conditions
	reg [7:0] counter;
	always @( posedge system_clk) begin
		case(system_reset)   
			1'b1:begin  //reset and select the initial phase
				reg_controller_reset<=1;
				counter<=8'd0;
				reg_system_complete<=0;
				case(system_dataflow_controller)
					2'b00:begin
						reg_store_complete<=1;
					end
					default:begin
						reg_store_complete<=0;
					end
				endcase
				reg_os_complete<=0;
				reg_enable<=1;
			end
			1'b0:begin  //advance the load and output phases
				reg_controller_reset<= reg_system_complete ;
				case(system_array_width)  
					2'b00:begin  //4*4
						case(system_dataflow_controller)
							2'b00:begin //os
								case(reg_os_complete)
									1'b0:begin 
										if (counter==8'd20 && reg_enable==1) begin
											reg_enable<=0;
											counter<=8'd0;
										end
										else if(counter==8'd0 && reg_enable==0) begin
											reg_os_complete<=1;
											counter<=8'd0;
										end
										else begin
											counter<=counter+8'd1;
										end
									end
									1'b1:begin 
										if(counter==8'd9)begin
											counter<=8'd0;
											reg_system_complete<=1;
										end
										else begin
											counter<=counter+1;
										end
									end
								endcase
							end
							2'b01:begin  //short side
								case(reg_store_complete)
									1'b0:begin
										if(counter==8'd4 && reg_enable==0)begin
											reg_store_complete<=1;
										end
										else if(counter==8'd6 && reg_enable==1) begin
											counter<=8'd0;
											reg_enable<=0;
										end
										else begin
											counter<=counter+8'd1;
										end
									end
									1'b1:begin
										if(counter==8'd17)begin
											counter<=8'd0;
											reg_system_complete<=1;
										end
										else begin
											counter<=counter+8'd1;
										end
									end
								endcase
							end
							2'b10:begin //long side
								case(reg_store_complete)
									1'b0:begin
										if(counter==8'd4 && reg_enable==0)begin
											reg_store_complete<=1;
										end
										else if(counter==8'd6 && reg_enable==1) begin
											counter<=8'd0;
											reg_enable<=0;
										end
										else begin
											counter<=counter+8'd1;
										end
									end
									1'b1:begin
										if(counter==8'd17)begin
											counter<=8'd0;
											reg_system_complete<=1;
										end
										else begin
											counter<=counter+8'd1;
										end
									end
								endcase
							end
						endcase
					end
					2'b01:begin  //2*8
						case(system_dataflow_controller)
							2'b00:begin  //os
								case(reg_os_complete)
									1'b0:begin 
										if (counter==8'd20 && reg_enable==1) begin
											reg_enable<=0;
											counter<=8'd0;
										end
										else if(counter==8'd0 && reg_enable==0) begin
											reg_os_complete<=1;
											counter<=8'd0;
										end
										else begin
											counter<=counter+8'd1;
										end
									end
									1'b1:begin 
										if(counter==8'd5)begin
											counter<=8'd0;
											reg_system_complete<=1;
										end
										else begin
											counter<=counter+1;
										end
									end
								endcase
							end
							2'b01:begin  //short side
								case(reg_store_complete)
									1'b0:begin
										if(counter==8'd6 && reg_enable==0)begin
											reg_store_complete<=1;
										end
										else if(counter==8'd4 && reg_enable==1) begin
											counter<=8'd0;
											reg_enable<=0;
										end
										else begin
											counter<=counter+8'd1;
										end
									end
									1'b1:begin
										if(counter==8'd27)begin
											counter<=8'd0;
											reg_system_complete<=1;
										end
										else begin
											counter<=counter+8'd1;
										end
									end
								endcase
							end
							2'b10:begin  //long side
								case(reg_store_complete)
									1'b0:begin
										if(counter==8'd6 && reg_enable==0)begin
											reg_store_complete<=1;
										end
										else if(counter==8'd4 && reg_enable==1) begin
											counter<=8'd0;
											reg_enable<=0;
										end
										else begin
											counter<=counter+8'd1;
										end
									end
									1'b1:begin
										if(counter==8'd33)begin
											counter<=8'd0;
											reg_system_complete<=1;
										end
										else begin
											counter<=counter+8'd1;
										end
									end
								endcase
							end
						endcase
					end
					2'b10:begin  //1*13
						case(system_dataflow_controller)
							2'b00:begin  //os
								case(reg_os_complete)
									1'b0:begin 
										if (counter==8'd20 && reg_enable==1) begin
											reg_enable<=0;
											counter<=8'd0;
										end
										else if(counter==8'd0 && reg_enable==0) begin
											reg_os_complete<=1;
											counter<=8'd0;
										end
										else begin
											counter<=counter+8'd1;
										end
									end
									1'b1:begin 
										if(counter==8'd3)begin
											counter<=8'd0;
											reg_system_complete<=1;
										end
										else begin
											counter<=counter+1;
										end
									end
								endcase
							end
							2'b01:begin  //short side
								case(reg_store_complete)
									1'b0:begin
										if(counter==8'd6 && reg_enable==0)begin
											reg_store_complete<=1;
										end
										else if(counter==8'd4 && reg_enable==1) begin
											counter<=8'd0;
											reg_enable<=0;
										end
										else begin
											counter<=counter+8'd1;
										end
									end
									1'b1:begin
										if(counter==8'd27)begin
											counter<=8'd0;
											reg_system_complete<=1;
										end
										else begin
											counter<=counter+8'd1;
										end
									end
								endcase
							end
							2'b10:begin  //long side
								case(reg_store_complete)
									1'b0:begin
										if(counter==8'd10 && reg_enable==0)begin
											reg_store_complete<=1;
										end
										else if(counter==8'd3 && reg_enable==1) begin
											counter<=8'd0;
											reg_enable<=0;
										end
										else begin
											counter<=counter+8'd1;
										end
									end
									1'b1:begin
										if(counter==8'd27)begin
											counter<=8'd0;
											reg_system_complete<=1;
										end
										else begin
											counter<=counter+8'd1;
										end
									end
								endcase
							end
						endcase
					end
			endcase
			end
		endcase
	end
endmodule