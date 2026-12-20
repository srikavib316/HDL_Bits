module top_module(
    input clk,
    input areset,    
    input bump_left,
    input bump_right,
    output walk_left,
    output walk_right
);   

    reg state, next_state;
    parameter LEFT=1'b0;
    parameter RIGHT=1'b1;

    always @(*) begin
        case(state)
            LEFT:next_state=bump_left?RIGHT:LEFT;
            RIGHT:next_state=bump_right?LEFT:RIGHT;
            default:next_state=1'b0;
        endcase
    end

    always @(posedge clk, posedge areset) begin
        if(areset)
            state<=1'b0;
        else
            state<=next_state;
    end
    assign walk_left=(state==LEFT);
    assign walk_right=(state==RIGHT);

   
endmodule
