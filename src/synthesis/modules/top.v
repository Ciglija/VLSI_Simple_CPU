module top #(
    parameter DIVISOR    = 50000000,
    parameter FILE_NAME  = "mem_init.mif",
    parameter ADDR_WIDTH = 6,
    parameter DATA_WIDTH = 16
)(
    input  clk,
    input  rst_n,
    input  [2:0] btn,
    input  [9:0] sw,
    output [9:0] led,
    output [27:0] hex
);

    wire slow_clk;

    clk_div #(DIVISOR) clk_div_inst (
        .clk(clk),
        .rst_n(rst_n & sw[9]),
        .out(slow_clk)
    );

    wire [ADDR_WIDTH-1:0] addr;
    wire [DATA_WIDTH-1:0] data_out;
    wire [DATA_WIDTH-1:0] mem;
    wire we;

    wire [ADDR_WIDTH-1:0] pc_val;
    wire [ADDR_WIDTH-1:0] sp_val;
    wire [DATA_WIDTH-1:0] cpu_out;
    wire cpu_status;

    wire [3:0] cpu_input;
    assign cpu_input = sw[3:0];

    cpu #(
        .ADDR_WIDTH(ADDR_WIDTH),
        .DATA_WIDTH(DATA_WIDTH)
    ) cpu_inst (
        .clk(slow_clk),
        .rst_n(rst_n),
        .in({12'b0, cpu_input}),
        .control(btn[0]),
        .status(cpu_status),
        .we(we),
        .addr(addr),
        .data(data_out),
        .mem(mem),
        .pc(pc_val),
        .sp(sp_val),
        .out(cpu_out)
    );

    memory #(
        .ADDR_WIDTH(ADDR_WIDTH),
        .DATA_WIDTH(DATA_WIDTH),
        .FILE_NAME(FILE_NAME)
    ) memory_inst (
        .clk(slow_clk),
        .we(we),
        .addr(addr),
        .data(data_out),
        .out(mem)
    );

    wire [3:0] pc_ones, pc_tens;
    wire [3:0] sp_ones, sp_tens;

    bcd bcd_pc (
        .in(pc_val),
        .ones(pc_ones),
        .tens(pc_tens)
    );

    bcd bcd_sp (
        .in(sp_val),
        .ones(sp_ones),
        .tens(sp_tens)
    );

    ssd ssd0 (.in(pc_ones), .out(hex[6:0]));
    ssd ssd1 (.in(pc_tens), .out(hex[13:7]));
    ssd ssd2 (.in(sp_ones), .out(hex[20:14]));
    ssd ssd3 (.in(sp_tens), .out(hex[27:21]));

    assign led[4:0] = cpu_out[4:0];
    assign led[9:5] = 5'b0;

endmodule
