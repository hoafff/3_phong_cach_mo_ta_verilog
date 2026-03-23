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