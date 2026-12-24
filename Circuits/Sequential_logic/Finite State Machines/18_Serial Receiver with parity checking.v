module top_module(
    input clk,
    input in,
    input reset,   
    output [7:0] out_byte,
    output done
); 
    reg [2:0]state,next_state;
    reg [2:0]count;
    reg [7:0]data;
    wire odd;
    wire p_reset;
    
    parameter [2:0]IDLE=3'd0;
    parameter [2:0]DATA=3'd1;
    parameter [2:0]PAR=3'd2;
    parameter [2:0]STOP=3'd3;
    parameter [2:0]DONE=3'd4;
    parameter [2:0]ERR=3'd5;
    
    assign p_reset=reset|(state==IDLE)|(state==DONE)|(state==ERR);
    parity p(.clk(clk),
             .reset(p_reset),
             .in(in),
             .odd(odd)
            );
    always @(posedge clk)begin
        if(reset)
            state<=IDLE;
        else
            state<=next_state;
    end
    
    always @(posedge clk)begin
        if(reset)
            count<=3'd0;
        else if(state==DATA)
            count<=count+3'd1;
        else
            count<=3'd0;
    end
    
    always @(*)begin
        case(state)
            IDLE:next_state=in?IDLE:DATA;
            DATA:next_state=(count==3'd7)?PAR:DATA;
            PAR:next_state=STOP;
            STOP:next_state=!in?ERR:(odd?DONE:IDLE);
            DONE:next_state=in?IDLE:DATA;
            ERR:next_state=in?IDLE:ERR;
            default:next_state=IDLE;
        endcase
    end
    
    always @(posedge clk)begin
        if(state==DATA)
            data<={in,data[7:1]};
    end
    
    assign done=(state==DONE);
    assign out_byte=data;
endmodule
