`timescale 1ns/1ps
// Exhaustive test: all 512 input combinations
module tb_ripple_carry_adder_4bit;
    reg  [3:0] A, B;
    reg        Cin;
    wire [3:0] Sum;
    wire       Cout;
    integer i, errors;

    ripple_carry_adder_4bit DUT (.A(A), .B(B), .Cin(Cin), .Sum(Sum), .Cout(Cout));

    initial begin
        $dumpfile("rca4.vcd");
        $dumpvars(0, tb_ripple_carry_adder_4bit);
        errors = 0;
        for (i = 0; i < 512; i = i + 1) begin
            {A, B, Cin} = i;
            #10;
            if ({Cout, Sum} !== (A + B + Cin)) begin
                errors = errors + 1;
                $display("FAIL A=%d B=%d Cin=%b -> %d", A, B, Cin, {Cout, Sum});
            end
        end
        $display("Tested 512 vectors, errors = %0d", errors);
        $finish;
    end
endmodule
