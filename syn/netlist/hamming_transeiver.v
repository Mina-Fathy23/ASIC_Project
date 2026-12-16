
module hamming_transmitter ( clk, rst_n, Tx_start, Tx_data, Tx_busy, 
        Tx_link_out );
  input [10:0] Tx_data;
  output [14:0] Tx_link_out;
  input clk, rst_n, Tx_start;
  output Tx_busy;
  wire   cs_1_, ns_0_, n1, n2, n3, n4, n5, n6, n7, n8, n9, n10, n11, n12, n13,
         n14, n15, n16, n17, n18, n19, n200, n21, n22, n23, n24, n25, n26, n27,
         n28, n29, n30, n31, n32, n33, n34;

  DFFR_X1 cs_reg_0_ ( .D(ns_0_), .CK(clk), .RN(rst_n), .QN(n2) );
  DFFR_X1 cs_reg_1_ ( .D(n33), .CK(clk), .RN(rst_n), .Q(cs_1_), .QN(n34) );
  XOR2_X1 U44 ( .A(n16), .B(n17), .Z(n15) );
  XOR2_X1 U45 ( .A(n18), .B(n19), .Z(n16) );
  XOR2_X1 U46 ( .A(n21), .B(n22), .Z(n200) );
  XOR2_X1 U47 ( .A(n19), .B(n23), .Z(n22) );
  XOR2_X1 U48 ( .A(n26), .B(n27), .Z(n25) );
  XOR2_X1 U49 ( .A(n28), .B(n17), .Z(n27) );
  XOR2_X1 U50 ( .A(n31), .B(n32), .Z(n30) );
  XOR2_X1 U51 ( .A(n18), .B(n23), .Z(n31) );
  OAI21_X1 U3 ( .B1(n14), .B2(n10), .A(n1), .ZN(Tx_link_out[7]) );
  OAI21_X1 U4 ( .B1(n14), .B2(n5), .A(n1), .ZN(Tx_link_out[12]) );
  OAI21_X1 U5 ( .B1(n14), .B2(n12), .A(n1), .ZN(Tx_link_out[5]) );
  OAI21_X1 U6 ( .B1(n15), .B2(n14), .A(n1), .ZN(Tx_link_out[3]) );
  OAI21_X1 U7 ( .B1(n14), .B2(n4), .A(n1), .ZN(Tx_link_out[13]) );
  OAI21_X1 U8 ( .B1(n14), .B2(n3), .A(n1), .ZN(Tx_link_out[14]) );
  NOR2_X1 U9 ( .A1(n14), .A2(n9), .ZN(Tx_link_out[8]) );
  INV_X1 U10 ( .A(n33), .ZN(n1) );
  NOR2_X1 U11 ( .A1(n14), .A2(n11), .ZN(Tx_link_out[6]) );
  INV_X1 U12 ( .A(Tx_data[2]), .ZN(n11) );
  OAI21_X1 U13 ( .B1(n14), .B2(n8), .A(n1), .ZN(Tx_link_out[9]) );
  INV_X1 U14 ( .A(Tx_data[5]), .ZN(n8) );
  OAI21_X1 U15 ( .B1(n25), .B2(n14), .A(n1), .ZN(Tx_link_out[1]) );
  XNOR2_X1 U16 ( .A(Tx_data[3]), .B(n29), .ZN(n26) );
  XNOR2_X1 U17 ( .A(n12), .B(Tx_data[2]), .ZN(n28) );
  OAI21_X1 U18 ( .B1(n200), .B2(n14), .A(n1), .ZN(Tx_link_out[2]) );
  XNOR2_X1 U19 ( .A(Tx_data[2]), .B(n24), .ZN(n21) );
  XNOR2_X1 U20 ( .A(n9), .B(Tx_data[6]), .ZN(n17) );
  XNOR2_X1 U21 ( .A(n10), .B(Tx_data[5]), .ZN(n23) );
  XNOR2_X1 U22 ( .A(n3), .B(Tx_data[7]), .ZN(n19) );
  XNOR2_X1 U23 ( .A(Tx_data[0]), .B(n28), .ZN(n18) );
  XNOR2_X1 U24 ( .A(n4), .B(Tx_data[8]), .ZN(n29) );
  XNOR2_X1 U25 ( .A(n4), .B(Tx_data[4]), .ZN(n24) );
  INV_X1 U26 ( .A(Tx_data[9]), .ZN(n4) );
  NOR2_X1 U27 ( .A1(n30), .A2(n14), .ZN(Tx_link_out[0]) );
  XNOR2_X1 U28 ( .A(n5), .B(Tx_data[7]), .ZN(n32) );
  INV_X1 U29 ( .A(Tx_data[1]), .ZN(n12) );
  INV_X1 U30 ( .A(Tx_data[3]), .ZN(n10) );
  INV_X1 U31 ( .A(Tx_data[10]), .ZN(n3) );
  INV_X1 U32 ( .A(Tx_data[8]), .ZN(n5) );
  INV_X1 U33 ( .A(Tx_data[4]), .ZN(n9) );
  OAI21_X1 U34 ( .B1(n14), .B2(n6), .A(n1), .ZN(Tx_link_out[11]) );
  INV_X1 U35 ( .A(Tx_data[7]), .ZN(n6) );
  OAI21_X1 U36 ( .B1(n14), .B2(n13), .A(n1), .ZN(Tx_link_out[4]) );
  INV_X1 U37 ( .A(Tx_data[0]), .ZN(n13) );
  OAI21_X1 U38 ( .B1(n14), .B2(n7), .A(n1), .ZN(Tx_link_out[10]) );
  INV_X1 U39 ( .A(Tx_data[6]), .ZN(n7) );
  NAND2_X1 U40 ( .A1(n34), .A2(n2), .ZN(Tx_busy) );
  AND2_X1 U41 ( .A1(Tx_start), .A2(n2), .ZN(ns_0_) );
  NAND2_X1 U42 ( .A1(cs_1_), .A2(n2), .ZN(n14) );
  NOR2_X1 U43 ( .A1(n2), .A2(cs_1_), .ZN(n33) );
