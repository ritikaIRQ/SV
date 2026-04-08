// 8-bit parity Checker - Checks if number of 1s in an 8-bit word is even or odd.


module parity( input logic [7:0] data,
               input logic parity,
               output logic error
               );

               assign error = (^(data) ^ parity);

endmodule
