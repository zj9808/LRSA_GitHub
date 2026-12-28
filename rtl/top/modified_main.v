module modified_main( clk, rst, array_width, dataflow_controller, out_system_complete);


	//
	input clk;
	input rst;
	input [1:0] array_width;//00 4*4, 01 2*8, 10 1*13
	input [1:0] dataflow_controller; // 00 os, 01 short side, 10 long side

	output out_system_complete;

	wire system_complete; //0 not yet, 1 complete
	wire os_complete;      //0 yet, 1 complete
	wire store_complete;   //0 yet, 1 complete
	wire enable;           //0 not-changing, 1 changing
	wire controller_reset;
	wire system_reset;
	wire [1:0] system_array_width;
	wire  [1:0] system_dataflow_controller;
	wire  system_clk;

	//sram buffer & pe array
	wire signed [15:0]wire_to_array_a0;
	wire signed [15:0]wire_to_array_a1;
	wire signed [15:0]wire_to_array_a2;
	wire signed [15:0]wire_to_array_a3;
	wire signed [15:0]wire_to_array_a4;
	wire signed [15:0]wire_to_array_a5;
	wire signed [15:0]wire_to_array_a6;
	wire signed [15:0]wire_to_array_a7;
	wire signed [15:0]wire_to_array_b0;
	wire signed [15:0]wire_to_array_b1;
	wire signed [15:0]wire_to_array_b2;
	wire signed [15:0]wire_to_array_b3;
	wire signed [15:0]wire_to_array_b4;
	wire signed [15:0]wire_to_array_b5;
	wire signed [15:0]wire_to_array_b6;
	wire signed [15:0]wire_to_array_b7;
	wire signed [15:0]wire_to_array_b9;
	wire signed [15:0]wire_to_array_b10; 
	wire signed [15:0]wire_to_array_b12;
	wire signed [15:0]wire_to_array_b13;
	wire signed [15:0]wire_to_array_b14;
	wire signed [15:0]wire_to_array_b15;
	wire signed [15:0]wire_to_buffer_a0;
	wire signed [15:0]wire_to_buffer_a1;
	wire signed [15:0]wire_to_buffer_a2;
	wire signed [15:0]wire_to_buffer_a3;
	wire signed [15:0]wire_to_buffer_a4;
	wire signed [15:0]wire_to_buffer_a5;
	wire signed [15:0]wire_to_buffer_a6;
	wire signed [15:0]wire_to_buffer_a7;
	wire signed [15:0]wire_to_buffer_b0;
	wire signed [15:0]wire_to_buffer_b1;
	wire signed [15:0]wire_to_buffer_b2;
	wire signed [15:0]wire_to_buffer_b3;
	wire signed [15:0]wire_to_buffer_b4;
	wire signed [15:0]wire_to_buffer_b5;
	wire signed [15:0]wire_to_buffer_b6;
	wire signed [15:0]wire_to_buffer_b7;
	wire signed [15:0]wire_to_buffer_b9;
	wire signed [15:0]wire_to_buffer_b10;
	wire signed [15:0]wire_to_buffer_b12;
	wire signed [15:0]wire_to_buffer_b13;
	wire signed [15:0]wire_to_buffer_b14;
	wire signed [15:0]wire_to_buffer_b15;

	//buffer 
	wire [5:0] address0;
	wire [5:0] address1;
	wire [5:0] address2;
	wire [5:0] address3;
	wire [5:0] address4;
	wire [5:0] address5;
	wire statea0;
	wire statea1;
	wire statea2;
	wire statea3;
	wire statea4;
	wire statea5;
	wire statea6;
	wire statea7;
	wire stateb0;
	wire stateb1;
	wire stateb2;
	wire stateb3;
	wire stateb4;
	wire stateb5;
	wire stateb6;
	wire stateb7;
	wire stateb9;
	wire stateb10;
	wire stateb12;
	wire stateb13;
	wire stateb14;
	wire stateb15;
	wire powera0;
	wire powera1;
	wire powera2;
	wire powera3;
	wire powera4;
	wire powera5;
	wire powera6;
	wire powera7;
	wire powerb0;
	wire powerb1;
	wire powerb2;
	wire powerb3;
	wire powerb4;
	wire powerb5;
	wire powerb6;
	wire powerb7;
	wire powerb9;
	wire powerb10;
	wire powerb12;
	wire powerb13;
	wire powerb14;
	wire powerb15;

	//dummy
	wire dummy_a0;
	wire dummy_a1;
	wire dummy_a2;
	wire dummy_a3;
	wire dummy_a4;
	wire dummy_a5;
	wire dummy_a6;
	wire dummy_a7;
	wire dummy_b0;
	wire dummy_b1;
	wire dummy_b2;
	wire dummy_b3;
	wire dummy_b4;
	wire dummy_b5;
	wire dummy_b6;
	wire dummy_b7;
	wire dummy_b9;
	wire dummy_b10;
	wire dummy_b12;
	wire dummy_b13;
	wire dummy_b14;
	wire dummy_b15;



	REG_for_reset r4( system_clk, system_complete, out_system_complete);

	REG_for_clk r0( clk, system_clk);
	REG_for_reset r1( system_clk, rst, system_reset);
	REG_for_width r2( system_clk, array_width, system_array_width);
	REG_for_dataflow r3( system_clk, dataflow_controller, system_dataflow_controller);



	modified_controller modified_controller( system_clk, system_reset, system_array_width, 
					   system_dataflow_controller,
					   os_complete, store_complete, enable, controller_reset, system_complete, dummy_a0,
					   dummy_a1, dummy_a2, dummy_a3, dummy_a4, dummy_a5, dummy_a6, dummy_a7, dummy_b0,
					   dummy_b1, dummy_b2, dummy_b3, dummy_b4, dummy_b5, dummy_b6, dummy_b7, dummy_b9,
					   dummy_b10, dummy_b12, dummy_b13, dummy_b14, dummy_b15
	);


	BUFFER_controller0 buffer_c0(system_clk, system_reset, system_complete, system_array_width, system_dataflow_controller, store_complete, os_complete, 
						  address0, powera0, powera1, powera2, powera3, statea0, statea1, statea2, statea3);
	BUFFER_controller1 buffer_c1(system_clk, system_reset, system_complete, system_array_width, system_dataflow_controller, store_complete, os_complete, 
						  address1, powera4, powera5, powera6, powera7, statea4, statea5, statea6, statea7);
	BUFFER_controller2 buffer_c2(system_clk, system_reset, system_complete, system_array_width, system_dataflow_controller, store_complete, os_complete, 
						  address2, powerb0, powerb1, powerb2, powerb3, stateb0, stateb1, stateb2, stateb3);
	BUFFER_controller3 buffer_c3(system_clk, system_reset, system_complete, system_array_width, system_dataflow_controller, store_complete, os_complete, 
						  address3, powerb4, powerb5, powerb6, powerb7, stateb4, stateb5, stateb6, stateb7);
	BUFFER_controller4 buffer_c4(system_clk, system_reset, system_complete, system_array_width, system_dataflow_controller, store_complete, os_complete, 
						  address4, powerb9, powerb10, stateb9, stateb10);
	BUFFER_controller5 buffer_c5(system_clk, system_reset, system_complete, system_array_width, system_dataflow_controller, store_complete, os_complete, 
						  address5, powerb12, powerb13, powerb14, powerb15, stateb12, stateb13, stateb14, stateb15);





	BUFFER a0(system_clk, system_reset, controller_reset, powera0, statea0, address0, wire_to_buffer_a0, wire_to_array_a0, dummy_a0);
	BUFFER a1(system_clk, system_reset, controller_reset, powera1, statea1, address0, wire_to_buffer_a1, wire_to_array_a1, dummy_a1);
	BUFFER a2(system_clk, system_reset, controller_reset, powera2, statea2, address0, wire_to_buffer_a2, wire_to_array_a2, dummy_a2);
	BUFFER a3(system_clk, system_reset, controller_reset, powera3, statea3, address0, wire_to_buffer_a3, wire_to_array_a3, dummy_a3);
	BUFFER a4(system_clk, system_reset, controller_reset, powera4, statea4, address1, wire_to_buffer_a4, wire_to_array_a4, dummy_a4);
	BUFFER a5(system_clk, system_reset, controller_reset, powera5, statea5, address1, wire_to_buffer_a5, wire_to_array_a5, dummy_a5);
	BUFFER a6(system_clk, system_reset, controller_reset, powera6, statea6, address1, wire_to_buffer_a6, wire_to_array_a6, dummy_a6);
	BUFFER a7(system_clk, system_reset, controller_reset, powera7, statea7, address1, wire_to_buffer_a7, wire_to_array_a7, dummy_a7);
	BUFFER b0(system_clk, system_reset, controller_reset, powerb0, stateb0, address2, wire_to_buffer_b0, wire_to_array_b0, dummy_b0);
	BUFFER b1(system_clk, system_reset, controller_reset, powerb1, stateb1, address2, wire_to_buffer_b1, wire_to_array_b1, dummy_b1);
	BUFFER b2(system_clk, system_reset, controller_reset, powerb2, stateb2, address2, wire_to_buffer_b2, wire_to_array_b2, dummy_b2);
	BUFFER b3(system_clk, system_reset, controller_reset, powerb3, stateb3, address2, wire_to_buffer_b3, wire_to_array_b3, dummy_b3);
	BUFFER b4(system_clk, system_reset, controller_reset, powerb4, stateb4, address3, wire_to_buffer_b4, wire_to_array_b4, dummy_b4);
	BUFFER b5(system_clk, system_reset, controller_reset, powerb5, stateb5, address3, wire_to_buffer_b5, wire_to_array_b5, dummy_b5);
	BUFFER b6(system_clk, system_reset, controller_reset, powerb6, stateb6, address3, wire_to_buffer_b6, wire_to_array_b6, dummy_b6);
	BUFFER b7(system_clk, system_reset, controller_reset, powerb7, stateb7, address3, wire_to_buffer_b7, wire_to_array_b7, dummy_b7);
	BUFFER b9(system_clk, system_reset, controller_reset, powerb9, stateb9, address4, wire_to_buffer_b9, wire_to_array_b9, dummy_b9);
	BUFFER b10(system_clk, system_reset, controller_reset, powerb10, stateb10, address4, wire_to_buffer_b10, wire_to_array_b10, dummy_b10);
	BUFFER b12(system_clk, system_reset, controller_reset, powerb12, stateb12, address5, wire_to_buffer_b12, wire_to_array_b12, dummy_b12);
	BUFFER b13(system_clk, system_reset, controller_reset, powerb13, stateb13, address5, wire_to_buffer_b13, wire_to_array_b13, dummy_b13);
	BUFFER b14(system_clk, system_reset, controller_reset, powerb14, stateb14, address5, wire_to_buffer_b14, wire_to_array_b14, dummy_b14);
	BUFFER b15(system_clk, system_reset, controller_reset, powerb15, stateb15, address5, wire_to_buffer_b15, wire_to_array_b15, dummy_b15);



	modified_array array(system_clk,controller_reset, os_complete, store_complete, 
	enable, system_array_width, system_dataflow_controller,
	wire_to_array_a0, wire_to_array_a1, 
	wire_to_array_a2, wire_to_array_a3, wire_to_array_a4, wire_to_array_a5, 
	wire_to_array_a6, wire_to_array_a7, wire_to_array_b0, wire_to_array_b1, 
	wire_to_array_b2, wire_to_array_b3, wire_to_array_b4, wire_to_array_b5, 
	wire_to_array_b6, wire_to_array_b7, wire_to_array_b9, wire_to_array_b10, 
	wire_to_array_b12, wire_to_array_b13, wire_to_array_b14, wire_to_array_b15, 
	wire_to_buffer_a0, wire_to_buffer_a1, wire_to_buffer_a2, wire_to_buffer_a3, 
	wire_to_buffer_a4, wire_to_buffer_a5, wire_to_buffer_a6, wire_to_buffer_a7, 
	wire_to_buffer_b0, wire_to_buffer_b1, wire_to_buffer_b2, wire_to_buffer_b3, 
	wire_to_buffer_b4, wire_to_buffer_b5, wire_to_buffer_b6, wire_to_buffer_b7, 
	wire_to_buffer_b9, wire_to_buffer_b10, wire_to_buffer_b12, wire_to_buffer_b13, 
	wire_to_buffer_b14, wire_to_buffer_b15);



endmodule