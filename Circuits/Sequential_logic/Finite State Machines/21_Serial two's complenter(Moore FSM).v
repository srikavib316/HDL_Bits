module top_module (
    input clk,
    input areset,
    input x,
    output z
); 
    reg[1:0]state,next_state;
    
    parameter [1:0]s0=2'd0;
    parameter [1:0]s1=2'd1;
    parameter [1:0]s2=2'd2;
    
    always @(posedge clk or posedge areset)begin
        if(areset)
            state<=s0;
        else
            state<=next_state;
    end
    
    always @(*)begin
        case(state)
            s0:next_state=x?s1:s0;
            s1:next_state=x?s2:s1;
            s2:next_state=x?s2:s1;
            default:next_state=s0;
        endcase
    end
    
    assign z=(state==s1);

endmodule
