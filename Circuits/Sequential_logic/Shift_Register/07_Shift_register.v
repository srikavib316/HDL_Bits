module top_module (
    input clk,
    input resetn,   
    input in,
    output out
);
    reg[2:0]q;
    always @(posedge clk)
        begin
            if(resetn)
                begin
                    q[0]<=in;
                    q[1]<=q[0];
                    q[2]<=q[1];
                    out<=q[2];
                end
            else 
                begin
                    q<=3'b0;
                    out<=1'b0;
                end
        end
endmodule
       
