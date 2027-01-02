
module hamming_transmitter ( clk, rst_n, Tx_start, Tx_data, Tx_busy, 
        Tx_link_out );
  input [10:0] Tx_data;
  output [14:0] Tx_link_out;
  input clk, rst_n, Tx_start;
  output Tx_busy;
  wire   ns_0_, n34, n1, n2, n3, n4, n5, n6, n7, n8, n9, n10, n11, n12, n13,
         n14, n15, n16, n17, n18, n19, n20, n21, n22, n23, n24, n25, n26, n27,
         n28, n29, n30, n31, n32, n33, n35;

  DFFR_X1 cs_reg_1_ ( .D(n1), .CK(clk), .RN(rst_n), .QN(n34) );
  INV_X1 U20 ( .A(n14), .ZN(n1) );
  INV_X1 U22 ( .A(Tx_data[10]), .ZN(n3) );
  INV_X1 U23 ( .A(Tx_data[9]), .ZN(n4) );
  INV_X1 U24 ( .A(Tx_data[8]), .ZN(n5) );
  INV_X1 U25 ( .A(Tx_data[7]), .ZN(n6) );
  INV_X1 U26 ( .A(Tx_data[6]), .ZN(n7) );
  INV_X1 U27 ( .A(Tx_data[5]), .ZN(n8) );
  INV_X1 U28 ( .A(Tx_data[4]), .ZN(n9) );
  INV_X1 U29 ( .A(Tx_data[3]), .ZN(n10) );
  INV_X1 U30 ( .A(Tx_data[2]), .ZN(n11) );
  INV_X1 U31 ( .A(Tx_data[1]), .ZN(n12) );
  INV_X1 U32 ( .A(Tx_data[0]), .ZN(n13) );
  XOR2_X1 U33 ( .A(n17), .B(n18), .Z(n16) );
  XOR2_X1 U34 ( .A(n19), .B(n20), .Z(n17) );
  XOR2_X1 U35 ( .A(n22), .B(n23), .Z(n21) );
  XOR2_X1 U36 ( .A(n20), .B(n24), .Z(n23) );
  XOR2_X1 U37 ( .A(Tx_data[10]), .B(Tx_data[7]), .Z(n20) );
  XOR2_X1 U38 ( .A(n11), .B(n25), .Z(n22) );
  XOR2_X1 U39 ( .A(Tx_data[9]), .B(Tx_data[4]), .Z(n25) );
  XOR2_X1 U40 ( .A(n27), .B(n28), .Z(n26) );
  XOR2_X1 U41 ( .A(n29), .B(n18), .Z(n28) );
  XOR2_X1 U42 ( .A(Tx_data[4]), .B(Tx_data[6]), .Z(n18) );
  XOR2_X1 U43 ( .A(n10), .B(n30), .Z(n27) );
  XOR2_X1 U44 ( .A(Tx_data[9]), .B(Tx_data[8]), .Z(n30) );
  XOR2_X1 U46 ( .A(n32), .B(n33), .Z(n31) );
  XOR2_X1 U47 ( .A(Tx_data[8]), .B(Tx_data[7]), .Z(n33) );
  XOR2_X1 U48 ( .A(n19), .B(n24), .Z(n32) );
  XOR2_X1 U49 ( .A(Tx_data[3]), .B(Tx_data[5]), .Z(n24) );
  XOR2_X1 U50 ( .A(n13), .B(n29), .Z(n19) );
  XOR2_X1 U51 ( .A(Tx_data[1]), .B(Tx_data[2]), .Z(n29) );
  NAND2_X1 U52 ( .A1(n34), .A2(n2), .ZN(Tx_busy) );
  DFFR_X1 cs_reg_0_ ( .D(ns_0_), .CK(clk), .RN(rst_n), .Q(n35), .QN(n2) );
  NOR2_X1 U3 ( .A1(n15), .A2(n11), .ZN(Tx_link_out[6]) );
  OAI21_X1 U4 ( .B1(n15), .B2(n10), .A(n14), .ZN(Tx_link_out[7]) );
  OAI21_X1 U5 ( .B1(n26), .B2(n15), .A(n14), .ZN(Tx_link_out[1]) );
  OAI21_X1 U6 ( .B1(n16), .B2(n15), .A(n14), .ZN(Tx_link_out[3]) );
  OAI21_X1 U7 ( .B1(n21), .B2(n15), .A(n14), .ZN(Tx_link_out[2]) );
  OAI21_X1 U8 ( .B1(n15), .B2(n13), .A(n14), .ZN(Tx_link_out[4]) );
  OAI21_X1 U9 ( .B1(n15), .B2(n12), .A(n14), .ZN(Tx_link_out[5]) );
  OAI21_X1 U10 ( .B1(n15), .B2(n8), .A(n14), .ZN(Tx_link_out[9]) );
  NOR2_X1 U11 ( .A1(n31), .A2(n15), .ZN(Tx_link_out[0]) );
  OAI21_X1 U12 ( .B1(n15), .B2(n5), .A(n14), .ZN(Tx_link_out[12]) );
  OAI21_X1 U13 ( .B1(n15), .B2(n4), .A(n14), .ZN(Tx_link_out[13]) );
  OAI21_X1 U14 ( .B1(n15), .B2(n7), .A(n14), .ZN(Tx_link_out[10]) );
  NOR2_X1 U15 ( .A1(n15), .A2(n9), .ZN(Tx_link_out[8]) );
  OAI21_X1 U16 ( .B1(n15), .B2(n6), .A(n14), .ZN(Tx_link_out[11]) );
  OAI21_X1 U17 ( .B1(n15), .B2(n3), .A(n14), .ZN(Tx_link_out[14]) );
  AND2_X1 U18 ( .A1(Tx_start), .A2(n2), .ZN(ns_0_) );
  NAND2_X1 U19 ( .A1(n35), .A2(n34), .ZN(n14) );
  OR2_X1 U21 ( .A1(n35), .A2(n34), .ZN(n15) );
