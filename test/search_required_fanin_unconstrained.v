module search_required_fanin_unconstrained (clk, in0, in1, out0);
  input clk, in0, in1;
  output out0;
  wire q0, q1, n_a, n_b, n_g, n_out;
  DFF_X1 ff_in0 (.D(in0), .CK(clk), .Q(q0));
  DFF_X1 ff_in1 (.D(in1), .CK(clk), .Q(q1));
  BUF_X2 buf_a (.A(q0), .Z(n_a));
  BUF_X4 buf_b (.A(q1), .Z(n_b));
  NAND2_X1 nand0 (.A1(n_a), .A2(n_b), .ZN(n_g));
  BUF_X1 buf_out (.A(n_g), .Z(n_out));
  DFF_X1 ff_out (.D(n_out), .CK(clk), .Q(out0));
endmodule
