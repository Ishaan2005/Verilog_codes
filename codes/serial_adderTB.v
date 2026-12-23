module Testbench;
wire out; 
reg[1:0]in;
reg clk,reset;

vlsi v1(.clk(clk),.reset(reset),.in(in),.out(out));

initial clk = 0;
#5 clk = ~clk;

task()

endtask

endmodule 

