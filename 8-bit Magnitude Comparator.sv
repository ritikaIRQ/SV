// 8-bit Magnitude Comparator - Compares two 8-bit numbers and outputs greater, lesser, or equal

module comp ( input logic [7:0] a,
              input logic [7:0] b,
              output logic A_gt, B_gt, Eq
              );

              assign A_gt = (a > b);
              assign B_gt = (a < b);
              assign Eq = (a == b);

endmodule 