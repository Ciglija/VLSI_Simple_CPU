module csuma_3 (
  input [2:0] A,
  input [2:0] B,

  output [2:0] S,
  output C
);
  wire [2:0] Ci, S0, C0, S1, C1, Si;

  // 0 razred
  csuma_1 csuma_1_inst0 (
  .A(A[0]), 
  .B(B[0]),
  .S0_mp(S0[0]),
  .C0_mp(C0[0]),
  .S1_mp(S1[0]),
  .C1_mp(C1[0]),
  .Cim1_mp(1'b0),
  
  .S0(S0[0]),
  .C0(C0[0]),
  .S1(S1[0]),
  .C1(C1[0]),

  .Si(Si[0]),
  .Ci(Ci[0])
  );
  // 1 i 2 razred
  csuma_1 csuma_1_inst1 (
  .A(A[1]), 
  .B(B[1]),
  .S0_mp(S0[2]),
  .C0_mp(C0[2]),
  .S1_mp(S1[2]),
  .C1_mp(C1[2]),
  .Cim1_mp(C0[1]),
  
  .S0(S0[1]),
  .C0(C0[1]),
  .S1(S1[1]),
  .C1(C1[1]),

  .Si(Si[1]),
  .Ci(Ci[1])
  );

  csuma_1 csuma_1_inst2 (
  .A(A[2]), 
  .B(B[2]),

  .S0_mp(S0[2]),
  .C0_mp(C0[2]),
  .S1_mp(S1[2]),
  .C1_mp(C1[2]),
  .Cim1_mp(C1[1]),
  
  .S0(S0[2]),
  .C0(C0[2]),
  .S1(S1[2]),
  .C1(C1[2]),

  .Si(Si[2]),
  .Ci(Ci[2])
  );

  // mp
  assign S[0] = Si[0];
  assign S[1] = Ci[0] ? S1[1] : S0[1];
  assign S[2] = Ci[0] ? Si[2] : Si[1];
  assign C =    Ci[0] ? Ci[2] : Ci[1];
endmodule