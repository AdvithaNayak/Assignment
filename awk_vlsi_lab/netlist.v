/* Simple gate-level netlist */
NAND2_X1 U1 ( .A(a), .B(b), .Y(n1) );
INV_X1   U2 ( .A(n1), .Y(n2) );
NOR2_X2  U3 ( .A(n2), .B(c), .Y(out) );
DFF_X1   U4 ( .D(out), .CK(clk), .Q(q1) );
DFF_X1   U5 ( .D(q1), .CK(clk), .Q(q2) );
