module top_module(
    input clk,
    input areset,    
    input bump_left,
    input bump_right,
    input ground,
    output walk_left,
    output walk_right,
    output aaah 
);
    reg [1:0]state,next_state;
    parameter [1:0]LEFT=2'd0;
    parameter [1:0]RIGHT=2'd1;
    parameter [1:0]FALL_L=2'd2;
    parameter [1:0]FALL_R=2'd3;
    
    always @(posedge clk or posedge areset)begin
        if(areset)
            state<=LEFT;
        else
            state<=next_state;
    end
    
    always @(*)begin
        case(state)
            LEFT:begin
                if(ground)
                    next_state=bump_left?RIGHT:LEFT;
                else
                    next_state=FALL_L;
            end
            RIGHT:begin
                if(ground)
                    next_state=bump_right?LEFT:RIGHT;
                else 
                    next_state=FALL_R;
            end
            FALL_R:begin
                if(ground)
                    next_state=RIGHT;
                else
                    next_state=FALL_R;
            end
            FALL_L:begin
                if(ground)
                    next_state=LEFT;
                else
                    next_state=FALL_L;
            end
            default:next_state=LEFT;
        endcase
    end
    
    assign walk_left= (state==LEFT);
    assign walk_right= (state==RIGHT);
    assign aaah= (state==FALL_L ||state==FALL_R);
endmodule
        


