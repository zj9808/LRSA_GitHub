module modified_array(clk, rst, os_complete, store_complete, 
	enable, system_array_width, system_dataflow_controller,
	wire_in_a0, wire_in_a1, 
	wire_in_a2, wire_in_a3, wire_in_a4, wire_in_a5, 
	wire_in_a6, wire_in_a7, wire_in_b0, wire_in_b1, 
	wire_in_b2, wire_in_b3, wire_in_b4, wire_in_b5, 
	wire_in_b6, wire_in_b7, wire_in_b9, wire_in_b10, 
	wire_in_b12, wire_in_b13, wire_in_b14, wire_in_b15, 
	wire_out_a0, wire_out_a1, wire_out_a2, wire_out_a3, 
	wire_out_a4, wire_out_a5, wire_out_a6, wire_out_a7, 
	wire_out_b0, wire_out_b1, wire_out_b2, wire_out_b3, 
	wire_out_b4, wire_out_b5, wire_out_b6, wire_out_b7, 
	wire_out_b9, wire_out_b10, wire_out_b12, wire_out_b13, 
	wire_out_b14, wire_out_b15);




input clk;
input rst;
input os_complete;
input store_complete;
input enable;
input [1:0] system_array_width;
input [1:0] system_dataflow_controller;



input signed [15:0] wire_in_a0;
input signed [15:0] wire_in_a1;
input signed [15:0] wire_in_a2;
input signed [15:0] wire_in_a3;
input signed [15:0] wire_in_a4;
input signed [15:0] wire_in_a5;
input signed [15:0] wire_in_a6;
input signed [15:0] wire_in_a7;

input signed [15:0] wire_in_b0;
input signed [15:0] wire_in_b1;
input signed [15:0] wire_in_b2;
input signed [15:0] wire_in_b3;
input signed [15:0] wire_in_b4;
input signed [15:0] wire_in_b5;
input signed [15:0] wire_in_b6;
input signed [15:0] wire_in_b7;
//
input signed [15:0] wire_in_b9;
input signed [15:0] wire_in_b10;
//
input signed [15:0] wire_in_b12;
input signed [15:0] wire_in_b13;
input signed [15:0] wire_in_b14;
input signed [15:0] wire_in_b15;

output signed [15:0] wire_out_a0;
output signed [15:0] wire_out_a1;
output signed [15:0] wire_out_a2;
output signed [15:0] wire_out_a3;
output signed [15:0] wire_out_a4;
output signed [15:0] wire_out_a5;
output signed [15:0] wire_out_a6;
output signed [15:0] wire_out_a7;

output signed [15:0] wire_out_b0;
output signed [15:0] wire_out_b1;
output signed [15:0] wire_out_b2;
output signed [15:0] wire_out_b3;
output signed [15:0] wire_out_b4;
output signed [15:0] wire_out_b5;
output signed [15:0] wire_out_b6;
output signed [15:0] wire_out_b7;
//
output signed [15:0] wire_out_b9;
output signed [15:0] wire_out_b10;
//
output signed [15:0] wire_out_b12;
output signed [15:0] wire_out_b13;
output signed [15:0] wire_out_b14;
output signed [15:0] wire_out_b15;



//
wire [1:0] input_horizon_controller00;
wire input_vertical_controller00;
wire output_dia_controller00;
wire os_complete_output_controller00;

wire [1:0] input_horizon_controller01;
wire input_vertical_controller01;
wire output_dia_controller01;
wire os_complete_output_controller01;

wire [1:0] input_horizon_controller02;
wire input_vertical_controller02;
wire output_dia_up_controller02;
wire output_dia_down_controller02;
wire os_complete_output_controller02;

wire [1:0] input_horizon_controller03;
wire input_vertical_controller03;
wire output_dia_up_controller03;
wire output_dia_down_controller03;
wire os_complete_output_controller03;

wire [1:0] input_horizon_controller10;
wire input_vertical_controller10;
wire output_dia_controller10;
wire os_complete_output_controller10;

wire [1:0] input_horizon_controller11;
wire input_vertical_controller11;
wire output_dia_up_controller11;
wire output_dia_down_controller11;
wire os_complete_output_controller11;

wire [1:0] input_horizon_controller12;
wire input_vertical_controller12;
wire output_dia_up_controller12;
wire output_dia_down_controller12;
wire os_complete_output_controller12;

