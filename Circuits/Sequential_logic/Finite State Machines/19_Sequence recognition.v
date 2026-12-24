module top_module(
    input clk,
    input reset,    
    input in,
    output disc,
    output flag,
    output err
);
    reg[3:0]state,next_state;
    
    parameter [3:0]s0=4'd0;
    parameter [3:0]s1=4'd1;
    parameter [3:0]s2=4'd2;
    parameter [3:0]s3=4'd3;
    parameter [3:0]s4=4'd4;
    parameter [3:0]s5=4'd5;
    parameter [3:0]s6=4'd6;
    parameter [3:0]ERR=4'd7;
    parameter [3:0]DISC=4'd8;
    parameter [3:0]FLAG=4'd9;
    
    
    always @(posedge clk)begin
        if(reset)
            state<=s0;
        else 
            state<=next_state;
    end
    
    always @(*)begin
        case(state)
            s0:next_state=in?s1:s0;
            s1:next_state=in?s2:s0;
            s2:next_state=in?s3:s0;
            s3:next_state=in?s4:s0;
            s4:next_state=in?s5:s0;
            s5:next_state=in?s6:DISC;
            s6:next_state=in?ERR:FLAG;
            ERR:next_state=in?ERR:s0;
            DISC:next_state=in?s1:s0;
            FLAG:next_state=in?s1:s0;
            default:next_state=s0;
        endcase
    end
    
    assign disc=(state==DISC);
    assign flag=(state==FLAG);
    assign err=(state==ERR);
endmodule
