module vlsi(input clk,reset,in,output reg out);
localparam s0 = 2'b00;
localparam s1 = 2'b01;
localparam s2 = 2'b10;
localparam s3 = 2'b11;
reg[1:0]ps,ns;

always@(posedge clk or negedge reset)begin
    if(~reset)
        ps <= s0;
    else 
        ps <= ns;
end

always@(*)begin

out = 1'b0;
ns = s0;

    case(ps)
    
        s0:
            if(in)
                ns <= s1;
            else
                ns <= s0; 

        s1:
            if(in)
                ns <= s2;
            else
                ns <= s0; 

        s2:
            if(in)
                ns <= s2;
            else
                ns <= s3; 

        s3:begin
        out = 1'b1;
            if(in)
                ns <= s1;
            else
                ns <= s0;
            end
        endcase
    end
endmodule
