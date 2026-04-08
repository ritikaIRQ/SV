// 3-bit Gray code counter - Counts in a sequence where only one bit changes per step.

module gray_counter ( input logic clk,
                      input logic rst,
                      output logic [2:0] gray
                      );


                      logic [2:0] binary;
                      always_ff @(posedge clk or negedge rst) begin
                        if(!rst) binary <= 3'b000;
                        else binary <= binary + 1;
                      end


                      assign gray = binary ^ (binary >> 1);

endmodule

