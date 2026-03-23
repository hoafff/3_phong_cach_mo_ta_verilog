# 3 phong cáhc mô tả verilog:

# các bước thực hiện 
- mở phần thư mục chứa oss cad tải về
- cd /d E:\oss_cad\codev1
- chú ý các file: 
+ full_adder_behavioral.v 
+ full_adder_dataflow.v 
+ full_adder_structural.v
+ tb_full_adder.v  // testbench cả 3 phiên bản 
- chạy lần lượt các lệnh này ở terminal:
+   iverilog -o fa_all.out full_adder_behavioral.v full_adder_dataflow.v full_adder_structural.v tb_full_adder.v
+  vvp fa_all.out
+ gtkwave fa_all.vcd

- Trong GTKWave nên add các tín hiệu này:
+ a
+ b
+ cin
+ sum_bh, cout_bh
+ sum_df, cout_df
+ sum_st, cout_st

thự hiện vẽ các fa:
    yosys -p "read_verilog full_adder_behavioral.v; hierarchy -top full_adder_behavioral; proc; opt; clean; select -module full_adder_behavioral; show -stretch -colors 1 -format svg -prefix behavioral"

    yosys -p "read_verilog full_adder_dataflow.v; hierarchy -top full_adder_dataflow; proc; opt; clean; select -module full_adder_dataflow; show -stretch -colors 1 -format svg -prefix dataflow"

    yosys -p "read_verilog full_adder_structural.v; hierarchy -top full_adder_structural; flatten -noscopeinfo; proc; opt; clean; select -module full_adder_structural; show -stretch -colors 1 -format svg -prefix structural"