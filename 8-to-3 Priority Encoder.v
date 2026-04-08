// 8-to-3 Priority encoder

// 1- Verilog

module enc( input [7:0] in,
            output reg [2:0] out
            );

            always@(*) begin
                casex (in) 
                8'b00000001 : out = 3'd0;
                8'b0000001x : out = 3'd1;
                8'b000001xx : out = 3'd2;
                8'b00001xxx : out = 3'd3;
                8'b0001xxxx : out = 3'd4;
                8'b001xxxxx : out = 3'd5;
                8'b01xxxxxx : out = 3'd6;
                8'b1xxxxxxx : out = 3'd7;
                default : out = 3'd0;
                endcase
            end
endmodule


// 2- System Verilog

module enc( input logic [7:0] in,
            output logic [2:0] out
            );

            always_comb begin
                casex(in)
                8'b00000000 : out = 3'b000;
                8'b00000001 : out = 3'b000;
                8'b0000001x : out = 3'b001;
                8'b000001xx : out = 3'b010;
                8'b00001xxx : out = 3'b011;
                8'b0001xxxx : out = 3'b100;
                8'b001xxxxx : out = 3'b101;
                8'b01xxxxxx : out = 3'b110;
                8'b1xxxxxxx : out = 3'b111;
                default : out = 3'd0;
                endcase
            end
endmodule
