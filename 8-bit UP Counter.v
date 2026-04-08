// 8-bit UP Counter with enable

// 1- Verilog

module counter( input clk,
                input rst,
                input ena,
                output reg [7:0] count
                );

                always@(posedge clk) begin
                    if(rst) count <= 8'd0;
                    else if (ena) count <= count + 1;
                 
                end
endmodule 


// 2- System Verilog

module counter( input logic clk,
                input logic rst,
                input logic ena,
                output logic [7:0] count
                );

                always_ff@(posedge clk) begin
                    if(rst) count <= 8'd0;
                    else if (ena) count <= count + 1;
                   
                end

endmodule

