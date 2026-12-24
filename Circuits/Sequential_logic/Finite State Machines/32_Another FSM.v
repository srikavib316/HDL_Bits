module top_module (
    input clk,
    input resetn,    
    input x,
    input y,
    output f,
    output g
);
    reg[3:0]state,next_state;
    
    parameter [3:0]A=4'd0;
    parameter [3:0]F=4'd1;
    parameter [3:0]X0=4'd2;
    parameter [3:0]X1=4'd3;
    parameter [3:0]X10=4'd4;
    parameter [3:0]G1=4'd5;
    parameter [3:0]G2=4'd6;
    parameter [3:0]GON=4'd7;
    parameter [3:0]GOFF=4'd8;
    
    
    always @(posedge clk)begin
        if(!resetn)
            state<=A;
        else
            state<=next_state;
    end
    
    always @(*)begin
        case(state)
            A:next_state=F;
            F:next_state=X0;
            X0:next_state=x?X1:X0;
            X1:next_state=x?X1:X10;
            X10:next_state=x?G1:X0;
            G1:next_state=y?GON:G2;
            G2:next_state=y?GON:GOFF;
            GON:next_state=GON;
            GOFF:next_state=GOFF;
            default:next_state=A;
        endcase
    end
    
    assign f=state==F;
    assign g=(state==G1)||(state==G2)||(state==GON);
    

endmodule
