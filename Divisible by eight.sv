// Write a system verilog code that utilizes function to identify and display numbers divisible by 8 within the range of 0 to 100

class divisible_by_eight;


    static void function finddivisiblebyeight();

    int i;

    for( i = 0; i <= 100; i++) begin
        if (i % 8 == 0) $display("Number %0d is divisible by 8",i);
    end
    
    endfunction

endclass

module tb;
    initial begin
        divisible_by_eight::finddivisiblebyeight();                     // Calling finddivisiblbyeight method of the divisible_by_eight class
    end
endmodule


