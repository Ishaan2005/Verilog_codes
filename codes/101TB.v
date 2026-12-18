module Testbench;
reg in,clk,reset;
wire out;
vlsi v1(.in(in),.clk(clk),.reset(reset),.out(out));

initial clk = 0;
always begin
#5 clk = ~clk;
end


initial begin 
$dumpfile("vlsi.vcd");
$dumpvars(0,Testbench);
$monitor($time,"in = %b,reset = %b, out = %b",in,reset,out);
#2 reset = 1;
#10 reset = 0;in = 1;
#5 in = 0;
#7 in = 1;
#16 in = 1;
#18 in = 0;
#17 in = 1;
$finish;
end
endmodule
