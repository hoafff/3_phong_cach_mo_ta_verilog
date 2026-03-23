module xor_gate(output y, input a, input b);
    assign y = a ^ b;
endmodule

module and_gate(output y, input a, input b);
    assign y = a & b;
endmodule

module or_gate(output y, input a, input b);
    assign y = a | b;
endmodule

module full_adder_structural(
    input  a,
    input  b,
    input  cin,
    output sum,
    output cout
);

wire x1, a1, a2, a3, o1;

xor_gate g1(x1, a, b);
xor_gate g2(sum, x1, cin);

and_gate g3(a1, a, b);
and_gate g4(a2, a, cin);
and_gate g5(a3, b, cin);

or_gate  g6(o1, a1, a2);
or_gate  g7(cout, o1, a3);

endmodule