endmodule


module hamming_receiver ( clk, rst_n, Rx_link_in, Rx_data, RX_error, Rx_valid
 );
  input [14:0] Rx_link_in;
  output [10:0] Rx_data;
  input clk, rst_n;
  output RX_error, Rx_valid;
  wire   cs_0_, ns_0_, N58, N59, N60, N61, N62, N63, N64, N65, N66, N67, N68,
         N69, N70, n6, n8, n9, n10, n11, n12, n13, n14, n15, n16, n17, n18,
         n19, n20, n21, n22, n23, n24, n25, n26, n27, n28, n29, n30, n31, n32,
         n33, n34, n35, n36, n37, n38, n39, n40, n41, n42, n43, n44, n45, n46,
         n47, n48, n49, n50, n51, n52, n53;

  DFFR_X1 cs_reg_0_ ( .D(ns_0_), .CK(clk), .RN(rst_n), .Q(cs_0_), .QN(n6) );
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
  XOR2_X1 U56 ( .A(n33), .B(n34), .Z(n32) );
  XOR2_X1 U57 ( .A(n36), .B(n37), .Z(n33) );
  XOR2_X1 U58 ( .A(n38), .B(n39), .Z(n31) );
  XOR2_X1 U59 ( .A(n40), .B(n41), .Z(n39) );
  XOR2_X1 U60 ( .A(n36), .B(Rx_link_in[3]), .Z(n38) );
  XOR2_X1 U61 ( .A(n43), .B(n44), .Z(n30) );
  XOR2_X1 U62 ( .A(Rx_link_in[2]), .B(n45), .Z(n44) );
  XOR2_X1 U63 ( .A(n46), .B(n40), .Z(n43) );
  XOR2_X1 U64 ( .A(n47), .B(n48), .Z(n29) );
  XOR2_X1 U65 ( .A(n50), .B(n41), .Z(n47) );
  INV_X1 U3 ( .A(n26), .ZN(n28) );
  XNOR2_X1 U4 ( .A(n13), .B(Rx_link_in[7]), .ZN(n37) );
  NAND4_X1 U5 ( .A1(n29), .A2(n30), .A3(n31), .A4(n32), .ZN(n26) );
  XNOR2_X1 U6 ( .A(Rx_link_in[12]), .B(n42), .ZN(n50) );
  XNOR2_X1 U7 ( .A(Rx_link_in[13]), .B(n37), .ZN(n46) );
  INV_X1 U8 ( .A(Rx_link_in[12]), .ZN(n10) );
  INV_X1 U9 ( .A(Rx_link_in[5]), .ZN(n17) );
  XNOR2_X1 U10 ( .A(n12), .B(Rx_link_in[8]), .ZN(n41) );
  XNOR2_X1 U11 ( .A(n11), .B(Rx_link_in[14]), .ZN(n40) );
  NOR2_X1 U12 ( .A1(Rx_link_in[13]), .A2(Rx_link_in[12]), .ZN(n24) );
  INV_X1 U13 ( .A(Rx_link_in[13]), .ZN(n9) );
  INV_X1 U14 ( .A(Rx_link_in[7]), .ZN(n15) );
  INV_X1 U15 ( .A(Rx_link_in[8]), .ZN(n14) );
  INV_X1 U16 ( .A(Rx_link_in[14]), .ZN(n8) );
  XNOR2_X1 U17 ( .A(n17), .B(Rx_link_in[6]), .ZN(n42) );
  XNOR2_X1 U18 ( .A(n19), .B(n35), .ZN(n34) );
  XNOR2_X1 U19 ( .A(n10), .B(Rx_link_in[11]), .ZN(n35) );
  XNOR2_X1 U20 ( .A(n14), .B(Rx_link_in[6]), .ZN(n45) );
  XNOR2_X1 U21 ( .A(Rx_link_in[4]), .B(n42), .ZN(n36) );
  OAI21_X1 U22 ( .B1(n20), .B2(n26), .A(n27), .ZN(N58) );
  XNOR2_X1 U23 ( .A(n9), .B(n49), .ZN(n48) );
  XNOR2_X1 U24 ( .A(n15), .B(Rx_link_in[1]), .ZN(n49) );
  OR4_X1 U25 ( .A1(Rx_link_in[1]), .A2(Rx_link_in[2]), .A3(Rx_link_in[14]), 
        .A4(n25), .ZN(n22) );
  OR3_X1 U26 ( .A1(Rx_link_in[3]), .A2(Rx_link_in[5]), .A3(Rx_link_in[4]), 
        .ZN(n25) );
  NOR2_X1 U27 ( .A1(n18), .A2(n27), .ZN(N59) );
  NOR2_X1 U28 ( .A1(n17), .A2(n27), .ZN(N60) );
  NOR2_X1 U29 ( .A1(n16), .A2(n27), .ZN(N61) );
  INV_X1 U30 ( .A(Rx_link_in[6]), .ZN(n16) );
  NOR2_X1 U31 ( .A1(n15), .A2(n27), .ZN(N62) );
  NOR2_X1 U32 ( .A1(n14), .A2(n27), .ZN(N63) );
  NOR2_X1 U33 ( .A1(n13), .A2(n27), .ZN(N64) );
  NOR2_X1 U34 ( .A1(n12), .A2(n27), .ZN(N65) );
  NOR2_X1 U35 ( .A1(n11), .A2(n27), .ZN(N66) );
  NOR2_X1 U36 ( .A1(n10), .A2(n27), .ZN(N67) );
  NOR2_X1 U37 ( .A1(n9), .A2(n27), .ZN(N68) );
  NOR2_X1 U38 ( .A1(n8), .A2(n27), .ZN(N69) );
  INV_X1 U39 ( .A(Rx_link_in[9]), .ZN(n13) );
  NAND4_X1 U40 ( .A1(Rx_link_in[13]), .A2(Rx_link_in[10]), .A3(n51), .A4(n52), 
        .ZN(n20) );
  NOR3_X1 U41 ( .A1(n8), .A2(n17), .A3(n18), .ZN(n51) );
  NOR4_X1 U42 ( .A1(n53), .A2(n10), .A3(Rx_link_in[8]), .A4(Rx_link_in[6]), 
        .ZN(n52) );
  NAND3_X1 U43 ( .A1(Rx_link_in[9]), .A2(Rx_link_in[11]), .A3(Rx_link_in[7]), 
        .ZN(n53) );
  INV_X1 U44 ( .A(Rx_link_in[11]), .ZN(n11) );
  INV_X1 U45 ( .A(Rx_link_in[10]), .ZN(n12) );
  INV_X1 U46 ( .A(Rx_link_in[4]), .ZN(n18) );
  NAND2_X1 U47 ( .A1(cs_0_), .A2(n28), .ZN(n27) );
  NOR3_X1 U48 ( .A1(n26), .A2(cs_0_), .A3(n20), .ZN(ns_0_) );
  INV_X1 U49 ( .A(Rx_link_in[0]), .ZN(n19) );
  NAND2_X1 U50 ( .A1(n28), .A2(n21), .ZN(N70) );
  OAI211_X1 U51 ( .C1(n22), .C2(n23), .A(n20), .B(n6), .ZN(n21) );
  NAND4_X1 U52 ( .A1(n19), .A2(n12), .A3(n24), .A4(n11), .ZN(n23) );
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