wire [1:0] input_horizon_controller13;
wire input_vertical_controller13;
wire output_dia_controller13;
wire os_complete_output_controller13;

wire [1:0] input_horizon_controller20;
wire input_vertical_controller20;
wire output_dia_up_controller20;
wire output_dia_down_controller20;
wire os_complete_output_controller20;

wire [1:0] input_horizon_controller21;
wire input_vertical_controller21;
wire output_dia_up_controller21;
wire output_dia_down_controller21;
wire os_complete_output_controller21;

wire [1:0] input_horizon_controller22;
wire input_vertical_controller22;
wire output_dia_controller22;
wire os_complete_output_controller22;

wire [1:0] input_horizon_controller23;
wire input_vertical_controller23;
wire output_dia_controller23;
wire os_complete_output_controller23;

wire [1:0] input_horizon_controller30;
wire input_vertical_controller30;
wire output_dia_up_controller30;
wire output_dia_down_controller30;
wire os_complete_output_controller30;

wire [1:0] input_horizon_controller31;
wire input_vertical_controller31;
wire output_dia_controller31;
wire os_complete_output_controller31;

wire [1:0] input_horizon_controller32;
wire input_vertical_controller32;
wire output_dia_controller32;
wire os_complete_output_controller32;

wire [1:0] input_horizon_controller33;
wire input_vertical_controller33;
wire output_dia_controller33;
wire os_complete_output_controller33;


wire mux_for_pe20_controller;
wire mux_for_pe23_controller;





//

wire signed [15:0] wire_input_left00;
wire signed [15:0] wire_input_right00;
wire signed [15:0] wire_input_up00;
wire signed [15:0] wire_input_buffer00;
wire signed [15:0] wire_input_dia_left_above00;
wire signed [15:0] wire_output_horizon00;
wire signed [15:0] wire_output_buffer_or_down00;
wire signed [15:0] wire_output_dia_right_down00;

wire signed [15:0] wire_input_left01;
wire signed [15:0] wire_input_right01;
wire signed [15:0] wire_input_up01;
wire signed [15:0] wire_input_buffer01;
wire signed [15:0] wire_input_dia_left_above01;
wire signed [15:0] wire_output_horizon01;
wire signed [15:0] wire_output_buffer_or_down01;
wire signed [15:0] wire_output_dia_right_down01;


wire signed [15:0] wire_input_left02;
wire signed [15:0] wire_input_right02;
wire signed [15:0] wire_input_up02;
wire signed [15:0] wire_input_buffer02;
wire signed [15:0] wire_input_dia_left_above02;
wire signed [15:0] wire_input_dia_left_down02;
wire signed [15:0] wire_output_horizon02;
wire signed [15:0] wire_output_down02;
wire signed [15:0] wire_output_dia_right_down02;
wire signed [15:0] wire_output_dia_right_up02;


wire signed [15:0] wire_input_left03;
wire signed [15:0] wire_input_right03;
wire signed [15:0] wire_input_up03;
wire signed [15:0] wire_input_buffer03;
wire signed [15:0] wire_input_dia_left_above03;
wire signed [15:0] wire_input_dia_left_down03;
wire signed [15:0] wire_output_horizon03;
wire signed [15:0] wire_output_down03;
wire signed [15:0] wire_output_dia_right_down03;
wire signed [15:0] wire_output_dia_right_up03;

wire signed [15:0] wire_input_left10;
wire signed [15:0] wire_input_right10;
wire signed [15:0] wire_input_up10;
wire signed [15:0] wire_input_buffer10;
wire signed [15:0] wire_input_dia_left_above10;
wire signed [15:0] wire_output_horizon10;
wire signed [15:0] wire_output_buffer_or_down10;
wire signed [15:0] wire_output_dia_right_down10;


wire signed [15:0] wire_input_left11;
wire signed [15:0] wire_input_right11;
wire signed [15:0] wire_input_up11;
wire signed [15:0] wire_input_buffer11;
wire signed [15:0] wire_input_dia_left_above11;
wire signed [15:0] wire_input_dia_left_down11;
wire signed [15:0] wire_output_horizon11;
wire signed [15:0] wire_output_down11;
wire signed [15:0] wire_output_dia_right_down11;
wire signed [15:0] wire_output_dia_right_up11;


