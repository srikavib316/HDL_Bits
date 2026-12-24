module top_module (
    input clk,
    input reset,   
    input s,
    input w,
    output z
);
    reg state,next_state;
    reg [1:0]cycles;
    reg [1:0]ones;
    reg zz;
    
    parameter A=1'b0;
    parameter B=1'b1;
    
    always @(posedge clk)begin
        if(reset)begin
            state<=A;
        cycles<=2'b00;
        ones<=2'b00;
        zz<=1'b0;
        end
        else begin
            state<=next_state;
            zz<=1'b0;
            
            if(state==B)begin
                if(cycles==2'd10)begin
                    zz<=(ones+w==2'b10);
                    cycles<=2'b00;
                    ones<=2'b00;
                end
                else begin
                    cycles<=cycles+2'b01;
                    ones<=ones+w;
                end
            end
        end
    end
    
    always @(*)begin
        case(state)
            A:next_state=s?B:A;
            B:next_state=B;
            default:next_state=1'b0;
        endcase
    end
    
    assign z=zz;
    

endmodule
