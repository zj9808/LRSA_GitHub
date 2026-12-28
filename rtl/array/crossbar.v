module CROSS(  d1, d2, d1_controll, d2_controll, q1, q2);

	input  d1_controll, d2_controll;
	input signed [15:0]d1;
	input signed [15:0]d2;
	output wire signed [15:0]q1;
	output wire signed [15:0]q2;

	assign q1=(d1_controll==1)?d2:d1;
	assign q2=(d2_controll==1)?d2:d1;

endmodule