wire signed [15:0] wire_input_left12;
wire signed [15:0] wire_input_right12;
wire signed [15:0] wire_input_up12;
wire signed [15:0] wire_input_buffer12;
wire signed [15:0] wire_input_dia_left_above12;
wire signed [15:0] wire_input_dia_left_down12;
wire signed [15:0] wire_output_horizon12;
wire signed [15:0] wire_output_down12;
wire signed [15:0] wire_output_dia_right_down12;
wire signed [15:0] wire_output_dia_right_up12;

wire signed [15:0] wire_input_left13;
wire signed [15:0] wire_input_right13;
wire signed [15:0] wire_input_up13;
wire signed [15:0] wire_input_buffer13;
wire signed [15:0] wire_input_dia_left_above13;
wire signed [15:0] wire_output_horizon13;
wire signed [15:0] wire_output_buffer_or_down13;
wire signed [15:0] wire_output_dia_right_down13;


wire signed [15:0] wire_input_left20;
wire signed [15:0] wire_input_right20;
wire signed [15:0] wire_input_up20;
wire signed [15:0] wire_input_buffer20;
wire signed [15:0] wire_input_dia_left_above20;
wire signed [15:0] wire_input_dia_left_down20;
wire signed [15:0] wire_output_horizon20;
wire signed [15:0] wire_output_down20;
wire signed [15:0] wire_output_dia_right_down20;
wire signed [15:0] wire_output_dia_right_up20;


wire signed [15:0] wire_input_left21;
wire signed [15:0] wire_input_right21;
wire signed [15:0] wire_input_up21;
wire signed [15:0] wire_input_buffer21;
wire signed [15:0] wire_input_dia_left_above21;
wire signed [15:0] wire_input_dia_left_down21;
wire signed [15:0] wire_output_horizon21;
wire signed [15:0] wire_output_down21;
wire signed [15:0] wire_output_dia_right_down21;
wire signed [15:0] wire_output_dia_right_up21;

wire signed [15:0] wire_input_left22;
wire signed [15:0] wire_input_right22;
wire signed [15:0] wire_input_up22;
wire signed [15:0] wire_input_buffer22;
wire signed [15:0] wire_input_dia_left_above22;
wire signed [15:0] wire_output_horizon22;
wire signed [15:0] wire_output_buffer_or_down22;
wire signed [15:0] wire_output_dia_right_down22;

wire signed [15:0] wire_input_left23;
wire signed [15:0] wire_input_right23;
wire signed [15:0] wire_input_up23;
wire signed [15:0] wire_input_buffer23;
wire signed [15:0] wire_input_dia_left_above23;
wire signed [15:0] wire_output_horizon23;
wire signed [15:0] wire_output_buffer_or_down23;
wire signed [15:0] wire_output_dia_right_down23;


wire signed [15:0] wire_input_left30;
wire signed [15:0] wire_input_right30;
wire signed [15:0] wire_input_up30;
wire signed [15:0] wire_input_buffer30;
wire signed [15:0] wire_input_dia_left_above30;
wire signed [15:0] wire_input_dia_left_down30;
wire signed [15:0] wire_output_horizon30;
wire signed [15:0] wire_output_down30;
wire signed [15:0] wire_output_dia_right_down30;
wire signed [15:0] wire_output_dia_right_up30;

wire signed [15:0] wire_input_left31;
wire signed [15:0] wire_input_right31;
wire signed [15:0] wire_input_up31;
wire signed [15:0] wire_input_buffer31;
wire signed [15:0] wire_input_dia_left_above31;
wire signed [15:0] wire_output_horizon31;
wire signed [15:0] wire_output_buffer_or_down31;
wire signed [15:0] wire_output_dia_right_down31;

wire signed [15:0] wire_input_left32;
wire signed [15:0] wire_input_right32;
wire signed [15:0] wire_input_up32;
wire signed [15:0] wire_input_buffer32;
wire signed [15:0] wire_input_dia_left_above32;
wire signed [15:0] wire_output_horizon32;
wire signed [15:0] wire_output_buffer_or_down32;
wire signed [15:0] wire_output_dia_right_down32;

wire signed [15:0] wire_input_left33;
wire signed [15:0] wire_input_right33;
wire signed [15:0] wire_input_up33;
wire signed [15:0] wire_input_buffer33;
wire signed [15:0] wire_input_dia_left_above33;
wire signed [15:0] wire_output_horizon33;
wire signed [15:0] wire_output_buffer_or_down33;
wire signed [15:0] wire_output_dia_right_down33;


