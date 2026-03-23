`timescale 1ns/1ps

module tb_full_adder;

reg a, b, cin;

// Behavioral
wire sum_bh, cout_bh;

// Dataflow
wire sum_df, cout_df;

// Structural
wire sum_st, cout_st;

full_adder_behavioral uut_behavioral (
    .a(a),
    .b(b),
    .cin(cin),
    .sum(sum_bh),
    .cout(cout_bh)
);

full_adder_dataflow uut_dataflow (
    .a(a),
    .b(b),
    .cin(cin),
    .sum(sum_df),
    .cout(cout_df)
);

full_adder_structural uut_structural (
    .a(a),
    .b(b),
    .cin(cin),
    .sum(sum_st),
    .cout(cout_st)
);

initial begin
    $dumpfile("fa_all.vcd");
    $dumpvars(0, tb_full_adder);

    $display("a b cin | BH(sum cout) | DF(sum cout) | ST(sum cout)");

    a=0; b=0; cin=0; #10;
    $display("%b %b  %b  |   %b    %b    |   %b    %b    |   %b    %b",
             a,b,cin,sum_bh,cout_bh,sum_df,cout_df,sum_st,cout_st);

    a=0; b=0; cin=1; #10;
    $display("%b %b  %b  |   %b    %b    |   %b    %b    |   %b    %b",
             a,b,cin,sum_bh,cout_bh,sum_df,cout_df,sum_st,cout_st);

    a=0; b=1; cin=0; #10;
    $display("%b %b  %b  |   %b    %b    |   %b    %b    |   %b    %b",
             a,b,cin,sum_bh,cout_bh,sum_df,cout_df,sum_st,cout_st);

    a=0; b=1; cin=1; #10;
    $display("%b %b  %b  |   %b    %b    |   %b    %b    |   %b    %b",
             a,b,cin,sum_bh,cout_bh,sum_df,cout_df,sum_st,cout_st);

    a=1; b=0; cin=0; #10;
    $display("%b %b  %b  |   %b    %b    |   %b    %b    |   %b    %b",
             a,b,cin,sum_bh,cout_bh,sum_df,cout_df,sum_st,cout_st);

    a=1; b=0; cin=1; #10;
    $display("%b %b  %b  |   %b    %b    |   %b    %b    |   %b    %b",
             a,b,cin,sum_bh,cout_bh,sum_df,cout_df,sum_st,cout_st);

    a=1; b=1; cin=0; #10;
    $display("%b %b  %b  |   %b    %b    |   %b    %b    |   %b    %b",
             a,b,cin,sum_bh,cout_bh,sum_df,cout_df,sum_st,cout_st);

    a=1; b=1; cin=1; #10;
    $display("%b %b  %b  |   %b    %b    |   %b    %b    |   %b    %b",
             a,b,cin,sum_bh,cout_bh,sum_df,cout_df,sum_st,cout_st);

    $finish;
end

endmodule