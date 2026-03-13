module cc (
  input A,
  input B,
  output S0,
  output C0,
  output S1,
  output C1
);

  assign S0 = A ^ B;  // C=0 -> A^B^0
  assign C0 = A & B;  // C=0 -> 000, 010, 100, [011] 
  assign S1 = ~S0;    // C=1 -> A^B^1 = /(A^B)
  assign C1 = A | B;  // C=1 -> 001, [011], [101], [111]

  
endmodule