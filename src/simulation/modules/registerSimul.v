module registerSimul (
    clk, 
    rst_n, 
    ld,
    in,
    inc,
    dec,
    sr,
    ir,
    sl,
    il,
    out
);

input clk;
input rst_n;
input[3:0] in;
input ld;
input inc;
input dec;
input sr;
input ir;
input sl;
input il;
output[3:0] out;
reg[3:0] out_reg, out_next;
assign out = out_reg;

always @(posedge clk or negedge rst_n) begin
    if (!rst_n)
        out_reg <= 4'h0;
    else
        out_reg <= out_next;
end

always @(*) begin
    out_next = out_reg;
    if (ld)
        out_next = in;
    else if (inc)
        out_next = out_reg + 1'b1;
    else if (dec)
        out_next = out_reg - 1'b1;
    else if (sr)
        out_next = {ir, out_reg[3:1]};
    else if (sl)
        out_next = {out_reg[2:0], il};

end

endmodule
