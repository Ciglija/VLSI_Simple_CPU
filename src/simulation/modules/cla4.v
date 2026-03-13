module cla4 (
    input [3:0] A,
    input [3:0] B,
    input Cin,
    output [3:0] S,
    output Cout
);
    
    wire [3:0] G;       //Generate
    wire [3:0] P;       //Propagate
    wire [4:0] C;       //Carry
    wire [3:0] fa_cout_unused;

    assign C[0] = Cin;  //Ulazni Carry bit

    assign G = A & B;   //Generisemo za svaki bit da li ima Generate ili ne
    assign P = A ^ B;   //Isto to radimo i za Propagate

    /*
        C1:
            C1 = G0 + P0*C0
        C2:
            C2 = G1 + P1G0 + P1P0*C0
        C3:
            C3 = G2 + P2G1 + P2P1G0 + P2P1P0C0
        C4:
            C4 = G3 + P3G2 + P3P2G1 + P3P2P1G0 + P3P2P1P0C0
    */

    assign C[1] = G[0] + P[0]*C[0];

    assign C[2] = G[1] + P[1]*G[0] + P[1]*P[0]*C[0];

    assign C[3] = G[2] + P[2]*G[1] + P[2]*P[1]*G[0] + P[2]*P[1]*P[0]*C[0];

    assign C[4] = G[3] + P[3]*G[2] + P[3]*P[2]*G[1] + P[3]*P[2]*P[1]*G[0] + P[3]*P[2]*P[1]*P[0]*C[0];

    full_adder fa0 (.A(A[0]), .B(B[0]), .Cin(C[0]), .S(S[0]), .Cout(fa_cout_unused[0]));
    full_adder fa1 (.A(A[1]), .B(B[1]), .Cin(C[1]), .S(S[1]), .Cout(fa_cout_unused[1]));
    full_adder fa2 (.A(A[2]), .B(B[2]), .Cin(C[2]), .S(S[2]), .Cout(fa_cout_unused[2]));
    full_adder fa3 (.A(A[3]), .B(B[3]), .Cin(C[3]), .S(S[3]), .Cout(fa_cout_unused[3]));

    assign Cout = C[4];
endmodule