//00
assign wire_input_left00=wire_in_a0;
assign wire_input_right00=wire_output_horizon01;
assign wire_input_up00=wire_in_b0;
assign wire_input_buffer00=wire_in_b0;

//01
assign wire_input_left01=wire_output_horizon00;
assign wire_input_right01=wire_output_horizon02;
assign wire_input_up01=wire_in_b1;
assign wire_input_buffer01=wire_in_b1;

//02
assign wire_input_left02=wire_output_horizon01;
assign wire_input_right02=wire_output_horizon03;
assign wire_input_up02=wire_in_b2;
assign wire_input_buffer02=wire_in_b2;

//03
assign wire_input_left03=wire_output_horizon02;
assign wire_input_right03=wire_in_a4;
assign wire_input_up03=wire_in_b3;
assign wire_input_buffer03=wire_in_b3;

//10
assign wire_input_left10=wire_in_a1;
assign wire_input_right10=wire_output_horizon11;
assign wire_input_up10=wire_output_buffer_or_down00;
assign wire_input_buffer10=wire_in_b4;

//11
assign wire_input_left11=wire_output_horizon10;
assign wire_input_right11=wire_output_horizon12;
assign wire_input_up11=wire_output_buffer_or_down01;
assign wire_input_buffer11=wire_in_b5;

//12
assign wire_input_left12=wire_output_horizon11;
assign wire_input_right12=wire_output_horizon13;
assign wire_input_up12=wire_output_down02;
assign wire_input_buffer12=wire_in_b6;

//13
assign wire_input_left13=wire_output_horizon12;
assign wire_input_right13=wire_in_a5;
assign wire_input_up13=wire_output_down03;
assign wire_input_buffer13=wire_in_b7;

//20
assign wire_input_left20=wire_in_a2;
assign wire_input_right20=wire_output_horizon21;
assign wire_input_up20=wire_output_buffer_or_down10;
assign wire_input_buffer20=wire_in_a2;

//21
assign wire_input_left21=wire_output_horizon20;
assign wire_input_right21=wire_output_horizon22;
assign wire_input_up21=wire_output_down11;
assign wire_input_buffer21=wire_in_b9;

//22
assign wire_input_left22=wire_output_horizon21;
assign wire_input_right22=wire_output_horizon23;
assign wire_input_up22=wire_output_down12;
assign wire_input_buffer22=wire_in_b10;

//23
assign wire_input_left23=wire_output_horizon22;
assign wire_input_right23=wire_in_a6;
assign wire_input_up23=wire_output_buffer_or_down13;
assign wire_input_buffer23=wire_in_a6;

//30
assign wire_input_left30=wire_in_a3;
assign wire_input_right30=wire_output_horizon31;
assign wire_input_up30=wire_output_down20;
assign wire_input_buffer30=wire_in_b12;

//31
assign wire_input_left31=wire_output_horizon30;
assign wire_input_right31=wire_output_horizon32;
assign wire_input_up31=wire_output_down21;
assign wire_input_buffer31=wire_in_b13;

//32
assign wire_input_left32=wire_output_horizon31;
assign wire_input_right32=wire_output_horizon33;
assign wire_input_up32=wire_output_buffer_or_down22;
assign wire_input_buffer32=wire_in_b14;

//33
assign wire_input_left33=wire_output_horizon32;
assign wire_input_right33=wire_in_a7;
assign wire_input_up33=wire_output_buffer_or_down23;
assign wire_input_buffer33=wire_in_b15;


//bypass
//////up-|down
REG16_FOR0 r0( clk, wire_input_dia_left_above00);
REG16_FOR0 r1( clk, wire_input_dia_left_above01);
REG16_FOR0 r2( clk, wire_input_dia_left_above02);
REG16_FOR0 r3( clk, wire_input_dia_left_above03);
REG16_FOR0 r4( clk, wire_input_dia_left_above10);
assign wire_input_dia_left_above11=wire_output_dia_right_down00;
assign wire_input_dia_left_above12=wire_output_dia_right_down01;
assign wire_input_dia_left_above13=wire_output_dia_right_down02;
REG16_FOR0 r5( clk, wire_input_dia_left_above20);
assign wire_input_dia_left_above21=wire_output_dia_right_down10;
assign wire_input_dia_left_above22=wire_output_dia_right_down11;
assign wire_input_dia_left_above23=wire_output_dia_right_down12;
REG16_FOR0 r6( clk, wire_input_dia_left_above30);
assign wire_input_dia_left_above31=wire_output_dia_right_down20;
assign wire_input_dia_left_above32=wire_output_dia_right_down21;
assign wire_input_dia_left_above33=wire_output_dia_right_down22;

