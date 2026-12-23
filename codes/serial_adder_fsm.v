module vlsi(input clk,reset,input[1:0]in,output reg out);
localparam s0 = 1'b0;
localparam s1 = 1'b1;
reg ps,ns;

always@(posedge clk or negedge reset)begin
    if(~reset)
        ps <= s0;
    else 
        ps <= ns;
end

always@(*)begin
    case(ps)

        s0:
            if(in == 2'b00)begin
                ns = s0;
                out = 1'b0;
            end

            else if(in == 2'b01)begin
                ns = s0;
                out = 1'b1;
            end

            else if(in == 2'b10)begin
                ns = s0;
                out = 1'b1;
            end

            else if(in == 2'b11)begin
                ns = s1;
                out = 1'b0;
            end


        s1:
            if(in == 2'b00)begin
                ns = s0;
                out = 1'b1;
            end

            else if(in == 2'b01)begin
                ns = s1;
                out = 1'b0;
            end

           else if(in == 2'b10)begin
                ns = s1;
                out = 1'b0;
            end

           else if(in == 2'b11)begin
                ns = s1;
                out = 1'b1;
            end

    endcase

end
endmodule
 
