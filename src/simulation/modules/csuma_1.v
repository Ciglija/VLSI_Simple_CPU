module csuma_1 (
  input A, 
  input B,
  input S0_mp,
  input C0_mp,
  input S1_mp,
  input C1_mp,
  input Cim1_mp,
  
  output S0,
  output C0,
  output S1,
  output C1,

  output Si,
  output Ci
);

  cc cc_inst(
    .A(A),
    .B(B),

    .S0(S0),
    .C0(C0),
    .S1(S1),
    .C1(C1)
  );

  assign Si = Cim1_mp ? S1_mp : S0_mp;
  assign Ci = Cim1_mp ? C1_mp : C0_mp;
  
endmodule