//////down-|up
REG16_FOR0 r7( clk, wire_input_dia_left_down30);

REG16_FOR0 r8( clk, wire_input_dia_left_down20);
assign wire_input_dia_left_down21=wire_output_dia_right_up30;

assign wire_input_dia_left_down11=wire_output_dia_right_up20;
assign wire_input_dia_left_down12=wire_output_dia_right_up21;

assign wire_input_dia_left_down02=wire_output_dia_right_up11;
assign wire_input_dia_left_down03=wire_output_dia_right_up12;



//output
assign wire_out_a0=wire_output_horizon00;
assign wire_out_a1=wire_output_horizon10;
assign wire_out_a2=(mux_for_pe20_controller)?wire_output_down20:wire_output_horizon20;
assign wire_out_a3=wire_output_horizon30;
assign wire_out_a4=wire_output_horizon03;
assign wire_out_a5=wire_output_horizon13;
assign wire_out_a6=(mux_for_pe23_controller)?wire_output_buffer_or_down23:wire_output_horizon23;
assign wire_out_a7=wire_output_horizon33;

assign wire_out_b0=wire_output_buffer_or_down00;
assign wire_out_b1=wire_output_buffer_or_down01;
assign wire_out_b2=wire_output_down02;
assign wire_out_b3=wire_output_down03;
assign wire_out_b4=wire_output_buffer_or_down10;
assign wire_out_b5=wire_output_down11;
assign wire_out_b6=wire_output_down12;
assign wire_out_b7=wire_output_buffer_or_down13;

assign wire_out_b9=wire_output_down21;
assign wire_out_b10=wire_output_buffer_or_down22;

assign wire_out_b12=wire_output_down30;
assign wire_out_b13=wire_output_buffer_or_down31;
assign wire_out_b14=wire_output_buffer_or_down32;
assign wire_out_b15=wire_output_buffer_or_down33;






//sub-controller
modified_pe_array_sub_controller00 c0(
	clk, rst, system_array_width, system_dataflow_controller,
	os_complete, store_complete,
	input_horizon_controller00, input_vertical_controller00, output_dia_controller00, os_complete_output_controller00,
	input_horizon_controller01, input_vertical_controller01, output_dia_controller01, os_complete_output_controller01,
	input_horizon_controller10, input_vertical_controller10, output_dia_controller10, os_complete_output_controller10,
	input_horizon_controller11, input_vertical_controller11, output_dia_up_controller11, output_dia_down_controller11, os_complete_output_controller11
	);

modified_pe_array_sub_controller01 c1(
	clk, rst, system_array_width, system_dataflow_controller,
	os_complete, store_complete, 
	input_horizon_controller02, input_vertical_controller02, output_dia_up_controller02, output_dia_down_controller02, os_complete_output_controller02,
	input_horizon_controller03, input_vertical_controller03, output_dia_up_controller03, output_dia_down_controller03, os_complete_output_controller03,
	input_horizon_controller12, input_vertical_controller12, output_dia_up_controller12, output_dia_down_controller12, os_complete_output_controller12,
	input_horizon_controller13, input_vertical_controller13, output_dia_controller13, os_complete_output_controller13
	);

modified_pe_array_sub_controller10 c2(
	clk, rst, system_array_width, system_dataflow_controller,
	os_complete, store_complete,
	input_horizon_controller20, input_vertical_controller20, output_dia_up_controller20, output_dia_down_controller20, os_complete_output_controller20,
	input_horizon_controller21, input_vertical_controller21, output_dia_up_controller21, output_dia_down_controller21, os_complete_output_controller21,
	input_horizon_controller30, input_vertical_controller30, output_dia_up_controller30, output_dia_down_controller30, os_complete_output_controller30,
	input_horizon_controller31, input_vertical_controller31, output_dia_controller31, os_complete_output_controller31, 
	mux_for_pe20_controller
	);

