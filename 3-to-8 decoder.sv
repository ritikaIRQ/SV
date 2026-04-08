// 3-to-8 Decoder - Decodes a 3-bit input to an 8-bit output with one-hot encoding

module dec ( input logic [2:0] in,
             input logic ena,
             output logic [7:0] out
             );


             always_comb begin
                out = 8'd0;
                if(ena) begin
                    case(in)
                        3'd0 : out = 8'b0000_0001;
                        3'd1 : out = 8'b0000_0010;
                        3'd2 : out = 8'b0000_0100;
                        3'd3 : out = 8'b0000_1000;
                        3'd4 : out = 8'b0001_0000;
                        3'd5 : out = 8'b0010_0000;
                        3'd6 : out = 8'b0100_0000;
                        3'd7 : out = 8'b1000_0000;
                        default : out = 8'b0000_0000;
                    endcase
                end
            end

endmodule



//////////////////////////////OR////////////////////

module dec ( input logic [2:0] in,
             output logic [7:0] out
             );

             always_comb begin
                out = 8'd0;
                out[in] = 1'b1;
             end

endmodule

