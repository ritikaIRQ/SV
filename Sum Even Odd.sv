// Write a SystemVerilog program that utilizes a function to calculate the sum of two numbers and determine whether the result is odd or even.

module even_odd;

    int a;
    int b;
    int result;
    bit isEven;

    function int add (input int x, input int y);
        add = x + y;
    endfunction

    function bit check_even(input int sum);
        check_even = (sum % 2 == 0);
    endfunction

    initial begin

        result = add(a,b);
        isEven = check_even(result);

        $display("Numbers are a = %0d and b = %0d",a,b);
        $display("Sum = %0d",result);

        if(isEven) $display("The sum is Even");
        else $display("The sum is Odd");

    end

endmodule



