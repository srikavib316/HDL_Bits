module top_module(
    input clk,
    input areset,    
    input bump_left,
    input bump_right,
    input ground,
    input dig,
    output walk_left,
    output walk_right,
    output aaah,
    output digging 
); 
    reg[2:0]state,next_state;
    reg [4:0]count;
    parameter [2:0]LEFT=3'd0,
               RIGHT=3'd1,
               FALL_L=3'd2,
             FALL_R=3'd3,
             DIG_L=3'd4,
              DIG_R=3'd5,
              SPLAT=3'd6;
    
    always@(posedge clk or posedge areset)begin
        if(areset)
            state<=LEFT;
        else
            state<=next_state;
    end
    
    always @(posedge clk or posedge areset)begin
        if(areset)
            count<=5'd0;
        else if(state==FALL_L || state==FALL_R)begin
            if(count<5'd20)
                count<=count+5'd1;
        end
        else
            count<=5'd0;
    end
    
    always @(*)begin
        case(state)
        LEFT:begin
                if(!ground)
                    next_state=FALL_L;
                else if(dig)
                    next_state=DIG_L;
                else
                    next_state=bump_left?RIGHT:LEFT;
            end
            RIGHT:begin
                if(!ground)
                    next_state=FALL_R;
                else if(dig)
                    next_state=DIG_R;
                else
                    next_state=bump_right?LEFT:RIGHT;
            end
        FALL_L:begin
            if(!ground)
                next_state=FALL_L;
            else if(count>=5'd20)
                next_state=SPLAT;
            else
                next_state=LEFT;
        end
        
        FALL_R:begin
            if(!ground)
                next_state=FALL_R;
            else if(count>=5'd20)
                next_state=SPLAT;
            else
                next_state=RIGHT;
        end
        DIG_L:begin
            if(ground)
                next_state=DIG_L;
            else
                next_state=FALL_L;
        end
        DIG_R:begin
            if(ground)
                next_state=DIG_R;
            else
                next_state=FALL_R;
        end
        
        SPLAT:next_state=SPLAT;
             default:next_state=LEFT;
        endcase
    end
    
    assign walk_left=(state==LEFT);
    assign walk_right=(state==RIGHT);
    assign aaah=(state==FALL_L)||(state==FALL_R);
    assign digging=(state==DIG_L)||(state==DIG_R);

endmodule
