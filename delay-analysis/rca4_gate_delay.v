`timescale 1ns/1ps
// Gate-level model with ASSUMED delays: XOR = 2 ns, AND/OR = 1 ns
module fa_delay (input A, input B, input Cin, output Sum, output Cout);
    wire P, G, T;
    xor #2 (P, A, B);
    xor #2 (Sum, P, Cin);
    and #1 (G, A, B);
    and #1 (T, P, Cin);
    or  #1 (Cout, G, T);
endmodule

module tb_delay;
    reg  [3:0] A, B;
    reg        Cin;
    wire [3:0] S;
    wire       C1, C2, C3, Cout;
    integer from, to, worst, d;
    realtime start, last;

    fa_delay f0 (A[0], B[0], Cin, S[0], C1);
    fa_delay f1 (A[1], B[1], C1,  S[1], C2);
    fa_delay f2 (A[2], B[2], C2,  S[2], C3);
    fa_delay f3 (A[3], B[3], C3,  S[3], Cout);

    always @(S or Cout) last = $realtime;

    task measure(input [8:0] v0, input [8:0] v1, output integer delay);
        begin
            {A, B, Cin} = v0; #50;
            start = $realtime; last = start;
            {A, B, Cin} = v1; #50;
            delay = last - start;
        end
    endtask

    initial begin
        measure({4'b1111, 4'b0000, 1'b0}, {4'b1111, 4'b0000, 1'b1}, d);
        $display("Cin 0->1 with A=1111, B=0000: %0d ns", d);
        worst = 0;
        for (from = 0; from < 512; from = from + 1)
            for (to = 0; to < 512; to = to + 1) begin
                measure(from, to, d);
                if (d > worst) worst = d;
            end
        $display("Worst settling time over all input transitions: %0d ns", worst);
        $finish;
    end
endmodule
