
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
  XOR2_X1 U44 ( .A(n16), .B(n17), .Z(n15) );
  XOR2_X1 U45 ( .A(n18), .B(n19), .Z(n16) );
  XOR2_X1 U46 ( .A(n21), .B(n22), .Z(n200) );
  XOR2_X1 U47 ( .A(n19), .B(n23), .Z(n22) );
  XOR2_X1 U48 ( .A(n26), .B(n27), .Z(n25) );
  XOR2_X1 U49 ( .A(n28), .B(n17), .Z(n27) );
  XOR2_X1 U50 ( .A(n31), .B(n32), .Z(n30) );
  XOR2_X1 U51 ( .A(n18), .B(n23), .Z(n31) );
  DFFR_X1 cs_reg_1_ ( .D(n33), .CK(clk), .RN(rst_n), .Q(cs_1_), .QN(n34) );
  OAI21_X1 U3 ( .B1(n14), .B2(n10), .A(n1), .ZN(Tx_link_out[7]) );
  OAI21_X1 U4 ( .B1(n14), .B2(n12), .A(n1), .ZN(Tx_link_out[5]) );
  OAI21_X1 U5 ( .B1(n15), .B2(n14), .A(n1), .ZN(Tx_link_out[3]) );
  OAI21_X1 U6 ( .B1(n14), .B2(n4), .A(n1), .ZN(Tx_link_out[13]) );
  NOR2_X1 U7 ( .A1(n14), .A2(n9), .ZN(Tx_link_out[8]) );
  OAI21_X1 U8 ( .B1(n14), .B2(n3), .A(n1), .ZN(Tx_link_out[14]) );
  OAI21_X1 U9 ( .B1(n14), .B2(n5), .A(n1), .ZN(Tx_link_out[12]) );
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
  NOR2_X1 U20 ( .A1(n30), .A2(n14), .ZN(Tx_link_out[0]) );
  XNOR2_X1 U21 ( .A(n5), .B(Tx_data[7]), .ZN(n32) );
  XNOR2_X1 U22 ( .A(n9), .B(Tx_data[6]), .ZN(n17) );
  XNOR2_X1 U23 ( .A(n10), .B(Tx_data[5]), .ZN(n23) );
  XNOR2_X1 U24 ( .A(n3), .B(Tx_data[7]), .ZN(n19) );
  XNOR2_X1 U25 ( .A(Tx_data[0]), .B(n28), .ZN(n18) );
  XNOR2_X1 U26 ( .A(n4), .B(Tx_data[8]), .ZN(n29) );
  XNOR2_X1 U27 ( .A(n4), .B(Tx_data[4]), .ZN(n24) );
  INV_X1 U28 ( .A(Tx_data[9]), .ZN(n4) );
  INV_X1 U29 ( .A(Tx_data[1]), .ZN(n12) );
  INV_X1 U30 ( .A(Tx_data[3]), .ZN(n10) );
  INV_X1 U31 ( .A(Tx_data[10]), .ZN(n3) );
  INV_X1 U32 ( .A(Tx_data[8]), .ZN(n5) );
  INV_X1 U33 ( .A(Tx_data[4]), .ZN(n9) );
  OAI21_X1 U34 ( .B1(n14), .B2(n6), .A(n1), .ZN(Tx_link_out[11]) );
  INV_X1 U35 ( .A(Tx_data[7]), .ZN(n6) );
  OAI21_X1 U36 ( .B1(n14), .B2(n7), .A(n1), .ZN(Tx_link_out[10]) );
  INV_X1 U37 ( .A(Tx_data[6]), .ZN(n7) );
  OAI21_X1 U38 ( .B1(n14), .B2(n13), .A(n1), .ZN(Tx_link_out[4]) );
  INV_X1 U39 ( .A(Tx_data[0]), .ZN(n13) );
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
  wire   cs_0_, ns_0_, N47, N49, n5, n6, n7, n8, n9, n10, n11, n12, n13, n14,
         n15, n16, n17, n18, n19, n20, n21, n22, n23, n24, n25, n26, n27, n28,
         n29, n30, n32, n33, n34, n35, n36, n37, n38, n39, n40, n41, n42, n43,
         n44, n45, n46, n470, n48, n490, n50, n51, n52, n53, n54, n55, n56,
         n57, n58, n59, n60, n61, n62, n63, n64, n65, n66, n67, n68, n69, n70,
         n71, n72, n73, n74, n75;

  DFFR_X1 RX_error_reg ( .D(N49), .CK(clk), .RN(rst_n), .Q(RX_error) );
  DFFR_X1 Rx_valid_reg ( .D(N47), .CK(clk), .RN(rst_n), .Q(Rx_valid) );
  XOR2_X1 U44 ( .A(n470), .B(n48), .Z(n46) );
  XOR2_X1 U45 ( .A(Rx_link_in[0]), .B(n490), .Z(n48) );
  XOR2_X1 U46 ( .A(Rx_link_in[12]), .B(Rx_link_in[11]), .Z(n490) );
  XOR2_X1 U47 ( .A(n50), .B(n51), .Z(n470) );
  XOR2_X1 U48 ( .A(n52), .B(n53), .Z(n45) );
  XOR2_X1 U49 ( .A(n54), .B(n55), .Z(n53) );
  XOR2_X1 U50 ( .A(n50), .B(Rx_link_in[3]), .Z(n52) );
  XOR2_X1 U51 ( .A(n28), .B(n56), .Z(n50) );
  XOR2_X1 U52 ( .A(n57), .B(n58), .Z(n44) );
  XOR2_X1 U53 ( .A(Rx_link_in[2]), .B(n59), .Z(n58) );
  XOR2_X1 U54 ( .A(Rx_link_in[8]), .B(Rx_link_in[6]), .Z(n59) );
  XOR2_X1 U55 ( .A(n60), .B(n54), .Z(n57) );
  XOR2_X1 U56 ( .A(Rx_link_in[11]), .B(Rx_link_in[14]), .Z(n54) );
  XOR2_X1 U57 ( .A(n19), .B(n51), .Z(n60) );
  XOR2_X1 U58 ( .A(Rx_link_in[7]), .B(Rx_link_in[9]), .Z(n51) );
  XOR2_X1 U59 ( .A(n61), .B(n62), .Z(n43) );
  XOR2_X1 U60 ( .A(Rx_link_in[13]), .B(n63), .Z(n62) );
  XOR2_X1 U61 ( .A(Rx_link_in[7]), .B(Rx_link_in[1]), .Z(n63) );
  XOR2_X1 U62 ( .A(n64), .B(n55), .Z(n61) );
  XOR2_X1 U63 ( .A(Rx_link_in[10]), .B(Rx_link_in[8]), .Z(n55) );
  XOR2_X1 U64 ( .A(n20), .B(n56), .Z(n64) );
  XOR2_X1 U65 ( .A(Rx_link_in[5]), .B(Rx_link_in[6]), .Z(n56) );
  DFFR_X1 cs_reg_0_ ( .D(ns_0_), .CK(clk), .RN(rst_n), .Q(cs_0_), .QN(n5) );
  DFFR_X1 Rx_data_reg_10_ ( .D(n75), .CK(clk), .RN(rst_n), .Q(Rx_data[10]), 
        .QN(n6) );
  DFFR_X1 Rx_data_reg_9_ ( .D(n74), .CK(clk), .RN(rst_n), .Q(Rx_data[9]), .QN(
        n7) );
  DFFR_X1 Rx_data_reg_8_ ( .D(n73), .CK(clk), .RN(rst_n), .Q(Rx_data[8]), .QN(
        n8) );
  DFFR_X1 Rx_data_reg_7_ ( .D(n72), .CK(clk), .RN(rst_n), .Q(Rx_data[7]), .QN(
        n9) );
  DFFR_X1 Rx_data_reg_6_ ( .D(n71), .CK(clk), .RN(rst_n), .Q(Rx_data[6]), .QN(
        n10) );
  DFFR_X1 Rx_data_reg_5_ ( .D(n70), .CK(clk), .RN(rst_n), .Q(Rx_data[5]), .QN(
        n11) );
  DFFR_X1 Rx_data_reg_4_ ( .D(n69), .CK(clk), .RN(rst_n), .Q(Rx_data[4]), .QN(
        n12) );
  DFFR_X1 Rx_data_reg_3_ ( .D(n68), .CK(clk), .RN(rst_n), .Q(Rx_data[3]), .QN(
        n13) );
  DFFR_X1 Rx_data_reg_2_ ( .D(n67), .CK(clk), .RN(rst_n), .Q(Rx_data[2]), .QN(
        n14) );
  DFFR_X1 Rx_data_reg_1_ ( .D(n66), .CK(clk), .RN(rst_n), .Q(Rx_data[1]), .QN(
        n15) );
  DFFR_X1 Rx_data_reg_0_ ( .D(n65), .CK(clk), .RN(rst_n), .Q(Rx_data[0]), .QN(
        n16) );
  NAND4_X1 U3 ( .A1(n43), .A2(n44), .A3(n45), .A4(n46), .ZN(n39) );
  NAND2_X1 U4 ( .A1(n30), .A2(n29), .ZN(N47) );
  OR2_X1 U5 ( .A1(n38), .A2(n39), .ZN(n29) );
  INV_X1 U6 ( .A(Rx_link_in[12]), .ZN(n20) );
  INV_X1 U7 ( .A(Rx_link_in[7]), .ZN(n25) );
  INV_X1 U8 ( .A(Rx_link_in[8]), .ZN(n24) );
  INV_X1 U9 ( .A(Rx_link_in[13]), .ZN(n19) );
  INV_X1 U10 ( .A(Rx_link_in[5]), .ZN(n27) );
  INV_X1 U11 ( .A(Rx_link_in[14]), .ZN(n17) );
  NAND2_X1 U12 ( .A1(cs_0_), .A2(n18), .ZN(n30) );
  INV_X1 U13 ( .A(n39), .ZN(n18) );
  NAND4_X1 U14 ( .A1(Rx_link_in[13]), .A2(Rx_link_in[10]), .A3(n40), .A4(n41), 
        .ZN(n38) );
  NOR3_X1 U15 ( .A1(n17), .A2(n27), .A3(n28), .ZN(n40) );
  NOR4_X1 U16 ( .A1(n42), .A2(n20), .A3(Rx_link_in[8]), .A4(Rx_link_in[6]), 
        .ZN(n41) );
  NAND3_X1 U17 ( .A1(Rx_link_in[9]), .A2(Rx_link_in[11]), .A3(Rx_link_in[7]), 
        .ZN(n42) );
  INV_X1 U18 ( .A(Rx_link_in[4]), .ZN(n28) );
  OR4_X1 U19 ( .A1(Rx_link_in[12]), .A2(Rx_link_in[13]), .A3(Rx_link_in[14]), 
        .A4(Rx_link_in[1]), .ZN(n36) );
  OR4_X1 U20 ( .A1(Rx_link_in[2]), .A2(Rx_link_in[3]), .A3(Rx_link_in[4]), 
        .A4(Rx_link_in[5]), .ZN(n35) );
  INV_X1 U21 ( .A(Rx_link_in[6]), .ZN(n26) );
  INV_X1 U22 ( .A(Rx_link_in[9]), .ZN(n23) );
  OR3_X1 U23 ( .A1(Rx_link_in[10]), .A2(Rx_link_in[11]), .A3(Rx_link_in[0]), 
        .ZN(n37) );
  OAI22_X1 U24 ( .A1(n30), .A2(n28), .B1(n16), .B2(cs_0_), .ZN(n65) );
  OAI22_X1 U25 ( .A1(n30), .A2(n27), .B1(n15), .B2(cs_0_), .ZN(n66) );
  OAI22_X1 U26 ( .A1(n30), .A2(n26), .B1(n14), .B2(cs_0_), .ZN(n67) );
  OAI22_X1 U27 ( .A1(n30), .A2(n25), .B1(n13), .B2(cs_0_), .ZN(n68) );
  OAI22_X1 U28 ( .A1(n30), .A2(n24), .B1(n12), .B2(cs_0_), .ZN(n69) );
  OAI22_X1 U29 ( .A1(n30), .A2(n23), .B1(n11), .B2(cs_0_), .ZN(n70) );
  OAI22_X1 U30 ( .A1(n30), .A2(n22), .B1(n10), .B2(cs_0_), .ZN(n71) );
  INV_X1 U31 ( .A(Rx_link_in[10]), .ZN(n22) );
  OAI22_X1 U32 ( .A1(n30), .A2(n21), .B1(n9), .B2(cs_0_), .ZN(n72) );
  INV_X1 U33 ( .A(Rx_link_in[11]), .ZN(n21) );
  OAI22_X1 U34 ( .A1(n30), .A2(n20), .B1(n8), .B2(cs_0_), .ZN(n73) );
  OAI22_X1 U35 ( .A1(n30), .A2(n19), .B1(n7), .B2(cs_0_), .ZN(n74) );
  OAI22_X1 U36 ( .A1(n30), .A2(n17), .B1(n6), .B2(cs_0_), .ZN(n75) );
  NOR2_X1 U37 ( .A1(n32), .A2(n33), .ZN(N49) );
  NOR4_X1 U38 ( .A1(n34), .A2(n35), .A3(n36), .A4(n37), .ZN(n33) );
  AOI21_X1 U39 ( .B1(n38), .B2(n5), .A(n39), .ZN(n32) );
  NAND4_X1 U40 ( .A1(n26), .A2(n25), .A3(n24), .A4(n23), .ZN(n34) );
  NOR2_X1 U41 ( .A1(cs_0_), .A2(n29), .ZN(ns_0_) );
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

