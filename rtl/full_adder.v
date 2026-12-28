
`timescale 1ns/1ps

// Project: 4-Bit Ripple Carry Adder
// Module: 1-Bit Full Adder
// Author: Sachin Chandra

module full_adder (
    input  wire A,
    input  wire B,
    input  wire Cin,
    output wire Sum,
    output wire Cout
);

    // Sum output
    assign Sum = A ^ B ^ Cin;

    // Carry output
    assign Cout = (A & B) | (A & Cin) | (B & Cin);

endmodule
