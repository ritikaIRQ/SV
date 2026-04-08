//Edge detector (Detects a rising edge of a signal) - Detects a rising edge by storing the previous value

// 1- Verilog

module edge(input clk,
            input rst,
            input signal,
            output edg
            );

            reg prev_signal;

            always@(posedge clk or negedge rst) begin
                prev_signal <= signal;
            end

            assign edg = signal & ~prev_signal;

endmodule


// 2- System Verilog

module edge(input logic clk,
            input logic rst,
            input logic signal,
            output logic edg
            );

            logic prev_signal;

            always_ff@(posedge clk or negedge rst) begin
                prev_signal <= signal;
            end

            assign edg = signal & ~pev_signal;

endmodule

