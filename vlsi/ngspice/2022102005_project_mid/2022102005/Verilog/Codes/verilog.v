module AND (Y, A, B);
    input A, B;
    output Y;
    assign Y = A & B;
endmodule

module AND3 (Y, A, B, C);
    input A, B, C;
    output Y;
    assign Y = A & B & C;
endmodule

module AND4 (Y, A, B, C, D);
    input A, B, C, D;
    output Y;
    assign Y = A & B & C & D;
endmodule

module NOT (Y,A);
    input A;
    output Y;
    assign Y = ~A;
endmodule

module OR (Y, A, B);
    input A, B;
    output Y;
    assign Y = A | B;
endmodule

module OR4 (Y, A, B, C, D);
    input A, B, C, D;
    output Y;
    assign Y = A | B | C |D;
endmodule

module XNOR (Y, A, B);
    input A, B;
    output Y;
    assign Y = ~( A ^ B);
endmodule

module XOR (Y, A, B);
    input A, B;
    output Y;
    assign Y =  A ^ B;
endmodule

module halfadder_gate(a, b, s, c);
    input a, b;
    output s, c;
    assign c = a & b;
    assign s = a ^ b;
endmodule

module NOR (Y,A,B);
    input A,B;
    output Y;
    assign Y = ~(A|B);
endmodule



module decoder (A0,A1,D0,D1,D2,D3);
input A0,A1;
output D0,D1,D2,D3;
wire w1,w2;
    NOT G1 (w1, A0);
    NOT G2 (w2, A1);
    AND G3(D0, w1, w2);
    AND G4(D1, A0, w2);
    AND G5(D2, w1, A1);
    AND G6(D3, A0, A1);
endmodule

module enable (A3,A2,A1,A0,B3,B2,B1,B0,E,P3,P2,P1,P0,Q3,Q2,Q1,Q0);
input A3,A2,A1,A0,B3,B2,B1,B0,E;
output P3,P2,P1,P0,Q3,Q2,Q1,Q0;
    AND G1 (P3,A3,E);
    AND G2 (P2,A2,E);
    AND G3 (P1,A1,E);
    AND G4 (P0,A0,E);
    AND G5 (Q3,B3,E);
    AND G6 (Q2,B2,E);
    AND G7 (Q1,B1,E);
    AND G8 (Q0,B0,E);
endmodule

module fulladder(a,b,c_in,s,c);
input a,b,c_in;
output s,c;
wire n1,n2;
    halfadder adder1(.a(a),.b(b),.s(n1),.c(n2));
    halfadder adder2(.a(c_in),.b(n1),.s(s),.c(n3));
    OR carry(c,n2,n3);    
endmodule

module halfadder(a,b,s,c);
input a,b;
output s,c;
    AND carry(c,a,b);
    XOR sum(s,a,b);  
endmodule

module adder_sub(M,A3,A2,A1,A0,B3,B2,B1,B0,S0,S1,S2,S3,C);
input M,A3,A2,A1,A0,B3,B2,B1,B0;
output S0,S1,S2,S3,C;
wire t0,t1,t2,t3;
wire c1,c2,c3;
    XOR G1(t0,M,B0);
    XOR G2(t1,M,B1);
    XOR G3(t2,M,B2);
    XOR G4(t3,M,B3);

    fulladder F1(A0,t0,M,S0,c1);
    fulladder F2(A1,t1,c1,S1,c2);
    fulladder F3(A2,t2,c2,S2,c3);
    fulladder F4(A3,t3,c3,S3,C);
endmodule

module comparator(A3,A2,A1,A0,B3,B2,B1,B0,X1,X2,X3);
input A3,A2,A1,A0,B3,B2,B1,B0;
output X1,X2,X3;

    wire w0,w1,w2,w3;
    wire q0,q1,q2,q3;
    wire n0,n1,n2,h0,h1,h2;
    wire l0,l1,l2,l3;
    wire g0,g1,g2,g3;
    wire p0,p1,p2,p3; 


    NOT G2 (w0,A0);
    NOT G3 (w1,A1);
    NOT G4 (w2,A2);
    NOT G5 (w3,A3);

    NOT G6 (q0,B0);
    NOT G7 (q1,B1);
    NOT G8 (q2,B2);
    NOT G9 (q3,B3);

    XNOR G10 (p0,A0,B0);
    XNOR G11 (p1,A1,B1);
    XNOR G12 (p2,A2,B2);
    XNOR G13 (p3,A3,B3);

    AND G14 (n0,w0,B0);
    AND G15 (n1,w1,B1);
    AND G16 (n2,w2,B2);
    AND G17 (l3,w3,B3);

    AND4 G18 (l0,n0,p1,p2,p3);
    AND3 G19 (l1,n1,p2,p3);
    AND G20 (l2,n2,p3);

    AND G21 (h0,A0,q0);
    AND G22 (h1,A1,q1);
    AND G23 (h2,A2,q2);
    AND G24 (g3,A3,q3);

    AND4 G25 (g0,h0,p1,p2,p3);
    AND3 G26 (g1,h1,p2,p3);
    AND G27 (g2,h2,p3);

    OR4 G28 (X1,l0,l1,l2,l3);     // A<B
    OR4 G29 (X3,g0,g1,g2,g3);     // A>B
    AND4 G30 (X2,p0,p1,p2,p3); // A=B

endmodule


module anding (A3,A2,A1,A0,B3,B2,B1,B0,Y3,Y2,Y1,Y0);
input A3,A2,A1,A0,B3,B2,B1,B0;
output Y3,Y2,Y1,Y0;
    AND G1(Y3,A3,B3);
    AND G2(Y2,A2,B2);
    AND G3(Y1,A1,B1);
    AND G4(Y0,A0,B0);
endmodule

module ALU (A3,A2,A1,A0,B3,B2,B1,B0,S0,S1,C,X1,X2,X3,Y3,Y2,Y1,Y0,Z3,Z2,Z1,Z0);
input A3,A2,A1,A0,B3,B2,B1,B0;
input S0,S1;
output C;
output X1,X2,X3;
output Y3,Y2,Y1,Y0;
output Z3,Z2,Z1,Z0;
wire D0,D1,D2,D3,D;
wire H3,H2,H1,H0,I3,I2,I1,I0,L3,L2,L1,L0,M3,M2,M1,M0,N3,N2,N1,N0,O3,O2,O1,O0;
    decoder G1(S0,S1,D0,D1,D2,D3);
    OR G2 (D,D0,D1);
    enable G3 (A3,A2,A1,A0,B3,B2,B1,B0,D,H3,H2,H1,H0,I3,I2,I1,I0);
    enable G4 (A3,A2,A1,A0,B3,B2,B1,B0,D2,L3,L2,L1,L0,M3,M2,M1,M0);
    enable G5 (A3,A2,A1,A0,B3,B2,B1,B0,D3,N3,N2,N1,N0,O3,O2,O1,O0);

    adder_sub G6 (D1,H3,H2,H1,H0,I3,I2,I1,I0,Y0,Y1,Y2,Y3,C);
    comparator G7 (L3,L2,L1,L0,M3,M2,M1,M0,X1,X2,X3);
    anding G8 (N3,N2,N1,N0,O3,O2,O1,O0,Z3,Z2,Z1,Z0);
endmodule