// Edge Detector ( Both Rising and Falling ) - Detects both rising and falling edges of a signal

module edge_detector ( input logic clk,
                        input logic signal,
                        output logic rise,
                        output logic fall
                        );
logic prev_signal;

always_ff@(posedge clk) begin
    prev_signal <= signal;
end

                        assign rise = signal & ~prev_signal;
                        assign fall = ~signal & prev_signal;

endmodule

