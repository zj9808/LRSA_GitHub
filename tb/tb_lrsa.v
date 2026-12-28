// Self-checking testbench: 3 array shapes x 3 dataflows, random signed data.
// Every result word written to the buffers is compared with a matrix product
// computed here. Address layout of each mode: see README.md.
// Options: +width=0|1|2    run one shape only (same value as array_width)
//          +flow=0|1|2     run one dataflow only (same value as dataflow_controller)
//          +show           print the matrices and the result read from the buffers
//          +data=FILE      read matrices A then B from FILE (needs +width and +flow)
//          +trials=N       default 5, or 1 with +show or +data
//          +seed=N         default 1
//          +vcd            write lrsa.vcd
module tb_lrsa;

	localparam OS=2'b00, SHORT=2'b01, LONG=2'b10;

	reg clk, rst;
	reg [1:0] width, flow;
	wire done;

	integer trials, seed, trial, w, m;
	integer checks, errors, total_errors, total_checks;
	integer nr, nc;                  //rows and columns of the array shape
	integer ar, ac, bc;              //size of A, columns of B (B always has 4 rows)
	integer only_w, only_m, show, fd, got, val;
	reg [8*256-1:0] file;
	integer A[0:12][0:12], B[0:12][0:12];

	modified_main dut(clk, rst, width, flow, done);

	always #5 clk=~clk;

	//---------------- buffer access: 0-7 = a0-a7, 10+n = bn ----------------
	task put(input integer id, input integer addr, input integer val);
		case(id)
			0: dut.a0.bank[addr]=val;    1: dut.a1.bank[addr]=val;
			2: dut.a2.bank[addr]=val;    3: dut.a3.bank[addr]=val;
			4: dut.a4.bank[addr]=val;    5: dut.a5.bank[addr]=val;
			6: dut.a6.bank[addr]=val;    7: dut.a7.bank[addr]=val;
			10: dut.b0.bank[addr]=val;   11: dut.b1.bank[addr]=val;
			12: dut.b2.bank[addr]=val;   13: dut.b3.bank[addr]=val;
			14: dut.b4.bank[addr]=val;   15: dut.b5.bank[addr]=val;
			16: dut.b6.bank[addr]=val;   17: dut.b7.bank[addr]=val;
			19: dut.b9.bank[addr]=val;   20: dut.b10.bank[addr]=val;
			22: dut.b12.bank[addr]=val;  23: dut.b13.bank[addr]=val;
			24: dut.b14.bank[addr]=val;  25: dut.b15.bank[addr]=val;
			default: begin $display("bad buffer id %0d", id); $fatal; end
		endcase
	endtask

	function signed [15:0] get(input integer id, input integer addr);
		case(id)
			0: get=dut.a0.bank[addr];    1: get=dut.a1.bank[addr];
			2: get=dut.a2.bank[addr];    3: get=dut.a3.bank[addr];
			4: get=dut.a4.bank[addr];    5: get=dut.a5.bank[addr];
			6: get=dut.a6.bank[addr];    7: get=dut.a7.bank[addr];
			10: get=dut.b0.bank[addr];   11: get=dut.b1.bank[addr];
			12: get=dut.b2.bank[addr];   13: get=dut.b3.bank[addr];
			14: get=dut.b4.bank[addr];   15: get=dut.b5.bank[addr];
			16: get=dut.b6.bank[addr];   17: get=dut.b7.bank[addr];
			19: get=dut.b9.bank[addr];   20: get=dut.b10.bank[addr];
			22: get=dut.b12.bank[addr];  23: get=dut.b13.bank[addr];
			24: get=dut.b14.bank[addr];  25: get=dut.b15.bank[addr];
			default: get=16'bx;
		endcase
	endfunction

	//buffer that feeds column j from the top
	function integer col_in(input integer j);
		case(width)
			2'b00: col_in=10+j;
			2'b01: case(j) 0:col_in=10; 1:col_in=11; 2:col_in=6;  3:col_in=20;
			               4:col_in=19; 5:col_in=2;  6:col_in=12; default:col_in=13; endcase
			default: case(j) 0:col_in=10; 1:col_in=11; 2:col_in=12; 3:col_in=17; 4:col_in=16;
			               5:col_in=15; 6:col_in=14; 7:col_in=19; 8:col_in=20; 9:col_in=25;
			               10:col_in=24; 11:col_in=23; default:col_in=22; endcase
		endcase
	endfunction

	//buffer that receives column j at the bottom
	function integer col_out(input integer j);
		case(width)
			2'b00: col_out=22+j;
			2'b01: case(j) 0:col_out=14; 1:col_out=15; 2:col_out=25; 3:col_out=24;
			               4:col_out=23; 5:col_out=22; 6:col_out=16; default:col_out=17; endcase
			default: col_out=col_in(j);
		endcase
	endfunction

	//arrival delay of column j; 2*8 loses one cycle at each sub-array crossing
	function integer skew(input integer j);
		skew = (width==2'b01) ? j+(j>=2)+(j>=6) : j;
	endfunction

	task expect_word(input integer id, input integer addr, input integer want);
		begin
			checks=checks+1;
			if(show) $write("%7d", get(id,addr));
			if(get(id,addr)!==want[15:0]) begin
				errors=errors+1;
				if(errors<=5) $display("  mismatch buffer %0d[%0d]: got %0d, want %0d", id, addr, get(id,addr), want);
			end
		end
	endtask

	integer i, j, k, sum, s, wa;
	task run_one;
		reg transpose;
		begin
			case(width) 2'b00:begin nr=4;nc=4;end 2'b01:begin nr=2;nc=8;end default:begin nr=1;nc=13;end endcase
			//a 4*4 array is square: short side runs as long side on the transposed matrix
			transpose=(m==SHORT && width==2'b00);
			flow=transpose ? LONG : m[1:0];

			ar=nr;  ac=(m==OS)?4:nc;  bc=(m==LONG)?nr:nc;
			for(i=0;i<13;i=i+1) for(j=0;j<13;j=j+1) begin
				A[i][j]=$random(seed)%10;  B[i][j]=$random(seed)%10;
			end
			if(fd) begin
				got=0;
				for(i=0;i<ar;i=i+1) for(j=0;j<ac;j=j+1) begin got=got+($fscanf(fd,"%d",val)==1); A[i][j]=val; end
				for(i=0;i<4;i=i+1)  for(j=0;j<bc;j=j+1) begin got=got+($fscanf(fd,"%d",val)==1); B[i][j]=val; end
				if(got!=ar*ac+4*bc) begin
					$display("data file: read %0d numbers, need %0d (A %0dx%0d, B 4x%0d)", got, ar*ac+4*bc, ar, ac, bc);
					$fatal;
				end
			end
			if(show) begin
				$display("A (%0dx%0d)", ar, ac);
				for(i=0;i<ar;i=i+1) begin for(j=0;j<ac;j=j+1) $write("%7d", A[i][j]); $write("\n"); end
				$display("B (4x%0d)", bc);
				for(i=0;i<4;i=i+1)  begin for(j=0;j<bc;j=j+1) $write("%7d", B[i][j]); $write("\n"); end
				$display("result read from the buffers");
			end

			@(negedge clk) rst=1;
			repeat(4) @(negedge clk);
			rst=0;
			wait(dut.system_reset===1'b0);
			@(negedge clk);

			if(m==OS) begin               //C[nr][nc] = A[nr][4] * B[4][nc]
				s=(width==2'b00)?5:2;
				for(k=0;k<4;k=k+1) begin
					for(i=0;i<nr;i=i+1) put(i, s+i+k, A[i][k]);
					for(j=0;j<nc;j=j+1) put(col_in(j), s+skew(j)+k, B[k][j]);
				end
			end
			else if(m==LONG || transpose) begin //stationary A, 4 input vectors B[k]
				s=(width==2'b00)?12:(width==2'b01)?11:14;
				for(i=0;i<nr;i=i+1) for(j=0;j<nc;j=j+1)
					put(col_in(j), nr-i, transpose ? A[j][i] : A[i][j]);
				for(k=0;k<4;k=k+1) for(i=0;i<nr;i=i+1) put(i, s+i+k, B[k][i]);
			end
			else begin                    //short side
				s=(width==2'b01)?11:14;
				wa=(width==2'b01)?1:2;
				for(j=0;j<nc;j=j+1) begin
					for(i=0;i<nr;i=i+1) put(col_in(j), wa+nr-1-i, A[i][j]);
					for(k=0;k<4;k=k+1) put(col_in(j), s+skew(j)+k, B[k][j]);
				end
			end

			fork : wait_done
				begin wait(done===1'b0); wait(done===1'b1); disable wait_done; end
				begin repeat(200) @(posedge clk); errors=errors+1; $display("  timeout"); disable wait_done; end
			join
			repeat(2) @(negedge clk);

			if(m==OS)
				for(i=0;i<nr;i=i+1) begin
					for(j=0;j<nc;j=j+1) begin
						sum=0; for(k=0;k<4;k=k+1) sum=sum+A[i][k]*B[k][j];
						expect_word(col_out(j), ((width==2'b00)?29:(width==2'b01)?27:26)+i, sum);
					end
					if(show) $write("\n");
				end
			else if(m==LONG || transpose)
				for(k=0;k<4;k=k+1) begin
					for(j=0;j<nc;j=j+1) begin
						sum=0; for(i=0;i<nr;i=i+1) sum=sum+B[k][i]*(transpose ? A[j][i] : A[i][j]);
						expect_word(col_out(j), ((width==2'b00)?18:(width==2'b01)?15:17)+skew(j)+k, sum);
					end
					if(show) $write("\n");
				end
			else
				for(k=0;k<4;k=k+1) begin
					for(i=0;i<nr;i=i+1) begin
						sum=0; for(j=0;j<nc;j=j+1) sum=sum+A[i][j]*B[k][j];
						if(width==2'b01) expect_word(4+i, 23+i+k, sum);
						else             expect_word(3, 29+k, sum);
					end
					if(show) $write("\n");
				end
		end
	endtask

	initial begin
		clk=1; rst=1; width=0; flow=0; total_errors=0; total_checks=0;
		show=$test$plusargs("show"); fd=0;
		if(!$value$plusargs("width=%d", only_w)) only_w=-1;
		if(!$value$plusargs("flow=%d", only_m)) only_m=-1;
		if(only_w<-1 || only_w>2 || only_m<-1 || only_m>2) begin $display("+width and +flow must be 0, 1 or 2"); $fatal; end
		if($value$plusargs("data=%s", file)) begin
			if(only_w<0 || only_m<0) begin $display("+data needs both +width and +flow"); $fatal; end
			fd=$fopen(file, "r");
			if(!fd) begin $display("cannot open %0s", file); $fatal; end
		end
		if(!$value$plusargs("trials=%d", trials)) trials=(show || fd) ? 1 : 5;
		if(fd) trials=1;
		if(!$value$plusargs("seed=%d", seed)) seed=1;
		if($test$plusargs("vcd")) begin $dumpfile("lrsa.vcd"); $dumpvars(0, tb_lrsa); end

		for(m=0;m<3;m=m+1) for(w=0;w<3;w=w+1)
		if((only_m<0 || only_m==m) && (only_w<0 || only_w==w)) begin
			width=w[1:0]; checks=0; errors=0;
			for(trial=0;trial<trials;trial=trial+1) run_one;
			$display("%s  %-5s  %-4s  %0d words, %0d errors", errors ? "FAIL" : "PASS",
				(m==OS)?"OS":(m==SHORT)?"SHORT":"LONG", (w==0)?"4x4":(w==1)?"2x8":"1x13", checks, errors);
			total_errors=total_errors+errors; total_checks=total_checks+checks;
		end
		if(total_errors || total_checks==0) begin $display("FAILED: %0d errors", total_errors); $fatal; end
		$display("ALL PASSED: %0d words checked", total_checks);
		$finish;
	end

endmodule