endmodule


module hamming_receiver ( clk, rst_n, Rx_link_in, Rx_data, RX_error, Rx_valid
 );
  input [14:0] Rx_link_in;
  output [10:0] Rx_data;
  input clk, rst_n;
  output RX_error, Rx_valid;
  wire   ns_0_, N58, N59, N60, N61, N62, N63, N64, N65, N66, N67, N68, N69,
         N70, n6, n1, n2, n3, n4, n5, n7, n8, n9, n10, n11, n12, n13, n14, n15,
         n16, n17, n18, n19, n20, n21, n22, n23, n24, n25, n26, n27, n28, n29,
         n30, n31, n32, n33, n34, n35, n36, n37, n38, n39, n40, n41, n42, n43,
         n44, n45, n46, n47, n48;

  DFFR_X1 cs_reg_0_ ( .D(ns_0_), .CK(clk), .RN(rst_n), .Q(n1), .QN(n6) );
  DFFR_X1 RX_error_reg ( .D(N70), .CK(clk), .RN(rst_n), .Q(RX_error) );
  DFFR_X1 Rx_data_reg_10_ ( .D(N69), .CK(clk), .RN(rst_n), .Q(Rx_data[10]) );
  DFFR_X1 Rx_data_reg_9_ ( .D(N68), .CK(clk), .RN(rst_n), .Q(Rx_data[9]) );
  DFFR_X1 Rx_data_reg_8_ ( .D(N67), .CK(clk), .RN(rst_n), .Q(Rx_data[8]) );
  DFFR_X1 Rx_data_reg_7_ ( .D(N66), .CK(clk), .RN(rst_n), .Q(Rx_data[7]) );
  DFFR_X1 Rx_data_reg_6_ ( .D(N65), .CK(clk), .RN(rst_n), .Q(Rx_data[6]) );
  DFFR_X1 Rx_data_reg_5_ ( .D(N64), .CK(clk), .RN(rst_n), .Q(Rx_data[5]) );
  DFFR_X1 Rx_data_reg_4_ ( .D(N63), .CK(clk), .RN(rst_n), .Q(Rx_data[4]) );
  DFFR_X1 Rx_data_reg_3_ ( .D(N62), .CK(clk), .RN(rst_n), .Q(Rx_data[3]) );
  DFFR_X1 Rx_data_reg_2_ ( .D(N61), .CK(clk), .RN(rst_n), .Q(Rx_data[2]) );
  DFFR_X1 Rx_data_reg_1_ ( .D(N60), .CK(clk), .RN(rst_n), .Q(Rx_data[1]) );
  DFFR_X1 Rx_data_reg_0_ ( .D(N59), .CK(clk), .RN(rst_n), .Q(Rx_data[0]) );
  DFFR_X1 Rx_valid_reg ( .D(N58), .CK(clk), .RN(rst_n), .Q(Rx_valid) );
  INV_X1 U22 ( .A(Rx_link_in[14]), .ZN(n2) );
  INV_X1 U23 ( .A(n16), .ZN(n3) );
  INV_X1 U24 ( .A(Rx_link_in[13]), .ZN(n4) );
  INV_X1 U25 ( .A(Rx_link_in[12]), .ZN(n5) );
  INV_X1 U26 ( .A(Rx_link_in[11]), .ZN(n7) );
  INV_X1 U27 ( .A(Rx_link_in[10]), .ZN(n8) );
  INV_X1 U28 ( .A(Rx_link_in[9]), .ZN(n9) );
  INV_X1 U29 ( .A(Rx_link_in[8]), .ZN(n10) );
  INV_X1 U30 ( .A(Rx_link_in[7]), .ZN(n11) );
  INV_X1 U31 ( .A(Rx_link_in[6]), .ZN(n12) );
  INV_X1 U32 ( .A(Rx_link_in[5]), .ZN(n13) );
  INV_X1 U33 ( .A(Rx_link_in[4]), .ZN(n14) );
  INV_X1 U34 ( .A(Rx_link_in[0]), .ZN(n15) );
  NAND2_X1 U35 ( .A1(n3), .A2(n18), .ZN(N70) );
  OAI211_X1 U36 ( .C1(n19), .C2(n20), .A(n17), .B(n6), .ZN(n18) );
  NAND4_X1 U37 ( .A1(n15), .A2(n8), .A3(n21), .A4(n7), .ZN(n20) );
  NAND4_X1 U39 ( .A1(Rx_link_in[9]), .A2(Rx_link_in[7]), .A3(n24), .A4(n25), 
        .ZN(n17) );
  NAND3_X1 U40 ( .A1(Rx_link_in[12]), .A2(Rx_link_in[11]), .A3(Rx_link_in[13]), 
        .ZN(n26) );
  NAND4_X1 U41 ( .A1(n27), .A2(n28), .A3(n29), .A4(n30), .ZN(n16) );
  XOR2_X1 U42 ( .A(n31), .B(n32), .Z(n30) );
  XNOR2_X1 U43 ( .A(n15), .B(n33), .ZN(n32) );
  XNOR2_X1 U44 ( .A(n5), .B(Rx_link_in[11]), .ZN(n33) );
  XOR2_X1 U45 ( .A(n34), .B(n35), .Z(n31) );
  XOR2_X1 U46 ( .A(n36), .B(n37), .Z(n29) );
  XOR2_X1 U47 ( .A(n38), .B(n39), .Z(n37) );
  XOR2_X1 U48 ( .A(n34), .B(Rx_link_in[3]), .Z(n36) );
  XNOR2_X1 U49 ( .A(Rx_link_in[4]), .B(n40), .ZN(n34) );
  XOR2_X1 U50 ( .A(n41), .B(n42), .Z(n28) );
  XOR2_X1 U51 ( .A(Rx_link_in[2]), .B(n43), .Z(n42) );
  XNOR2_X1 U52 ( .A(n10), .B(Rx_link_in[6]), .ZN(n43) );
  XOR2_X1 U53 ( .A(n44), .B(n39), .Z(n41) );
  XNOR2_X1 U54 ( .A(n7), .B(Rx_link_in[14]), .ZN(n39) );
  XNOR2_X1 U55 ( .A(Rx_link_in[13]), .B(n35), .ZN(n44) );
  XNOR2_X1 U56 ( .A(n9), .B(Rx_link_in[7]), .ZN(n35) );
  XOR2_X1 U57 ( .A(n45), .B(n46), .Z(n27) );
  XNOR2_X1 U58 ( .A(n4), .B(n47), .ZN(n46) );
  XNOR2_X1 U59 ( .A(n11), .B(Rx_link_in[1]), .ZN(n47) );
  XOR2_X1 U60 ( .A(n48), .B(n38), .Z(n45) );
  XNOR2_X1 U61 ( .A(n8), .B(Rx_link_in[8]), .ZN(n38) );
  XNOR2_X1 U62 ( .A(Rx_link_in[12]), .B(n40), .ZN(n48) );
  XNOR2_X1 U63 ( .A(n13), .B(Rx_link_in[6]), .ZN(n40) );
  OAI21_X1 U3 ( .B1(n16), .B2(n17), .A(n23), .ZN(N58) );
  NOR2_X1 U4 ( .A1(n14), .A2(n23), .ZN(N59) );
  NOR2_X1 U5 ( .A1(n13), .A2(n23), .ZN(N60) );
  NOR2_X1 U6 ( .A1(n12), .A2(n23), .ZN(N61) );
  NOR2_X1 U7 ( .A1(n11), .A2(n23), .ZN(N62) );
  NOR2_X1 U8 ( .A1(n10), .A2(n23), .ZN(N63) );
  NOR2_X1 U9 ( .A1(n9), .A2(n23), .ZN(N64) );
  NOR2_X1 U10 ( .A1(n7), .A2(n23), .ZN(N66) );
  NOR2_X1 U11 ( .A1(n5), .A2(n23), .ZN(N67) );
  NOR2_X1 U12 ( .A1(n4), .A2(n23), .ZN(N68) );
  NOR2_X1 U13 ( .A1(n2), .A2(n23), .ZN(N69) );
  NAND2_X1 U14 ( .A1(n3), .A2(n1), .ZN(n23) );
  NOR2_X1 U15 ( .A1(n8), .A2(n23), .ZN(N65) );
  NOR3_X1 U16 ( .A1(n13), .A2(n2), .A3(n14), .ZN(n24) );
  NOR4_X1 U17 ( .A1(n26), .A2(n8), .A3(Rx_link_in[8]), .A4(Rx_link_in[6]), 
        .ZN(n25) );
  NOR3_X1 U18 ( .A1(n1), .A2(n16), .A3(n17), .ZN(ns_0_) );
  NOR2_X1 U19 ( .A1(Rx_link_in[13]), .A2(Rx_link_in[12]), .ZN(n21) );
  OR3_X1 U20 ( .A1(Rx_link_in[3]), .A2(Rx_link_in[5]), .A3(Rx_link_in[4]), 
        .ZN(n22) );
  OR4_X1 U21 ( .A1(Rx_link_in[1]), .A2(Rx_link_in[2]), .A3(Rx_link_in[14]), 
        .A4(n22), .ZN(n19) );
endmodule


module hamming_transeiver ( clk, rst_n, Tx_start, Tx_data, Tx_busy, RX_error, 
        Rx_valid, Rx_data );
  input [10:0] Tx_data;
  output [10:0] Rx_data;
  input clk, rst_n, Tx_start;
  output Tx_busy, RX_error, Rx_valid;

  wire   [14:0] Tx_link_out;

  hamming_transmitter transmitter ( .clk(clk), .rst_n(rst_n), .Tx_start(
        Tx_start), .Tx_data(Tx_data), .Tx_busy(Tx_busy), .Tx_link_out(
        Tx_link_out) );
  hamming_receiver receiver ( .clk(clk), .rst_n(rst_n), .Rx_link_in(
        Tx_link_out), .Rx_data(Rx_data), .RX_error(RX_error), .Rx_valid(
        Rx_valid) );
endmodule

