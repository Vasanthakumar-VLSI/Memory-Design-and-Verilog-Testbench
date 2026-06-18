`include"memory.v"
module top;
parameter w=8;
parameter d=12;
parameter aw=$clog2(d);
reg wr,clk,rst;
reg [w-1:0]wdata;
reg valid;
reg [aw-1:0]addr;
wire [w-1:0]rdata;
wire ready;
integer i;
reg [w-1:0]mem[d-1:0];
reg [30*8-1:0]name;
integer a,b;

mem #(.w(w),.d(d)) dut(
		.clk(clk),
		.rst(rst),
		.wr(wr),
		.wdata(wdata),
		.rdata(rdata),
		.valid(valid),
		.ready(ready),
		.addr(addr));
always #5 clk=~clk;
initial begin
	$value$plusargs("Name=%0s",name);
	$value$plusargs("Srt_addr=%0b",a);
	$value$plusargs("No.of_loc=%0b",b);
	$display("Name=%0s",name);
	clk=0;
	reset();
	//write(0,d);
	$readmemh("image.hex",dut.mem);
	read(0,d);
	//$writememh("image.bin",dut.mem);
	case(name)
	"depth":begin
			write(0,d);
			read(0,d);
		  end
	"with_range":begin
					write(0,b);
					read(0,b);
				end
	"addrrange":begin
					write(a,b);
					read(a,b);
				end
	 endcase
end
	initial begin
	#400;
	$stop;
	end
task reset();
begin
	rst=1;
	wr=0;
	wdata=0;
	valid=0;
	addr=0;
	@(posedge clk);
	rst=0;
	end
	endtask

task write(input integer n,m);//n-->start_loc,m-->end_loc
begin
	for(i=n;i<m;i=i+1)begin
		@(posedge clk);
		addr=i;
		valid=1;
		wait(ready==1);
		wr=1;
		wdata=$random;
	end
	@(posedge clk);
	valid=0;
	wr=0;
	addr=0;
end
endtask

task read(input integer n,m);
begin
	for(i=n;i<m;i=i+1)begin
		@(posedge clk);
		valid=1;
		wait(ready==1);
		addr=i;
		wr=0;
	end
	@(posedge clk);
	valid=0;
	wr=1;
	addr=0;
end
endtask
endmodule
