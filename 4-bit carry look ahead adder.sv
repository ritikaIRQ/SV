// 4-bit Carry Look Ahead Adder (CLA)

module cla( input logic [3:0] a,
            input logic [3:0] b,
            input logic cin,
            output [3:0] sum,
            output cout
            );

            logic [3:0] G, P;
            logic C1, C2, C3;

            assign G = a & b;
            assign P = a ^ b;

            // Carry Look-Ahead equations
assign C1 = G[0] | (P[0] & cin);

assign C2 = G[1] |
            (P[1] & G[0]) |
            (P[1] & P[0] & cin);

assign C3 = G[2] |
            (P[2] & G[1]) |
            (P[2] & P[1] & G[0]) |
            (P[2] & P[1] & P[0] & cin);

assign cout = G[3] |
              (P[3] & G[2]) |
              (P[3] & P[2] & G[1]) |
              (P[3] & P[2] & P[1] & G[0]) |
              (P[3] & P[2] & P[1] & P[0] & cin);

// Sum
assign sum[0] = P[0] ^ cin;
assign sum[1] = P[1] ^ C1;
assign sum[2] = P[2] ^ C2;
assign sum[3] = P[3] ^ C3;

endmodule

