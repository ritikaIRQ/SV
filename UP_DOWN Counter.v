//UP/DOWN Counter 

module counter(input clk, rst, load, 
                input [3:0] din,
                input control,
                output [3:0] count
                );

                always@(posedge clk) begin
                    if(rst) count <= 4'b0000;
                    else begin
                        if(load) count <= din;
                        else if(control) count <= count + 1;
                        else count <= count - 1;
                    end
                end
endmodule
