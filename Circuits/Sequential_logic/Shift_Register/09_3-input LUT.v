module top_module (
    input clk,
    input enable,
    input S,
    input A, B, C,
    output Z 
);
    
    reg [7:0]a;
    always @(posedge clk) 
        begin
            if (enable)
                a<={a[6:0],S};
        end
    assign Z=a[{A,B,C}];
endmodule
