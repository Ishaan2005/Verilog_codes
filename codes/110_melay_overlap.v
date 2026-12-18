module vlsi(input in,reset,clk,output reg out);
localparam s0 = 2'b00;
localparam s1 = 2'b01;
localparam s2 = 2'b10;
reg[1:0] ps,ns;

always@(posedge clk or negedge reset)begin
if(~reset)
    ps <= s0;
else
    ps <= ns;
end

always@(*)begin
    ns = s0;
    out = 1'b0;
case(ps)

    s0: 
        if(in)
            ns = s1;
        else
            ns = s0;

    s1: 
        if(in)
            ns = s2;
        else
            ns = s0;

    s2: 
        if(in)
            ns = s2;
        else begin
            ns = s0;
            out = 1'b1;
        end

    default: begin
            ns = s0;
            out = 1'b0;
        end

    endcase
end
endmodule
