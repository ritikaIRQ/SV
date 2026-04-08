// Universal Shift Register

module uni(input clk, rst,
            input [3:0] din,
            input [1:0] s,
            output reg [3:0] q
           );

           always@(posedge clk) begin
            if(rst) q <= 0;
            else begin
                if (s[0] == 0 && s[1] == 0) q <= q;
                else if (s[0] == 1 && s[1] == 0) q <= q >> 1;
                else if (s[0] == 0 && s[1] == 1) q <= q << 1;
                else if (s[0] == 1 && s[1] == 1) q <= din;
            end
           end
           endmodule
