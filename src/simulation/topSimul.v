module topSimul;
    
    reg[3:0] a, b;
    reg[2:0] oc;
    wire[3:0] f;
    aluSimul alu_inst(.oc(oc), .a(a), .b(b), .f(f));
    integer i;
    integer j;
    integer op;
    
    reg clk, rst_n, ld, inc, dec, sr, ir, sl, il;
    reg [3:0] in;
    wire [3:0] out;
    registerSimul reg_inst(.clk(clk), .rst_n(rst_n), .ld(ld), .in(in), .inc(inc), .dec(dec), .sr(sr), .ir(ir), .sl(sl), .il(il), .out(out));
    
    task test_alu;
    begin
        for (i = 0; i < 8; i = i + 1) begin
            for (j = 0; j < 16; j = j + 1) begin
                a = i;
                b = j;
                for (op = 0; op < 8; op = op + 1) begin
                    oc = op;
                    #1;
                    $display("Time: %0t | a=%0d b=%0d oc=%03b f=%0d", $time, a, b, oc, f);

                end
            end
        end 
    end    
    endtask

    task test_register;
    begin
        rst_n = 1'b0; ld = 1'b0; inc = 1'b0; in = 4'h0; dec = 1'b0; sr = 1'b0; ir = 1'b0; sl = 1'b0; il = 1'b0;
        #2 rst_n = 1'b1;
        repeat (1000) begin
            #5; ld = {$random} % 2;
            inc = $urandom % 2;
            dec = $urandom % 2;
            sr = $urandom % 2;
            ir = $urandom % 2;
            sl = $urandom % 2;
            il = $urandom % 2;
            in = $urandom_range(15);
        end
        #10 $finish;
    end
    endtask
    always @(out) begin
        $display("Time: %0t | ld=%b inc=%b dec=%b sr=%b ir=%b sl=%b il=%b in=%0h out=%0h", 
            $time, ld, inc, dec, sr, ir, sl, il, in, out);
    end
    always #5 clk = ~clk;

    initial begin
        clk = 1'b0;

        test_alu();
        $stop;
        test_register();

        $finish;
    end

endmodule