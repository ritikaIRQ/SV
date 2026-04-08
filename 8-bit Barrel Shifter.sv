// 8-bit Barrel Shifter - Shifts a given 8-bit input left or right based on control signal

module barrel_shifter( input logic [7:0] in,
                        input logic [2:0] amt,
                        input logic dir,                    // 0 -> left, 1 -> right
                        output logic [7:0] out
                        );

                        always_comb begin
                            if(dir) begin
                                case(amt)
                                    3'd0 : out = in;
                                    3'd1 : out = {in[0],in[7:1]};
                                    3'd2 : out = {in[1:0],in[7:2]};
                                    3'd3 : out = {in[2:0],in[7:3]};
                                    3'd4 : out = {in[3:0],in[7:4]};
                                    3'd5 : out = {in[4:0],in[7:5]};
                                    3'd6 : out = {in[5:0],in[7:6]};
                                    3'd7 : out = {in[6:0],in[7]};
                                    default : out = in;
                                endcase
                            end
                            else begin
                                case(amt)
                                    3'd0 : out = in;
                                    3'd1 : out = {in[6:0],in[7]};
                                    3'd2 : out = {in[5:0],in[7:6]};
                                    3'd3 : out = {in[4:0],in[7:5]};
                                    3'd4 : out = {in[3:0],in[7:4]};
                                    3'd5 : out = {in[2:0],in[7:3]};
                                    3'd6 : out = {in[1:0],in[7:2]};
                                    3'd7 : out = {in[0],in[7:1]};
                                    default : out = in;
                                endcase
                            end
                        end
endmodule


///////////////////////////OR//////////////////////////////////////

//  Right Shift
module barrel_shifter( input logic [7:0] in,
                       input logic [2:0] amt,
                       output logic [7:0] out
                       );


                    logic [7:0] s0, s1;

                    //state 0, shift 0 or 1 bits
                    assign s0 = (amt[0]) ? {in[0],in[7:1]} : in;

                    //state 1, shift 0 or 2 bits
                    assign s1 = (amt[1]) ? {s0[1:0],s0[7:2]} : s0;

                    //state 2, shift 0 or 4 bits
                    assign out = (amt[2]) ? {s1[3:0],s1[7:4]} : s1;

endmodule