// 4-to-1 Multiplexer


//  1- Verilog

module mux (input [3:0] in,
            input [1:0] sel,
            output o
            );

reg out;
            always@(*) begin
                out = 1'b0;
                case(sel) 
                    2'b00 : out = in[0];
                    2'b01 : out = in[1];
                    2'b10 : out = in[2];
                    2'b11 : out = in[3];
                endcase
            end

            assign o = out;

endmodule 


// 2- System Verilog

module mux( input logic [3:0] in,
            input logic [1:0] sel,
            output logic out
            );

            always_comb begin
                case(sel) 
                    2'b00 : out = in[0];
                    2'b01 : out = in[1];
                    2'b10 : out = in[2];
                    2'b11 : out = in[3];
                    default : out = 1'bx;
                endcase
            end

endmodule