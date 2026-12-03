/*
extended processor thing

1 param: flip , addr, result gets stored to alias and resolved later
2 param: leading trit, 12 trits, exponent offset save (3:1)+ toggle between 12 and 4 trit modes
2 param: super barrel shifter, following the decoding and usage of the 4 trit one, just remove the param 1 mask bit
*/

module ext_processor(
    input wire rst_n,
    input wire clk,
    input wire active,
    input wire [3:0] cmd,
    input wire [3:0] param0,
    input wire [3:0] param1,
    input wire [3:0] param2,

    input wire [23:0] in_t12,
    output reg [23:0] latch_12
);

reg [23:0] latch_12;

reg state;
always@(posedge clk) begin
    //fixed 2 clock run
    //math and latch
    //latch and dash
    if(!rst_n) begin
        state <= 1'b0;
    end
    else if(active) begin
        if(!state) begin        
            //clock zero
            case(cmd)
                4'b0000: begin
                    // 0 param 
                    case(param0)
                        4'b0001: begin
                            
                        end
                    endcase
                end
                4'b0001: begin
                    // 1 param
                    case(param0)
                        4'b0001: begin
                            //flip and write

                        end
                    endcase
                end
                4'b0010: begin
                    // 2 param
                end
                default: begin
                    // 3 param
                end
            endcase
        end else begin
            
        end
    end
end


endmodule