//  D-flip flop with reset

// 1- Verilog

module dff ( input clk,
             input rst,
             input d,
             output reg q
             );

             always@(posedge clk or negedge rst) begin
                if(!rst) q <= 1'b0;
                else q <= d;
             end

endmodule


// 2- System Verilog

module dff (input logic clk,
            input logic rst,
            input logic d,
            output logic q
            );

            always_ff(@posedge clk or negedge rst) begin
                if(!rst)                                              // Active low asynchronous reset (i.e. negedge)
                q <= 1'd0;
                else 
                q <= d;
            end

endmodule 

