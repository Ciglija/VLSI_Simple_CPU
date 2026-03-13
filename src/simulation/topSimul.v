module topSimul;

    reg [2:0] csa_a, csa_b;
    wire [2:0] csa_s;
    wire csa_c;

    reg [3:0] cla_a, cla_b;
    reg cla_cin;
    wire [3:0] cla_s;
    wire cla_cout;

    integer i;
    integer j;
    integer k;

    csuma_3 csa_dut (
        .A(csa_a),
        .B(csa_b),
        .S(csa_s),
        .C(csa_c)
    );

    cla4 cla_dut (
        .A(cla_a),
        .B(cla_b),
        .Cin(cla_cin),
        .S(cla_s),
        .Cout(cla_cout)
    );

    task simulate_csuma_3;
    begin
        $display("=== 3-bit Conditional Sum Adder simulation ===");
        for (i = 0; i < 8; i = i + 1) begin
            for (j = 0; j < 8; j = j + 1) begin
                csa_a = i[2:0];
                csa_b = j[2:0];
                #10;
                $display(
                    "t=%0t | A=%03b (%0d) B=%03b (%0d) -> C=%b S=%03b (%0d)",
                    $time, csa_a, csa_a, csa_b, csa_b, csa_c, csa_s, {csa_c, csa_s}
                );

                if ({csa_c, csa_s} !== (i + j)) begin
                    $display("GRESKA: ocekivano=%0d, dobijeno=%0d", i + j, {csa_c, csa_s});
                    $finish;
                end
            end
        end
        $display("CSA simulacija uspesno zavrsena.");
    end
    endtask

    task simulate_cla4;
    begin
        $display("=== 4-bit Carry Lookahead Adder simulation ===");
        for (i = 0; i < 16; i = i + 1) begin
            for (j = 0; j < 16; j = j + 1) begin
                for (k = 0; k < 2; k = k + 1) begin
                    cla_a = i[3:0];
                    cla_b = j[3:0];
                    cla_cin = k[0:0];
                    #10;
                    $display(
                        "t=%0t | A=%04b (%0d) B=%04b (%0d) Cin=%b -> Cout=%b S=%04b (%0d)",
                        $time, cla_a, cla_a, cla_b, cla_b, cla_cin, cla_cout, cla_s, {cla_cout, cla_s}
                    );

                    if ({cla_cout, cla_s} !== (i + j + k)) begin
                        $display(
                            "GRESKA: ocekivano=%0d, dobijeno=%0d",
                            i + j + k, {cla_cout, cla_s}
                        );
                        $finish;
                    end
                end
            end
        end
        $display("CLA simulacija uspesno zavrsena.");
    end
    endtask

    initial begin
        csa_a = 3'b000;
        csa_b = 3'b000;
        cla_a = 4'b0000;
        cla_b = 4'b0000;
        cla_cin = 1'b0;

        // Odkomentarisi samo jednu simulaciju koja ti je potrebna:
        //simulate_csuma_3();
        //simulate_cla4();
        $display("Odkomentarisi jednu od dve simulacije u topSimul.v.");
        $finish;
    end

endmodule
