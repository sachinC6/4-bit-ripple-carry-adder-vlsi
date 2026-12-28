
`timescale 1ns/1ps

// Full Adder Testbench
// Author: Sachin Chandra

module tb_full_adder;

    reg A, B, Cin;
    wire Sum, Cout;

    integer i;

    // Instantiate the Full Adder
    full_adder DUT (
        .A(A),
        .B(B),
        .Cin(Cin),
        .Sum(Sum),
        .Cout(Cout)
    );

    initial begin
        $dumpfile("full_adder.vcd");
        $dumpvars(0, tb_full_adder);

        $display("A B Cin | Sum Cout");
        $display("-------------------");

        for (i = 0; i < 8; i = i + 1) begin
            {A, B, Cin} = i;
            #10;

            $display("%b %b  %b  |  %b    %b",
                     A, B, Cin, Sum, Cout);

            if ({Cout, Sum} !== (A + B + Cin))
                $display("ERROR: Incorrect output!");
        end

        $display("Test completed.");
        $finish;
    end

endmodule
