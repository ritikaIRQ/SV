// Parity generator (Even Parity)


// 1- Verilog

module parity_generator (input [7:0] data,
                         output parity
                         );


                         assign parity = ^data;             //XOR of all bits;

endmodule


// 2- System Verilog

module parity_generator (input logic [7:0] data,
                         output logic parity
                         );

                         assign parity = ^data;

endmodule
