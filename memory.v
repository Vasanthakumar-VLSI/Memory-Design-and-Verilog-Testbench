module mem(clk,rst,wt_rd,wdata,rdata,valid,ready,addr);
parameter w=8;
parameter d=25;
parameter aw=$clog2(d);

input wt_rd,clk,rst;
input [w-1:0]wdata;
input valid;
input [aw-1:0]addr;
output reg [w-1:0]rdata;
output reg ready;
reg [w-1:0]mem[d-1:0];
integer i;

always @(posedge clk)begin
	if(rst==1)
		begin
		rdata=0;
		ready=0;
		for(i=0;i<d;i=i+1)	mem[i]=0;
		end
	else 
	begin
		if(valid==1)begin
			ready=1;
			if(wt_rd==1)
				mem[addr]=wdata;
			else
				rdata=mem[addr];
		end
		else ready=0;
	end
	end
endmodule
