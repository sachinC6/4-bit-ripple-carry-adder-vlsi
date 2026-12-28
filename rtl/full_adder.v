
`timescale 1ns/1ps

// 1-Bit Full Adder
// Project: 4-Bit Ripple Carry Adder
// Author: Sachin Chandra

module full_adder (
    input  wire A,
    input  wire B,
    input  wire Cin,
    output wire Sum,
    output wire Cout
);

    // Sum logic
    assign Sum = A ^ B ^ Cin;

    // Carry logic
    assign Cout = (A & B) | (A & Cin) | (B & Cin);

endmodule