modified_pe_array_sub_controller11 c3(
	clk, rst, system_array_width, system_dataflow_controller,
	os_complete, store_complete,
	input_horizon_controller22, input_vertical_controller22, output_dia_controller22, os_complete_output_controller22,
	input_horizon_controller23, input_vertical_controller23, output_dia_controller23, os_complete_output_controller23,
	input_horizon_controller32, input_vertical_controller32, output_dia_controller32, os_complete_output_controller32,
	input_horizon_controller33, input_vertical_controller33, output_dia_controller33, os_complete_output_controller33,
	mux_for_pe23_controller
	);



//row 0
MODIFIED_PE0 PE00( clk, rst, os_complete, store_complete, enable, wire_input_left00,
					wire_input_right00, wire_input_up00, wire_input_buffer00, wire_input_dia_left_above00,
					system_dataflow_controller, input_horizon_controller00, input_vertical_controller00,
    				output_dia_controller00, wire_output_horizon00,
					wire_output_buffer_or_down00, wire_output_dia_right_down00, os_complete_output_controller00);

MODIFIED_PE0 PE01( clk, rst, os_complete, store_complete, enable, wire_input_left01,
					wire_input_right01, wire_input_up01, wire_input_buffer01, wire_input_dia_left_above01,
					system_dataflow_controller, input_horizon_controller01, input_vertical_controller01,
    				output_dia_controller01, wire_output_horizon01,
					wire_output_buffer_or_down01, wire_output_dia_right_down01, os_complete_output_controller01);

MODIFIED_PE1 PE02( clk, rst, os_complete, store_complete, enable, system_dataflow_controller,
					 input_horizon_controller02, input_vertical_controller02, output_dia_up_controller02,
					 output_dia_down_controller02, wire_input_left02, wire_input_right02, wire_input_up02,
					 wire_input_buffer02, wire_input_dia_left_above02, wire_input_dia_left_down02,
					 wire_output_horizon02, wire_output_down02, 
					 wire_output_dia_right_down02, wire_output_dia_right_up02, os_complete_output_controller02);

MODIFIED_PE1 PE03( clk, rst, os_complete, store_complete, enable, system_dataflow_controller,
					 input_horizon_controller03, input_vertical_controller03, output_dia_up_controller03,
					 output_dia_down_controller03, wire_input_left03, wire_input_right03, wire_input_up03,
					 wire_input_buffer03, wire_input_dia_left_above03, wire_input_dia_left_down03,
					 wire_output_horizon03, wire_output_down03, 
					 wire_output_dia_right_down03, wire_output_dia_right_up03, os_complete_output_controller03);


//row 1

MODIFIED_PE0 PE10( clk, rst, os_complete, store_complete, enable, wire_input_left10,
					wire_input_right10, wire_input_up10, wire_input_buffer10, wire_input_dia_left_above10,
					system_dataflow_controller, input_horizon_controller10, input_vertical_controller10,
    				output_dia_controller10, wire_output_horizon10,
					wire_output_buffer_or_down10, wire_output_dia_right_down10, os_complete_output_controller10);

MODIFIED_PE1 PE11( clk, rst, os_complete, store_complete, enable, system_dataflow_controller,
					 input_horizon_controller11, input_vertical_controller11, output_dia_up_controller11,
					 output_dia_down_controller11, wire_input_left11, wire_input_right11, wire_input_up11,
					 wire_input_buffer11, wire_input_dia_left_above11, wire_input_dia_left_down11,
					 wire_output_horizon11, wire_output_down11, 
					 wire_output_dia_right_down11, wire_output_dia_right_up11, os_complete_output_controller11);

MODIFIED_PE1 PE12( clk, rst, os_complete, store_complete, enable, system_dataflow_controller,
					 input_horizon_controller12, input_vertical_controller12, output_dia_up_controller12,
					 output_dia_down_controller12, wire_input_left12, wire_input_right12, wire_input_up12,
					 wire_input_buffer12, wire_input_dia_left_above12, wire_input_dia_left_down12,
					 wire_output_horizon12, wire_output_down12, 
					 wire_output_dia_right_down12, wire_output_dia_right_up12, os_complete_output_controller12);

MODIFIED_PE0 PE13( clk, rst, os_complete, store_complete, enable, wire_input_left13,
					wire_input_right13, wire_input_up13, wire_input_buffer13, wire_input_dia_left_above13,
					system_dataflow_controller, input_horizon_controller13, input_vertical_controller13,
    				output_dia_controller13, wire_output_horizon13,
					wire_output_buffer_or_down13, wire_output_dia_right_down13, os_complete_output_controller13);



//row 2

MODIFIED_PE1 PE20( clk, rst, os_complete, store_complete, enable, system_dataflow_controller,
					 input_horizon_controller20, input_vertical_controller20, output_dia_up_controller20,
					 output_dia_down_controller20, wire_input_left20, wire_input_right20, wire_input_up20,
					 wire_input_buffer20, wire_input_dia_left_above20, wire_input_dia_left_down20,
					 wire_output_horizon20, wire_output_down20, 
					 wire_output_dia_right_down20, wire_output_dia_right_up20, os_complete_output_controller20);

MODIFIED_PE1 PE21( clk, rst, os_complete, store_complete, enable, system_dataflow_controller,
					 input_horizon_controller21, input_vertical_controller21, output_dia_up_controller21,
					 output_dia_down_controller21, wire_input_left21, wire_input_right21, wire_input_up21,
					 wire_input_buffer21, wire_input_dia_left_above21, wire_input_dia_left_down21,
					 wire_output_horizon21, wire_output_down21, 
					 wire_output_dia_right_down21, wire_output_dia_right_up21, os_complete_output_controller21);

MODIFIED_PE0 PE22( clk, rst, os_complete, store_complete, enable, wire_input_left22,
					wire_input_right22, wire_input_up22, wire_input_buffer22, wire_input_dia_left_above22,
					system_dataflow_controller, input_horizon_controller22, input_vertical_controller22,
   					output_dia_controller22, wire_output_horizon22,
					wire_output_buffer_or_down22, wire_output_dia_right_down22, os_complete_output_controller22);

MODIFIED_PE0 PE23( clk, rst, os_complete, store_complete, enable, wire_input_left23,
					wire_input_right23, wire_input_up23, wire_input_buffer23, wire_input_dia_left_above23,
					system_dataflow_controller, input_horizon_controller23, input_vertical_controller23,
    				output_dia_controller23, wire_output_horizon23,
					wire_output_buffer_or_down23, wire_output_dia_right_down23, os_complete_output_controller23);



//row 3

MODIFIED_PE1 PE30( clk, rst, os_complete, store_complete, enable, system_dataflow_controller,
					 input_horizon_controller30, input_vertical_controller30, output_dia_up_controller30,
					 output_dia_down_controller30, wire_input_left30, wire_input_right30, wire_input_up30,
					 wire_input_buffer30, wire_input_dia_left_above30, wire_input_dia_left_down30,
					 wire_output_horizon30, wire_output_down30, 
					 wire_output_dia_right_down30, wire_output_dia_right_up30, os_complete_output_controller30);

MODIFIED_PE0 PE31( clk, rst, os_complete, store_complete, enable, wire_input_left31,
					wire_input_right31, wire_input_up31, wire_input_buffer31, wire_input_dia_left_above31,
					system_dataflow_controller, input_horizon_controller31, input_vertical_controller31,
    				output_dia_controller31, wire_output_horizon31,
					wire_output_buffer_or_down31, wire_output_dia_right_down31, os_complete_output_controller31);

MODIFIED_PE0 PE32( clk, rst, os_complete, store_complete, enable, wire_input_left32,
					wire_input_right32, wire_input_up32, wire_input_buffer32, wire_input_dia_left_above32,
					system_dataflow_controller, input_horizon_controller32, input_vertical_controller32,
    				output_dia_controller32, wire_output_horizon32,
					wire_output_buffer_or_down32, wire_output_dia_right_down32, os_complete_output_controller32);

MODIFIED_PE0 PE33( clk, rst, os_complete, store_complete, enable, wire_input_left33,
					wire_input_right33, wire_input_up33, wire_input_buffer33, wire_input_dia_left_above33,
					system_dataflow_controller, input_horizon_controller33, input_vertical_controller33,
    				output_dia_controller33, wire_output_horizon33,
					wire_output_buffer_or_down33, wire_output_dia_right_down33, os_complete_output_controller33);




endmodule