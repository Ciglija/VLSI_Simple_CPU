module cpu #(
    parameter ADDR_WIDTH = 6,
    parameter DATA_WIDTH = 16
) (
    input clk,
    input rst_n,
    input [DATA_WIDTH-1:0] mem,
    input [DATA_WIDTH-1:0] in,
    input control,
    output reg status,
    output reg we,
    output [ADDR_WIDTH-1:0] addr,
    output [DATA_WIDTH-1:0] data,
    output [DATA_WIDTH-1:0] out,
    output [ADDR_WIDTH-1:0] pc,
    output [ADDR_WIDTH-1:0] sp
);

// =====================
// PC    
// =====================
reg [5:0] pc_in;
wire [5:0] pc_out;
reg pc_cl, pc_ld, pc_inc, pc_dec, pc_sr, pc_ir, pc_sl, pc_il;

// =====================
// SP
// =====================
reg [5:0] sp_in;
wire [5:0] sp_out;
reg sp_cl, sp_ld, sp_inc, sp_dec, sp_sr, sp_ir, sp_sl, sp_il;

// =====================
// IR
// =====================
reg [31:0] ir_in;
wire [31:0] ir_out;
reg ir_cl, ir_ld, ir_inc, ir_dec, ir_sr, ir_ir, ir_sl, ir_il;

// =====================
// MAR
// =====================
reg [5:0] mar_in;
wire [5:0] mar_out;
reg mar_cl, mar_ld, mar_inc, mar_dec, mar_sr, mar_ir, mar_sl, mar_il;

// =====================
// MDR
// =====================
reg [15:0] mdr_in;
wire [15:0] mdr_out;
reg mdr_cl, mdr_ld, mdr_inc, mdr_dec, mdr_sr, mdr_ir, mdr_sl, mdr_il;

// =====================
// ACC
// =====================
reg [15:0] acc_in;
wire [15:0] acc_out;
reg acc_cl, acc_ld, acc_inc, acc_dec, acc_sr, acc_ir, acc_sl, acc_il;

// =====================
// REGISTER INSTANTIATIONS
// =====================
register #(6) PC(.clk(clk), .rst_n(rst_n), .cl(pc_cl), .ld(pc_ld), .in(pc_in), .inc(pc_inc), .dec(pc_dec), .sr(pc_sr), .ir(pc_ir), .sl(pc_sl), .il(pc_il), .out(pc_out));
register #(6) SP(.clk(clk), .rst_n(rst_n), .cl(sp_cl), .ld(sp_ld), .in(sp_in), .inc(sp_inc), .dec(sp_dec), .sr(sp_sr), .ir(sp_ir), .sl(sp_sl), .il(sp_il), .out(sp_out));
register #(32) IR(.clk(clk), .rst_n(rst_n), .cl(ir_cl), .ld(ir_ld), .in(ir_in), .inc(ir_inc), .dec(ir_dec), .sr(ir_sr), .ir(ir_ir), .sl(ir_sl), .il(ir_il), .out(ir_out));
register #(6) MAR(.clk(clk), .rst_n(rst_n), .cl(mar_cl), .ld(mar_ld), .in(mar_in), .inc(mar_inc), .dec(mar_dec), .sr(mar_sr), .ir(mar_ir), .sl(mar_sl), .il(mar_il), .out(mar_out));
register #(16) MDR(.clk(clk), .rst_n(rst_n), .cl(mdr_cl), .ld(mdr_ld), .in(mdr_in), .inc(mdr_inc), .dec(mdr_dec), .sr(mdr_sr), .ir(mdr_ir), .sl(mdr_sl), .il(mdr_il), .out(mdr_out));
register #(16) ACC(.clk(clk), .rst_n(rst_n), .cl(acc_cl), .ld(acc_ld), .in(acc_in), .inc(acc_inc), .dec(acc_dec), .sr(acc_sr), .ir(acc_ir), .sl(acc_sl), .il(acc_il), .out(acc_out));

// =====================
// FSM STATES
// =====================
localparam reset          = 6'd0;
localparam fetch1         = 6'd1;
localparam wait_mem1      = 6'd2;
localparam load_mdr       = 6'd3; 
localparam load_ih        = 6'd4;
localparam decode1        = 6'd5;  
localparam wait_mem2      = 6'd6; 
localparam load_addrOp1   = 6'd7;
localparam ind_adr1       = 6'd8;
localparam wait_mem3      = 6'd9;
localparam decode2        = 6'd10;
localparam wait_mem4      = 6'd11;
localparam ind_adr2       = 6'd12;
localparam wait_mem5      = 6'd13;
localparam load_addrOp2   = 6'd14;
localparam decode3        = 6'd15;
localparam wait_mem6      = 6'd16;
localparam ind_adr3       = 6'd17;
localparam wait_mem7      = 6'd18;
localparam load_addrOp3   = 6'd19;
localparam execute        = 6'd20;
localparam mov_op         = 6'd21;
localparam mov_op_execute1 = 6'd22;
localparam mov_op_execute2 = 6'd23;
localparam add_op         = 6'd24;
localparam add_op_execute1 = 6'd25;
localparam alu_execute1   = 6'd26;
localparam mem_write_alu1 = 6'd27;
localparam in_op_execute1 = 6'd28;
localparam out_op_execute1= 6'd29;
localparam stop_op1       = 6'd30;
localparam stop_op2       = 6'd31;
localparam stop_op3       = 6'd32;
localparam mem_write_alu2 = 6'd33;
localparam in_op_execute2 = 6'd34;
localparam check_addr1    = 6'd35;
localparam check_addr2    = 6'd36;
localparam check_addr3    = 6'd37;
localparam check_addr4    = 6'd38;
localparam check_addr5    = 6'd39;  
localparam check_addr6    = 6'd40;
localparam out_op_execute2= 6'd41;
localparam wait_mem8      = 6'd42;
localparam wait_mem9      = 6'd43;
localparam wait_mem10     = 6'd44;
localparam stopped        = 6'd45;
localparam increment_pc   = 6'd46;

// =====================
// OPCODES
// =====================
localparam OPC_MOV  = 4'b0000;
localparam OPC_ADD  = 4'b0001;
localparam OPC_SUB  = 4'b0010;
localparam OPC_MUL  = 4'b0011;
localparam OPC_DIV  = 4'b0100;
localparam OPC_IN   = 4'b0111;
localparam OPC_OUT  = 4'b1000;
localparam OPC_STOP = 4'b1111;

// =====================
// INTERNAL REGISTERS
// =====================
reg [DATA_WIDTH-1:0] out_reg, out_next;
reg [5:0] state_reg, state_next;
reg [2:0] alu_op;
reg [DATA_WIDTH-1:0] alu_src_a, alu_src_b;

alu #(16) ALU(.oc(alu_op), .a(alu_src_a), .b(alu_src_b), .f(alu_f));

wire [DATA_WIDTH-1:0] alu_f;

reg [2:0] src_addr1_reg, src_addr1_next;
reg [2:0] src_addr2_reg, src_addr2_next;
reg [2:0] dst_addr_reg,  dst_addr_next;

reg waiting_for_input;

// =====================
// IR DECODE SIGNALS
// =====================
wire indirect_op1, indirect_op2, indirect_op3;
wire [3:0] opcode;

assign indirect_op1 = ir_out[27];
assign indirect_op2 = ir_out[23];
assign indirect_op3 = ir_out[19];
assign opcode       = ir_out[31:28];

// =====================
// OUTPUTS
// =====================
assign out  = out_reg;
assign pc   = pc_out;
assign sp   = sp_out;
assign addr = mar_out;
assign data = mdr_out;

// =====================
// SEQUENTIAL LOGIC
// =====================
always @(posedge clk, negedge rst_n) begin
    if(!rst_n) begin
        out_reg <= {DATA_WIDTH{1'b0}};
        state_reg <= reset;
        src_addr1_reg <= 3'd0;
        src_addr2_reg <= 3'd0;
        dst_addr_reg  <= 3'd0;
    end
    else begin
        out_reg <= out_next;
        state_reg <= state_next;
        src_addr1_reg <= src_addr1_next;
        src_addr2_reg <= src_addr2_next;
        dst_addr_reg  <= dst_addr_next;
    end
end

// =====================
// COMBINATIONAL LOGIC (MAIN FSM)
// =====================
always @(*) begin

    // Default assignments
    out_next = out_reg;
    state_next = state_reg;
    src_addr1_next = src_addr1_reg;
    src_addr2_next = src_addr2_reg;
    dst_addr_next  = dst_addr_reg;

    // Reset all registers
    pc_ld  = 0; pc_cl  = 0; pc_inc = 0; pc_dec = 0; pc_sr  = 0; pc_ir  = 0; pc_sl  = 0; pc_il  = 0; pc_in = 0;
    sp_ld  = 0; sp_cl  = 0; sp_inc = 0; sp_dec = 0; sp_sr  = 0; sp_ir  = 0; sp_sl  = 0; sp_il  = 0; sp_in = 0;
    ir_ld  = 0; ir_cl  = 0; ir_inc = 0; ir_dec = 0; ir_sr  = 0; ir_ir  = 0; ir_sl  = 0; ir_il  = 0; ir_in = 0;
    mar_ld = 0; mar_cl = 0; mar_inc= 0; mar_dec= 0; mar_sr = 0; mar_ir = 0; mar_sl = 0; mar_il = 0; mar_in = 0;
    mdr_ld = 0; mdr_cl = 0; mdr_inc= 0; mdr_dec= 0; mdr_sr = 0; mdr_ir = 0; mdr_sl = 0; mdr_il = 0; mdr_in = 0;
    acc_ld = 0; acc_cl = 0; acc_inc= 0; acc_dec= 0; acc_sr = 0; acc_ir = 0; acc_sl = 0; acc_il = 0; acc_in = 0;

    we = 0;
    alu_op = 3'b000; alu_src_a = 0; alu_src_b = 0;
    status = 1'b0;

    case(state_reg)
        reset: begin
            pc_ld = 1'b1; pc_in = 6'd8;
            sp_ld = 1'b1; sp_in = {ADDR_WIDTH{1'b1}};
            state_next = fetch1;
        end

        fetch1: begin
            mar_ld = 1'b1; mar_in = pc;
            state_next = wait_mem1;
        end

        wait_mem1: state_next = load_mdr;

        load_mdr: begin
            mdr_ld = 1'b1; mdr_in = mem;
            state_next = load_ih;
        end

        load_ih: begin
            ir_ld = 1'b1; ir_in = {mdr_out, 16'd0};
            state_next = wait_mem3;
        end

        wait_mem3: state_next = decode1;

        decode1: begin
            if(indirect_op1) begin
                mar_ld = 1'b1; mar_in = ir_out[26:24];
                state_next = wait_mem2;
            end else state_next = load_addrOp1;
        end

        wait_mem2: state_next = check_addr1;

        check_addr1: begin
            mdr_ld = 1'b1; mdr_in = mem;
            state_next = load_addrOp1;
        end

        load_addrOp1: begin
            src_addr1_next = indirect_op1 ? mdr_out : ir_out[26:24];
            state_next = decode2;
        end

        decode2: begin
            if(indirect_op2) begin
                mar_ld = 1'b1; mar_in = ir_out[22:20];
                state_next = wait_mem4;
            end else state_next = load_addrOp2;
        end

        wait_mem4: state_next = check_addr3;

        check_addr3: begin
            mdr_ld = 1'b1; mdr_in = mem;
            state_next = load_addrOp2;
        end

        load_addrOp2: begin
            src_addr2_next = indirect_op2 ? mdr_out : ir_out[22:20];
            state_next = decode3;
        end

        decode3: begin
            if(indirect_op3) begin
                mar_ld = 1'b1; mar_in = ir_out[18:16];
                state_next = wait_mem6;
            end else state_next = load_addrOp3;
        end

        wait_mem6: state_next = check_addr5;

        check_addr5: begin
            mdr_ld = 1'b1; mdr_in = mem;
            state_next = load_addrOp3;
        end

        load_addrOp3: begin
            dst_addr_next = indirect_op3 ? mdr_out : ir_out[18:16];
            state_next = execute;
        end

        // =====================
        // EXECUTE
        // =====================
        execute: begin
            case(opcode)
                OPC_MOV: begin
                    mar_ld = 1'b1; mar_in = {3'b000, src_addr2_next};
                    state_next = wait_mem7;
                end

                OPC_ADD, OPC_SUB, OPC_MUL: begin
                    mar_ld = 1'b1; mar_in = {3'b000, src_addr2_next};
                    state_next = wait_mem8;
                end

                OPC_DIV: state_next = increment_pc;

                OPC_IN: begin
                    mar_ld = 1'b1; mar_in = src_addr1_next;
                    if (control) begin  // If keyboard input is available
                        status = 1'b1;  // Acknowledge we received the input
                        state_next = in_op_execute1;
                        //waiting_for_input = 1'b0;
                    end else begin
                     // Wait for keyboard input
                        status = 1'b1;  // Indicate CPU is ready for input
                        state_next = execute;  // Stay in execute state to keep checking
                        //waiting_for_input = 1'b1;
                    end
                end

                OPC_OUT: begin
                    mar_ld = 1'b1; mar_in = src_addr1_next;
                    state_next = wait_mem5;
                end

                OPC_STOP: begin
                    mar_ld = 1'b1; mar_in = src_addr1_next;
                    state_next = stop_op1;
                end
            endcase
        end

        // =====================
        // MOV
        // =====================
        wait_mem7: state_next = mov_op;

        mov_op: begin
            if(dst_addr_next == 4'b0000) begin
                mdr_ld = 1'b1; mdr_in = mem;
                state_next = mov_op_execute1;
            end
        end

        mov_op_execute1: begin
            mar_ld = 1'b1; mar_in = src_addr1_next;
            state_next = mov_op_execute2;
        end

        mov_op_execute2: begin
            we = 1'b1;
            state_next = increment_pc;
        end

        // =====================
        // ADD / ALU
        // =====================
        wait_mem8: state_next = add_op;

        add_op: begin
            acc_ld = 1'b1; acc_in = mem;
            mar_ld = 1'b1; mar_in = dst_addr_next;
            state_next = wait_mem9;
        end

        wait_mem9: state_next = add_op_execute1;

        add_op_execute1: begin
            mdr_ld = 1'b1; mdr_in = mem;
            state_next = alu_execute1;
        end

        alu_execute1: begin
            alu_src_a = acc_out;
            alu_src_b = mdr_out;

            case(opcode)
                OPC_ADD: alu_op = 3'b000;
                OPC_SUB: alu_op = 3'b001;
                OPC_MUL: alu_op = 3'b010;
                OPC_DIV: alu_op = 3'b011;
            endcase

            mdr_ld = 1'b1; mdr_in = alu_f;
            state_next = mem_write_alu1;
        end

        mem_write_alu1: begin
            mar_ld = 1'b1; mar_in = src_addr1_next;
            state_next = wait_mem10;
        end

        wait_mem10: state_next = mem_write_alu2;

        mem_write_alu2: begin
            we = 1'b1;
            state_next = increment_pc;
        end

        // =====================
        // IN
        // =====================
        in_op_execute1: begin
            mdr_ld = 1'b1; mdr_in = in;
            state_next = in_op_execute2;
            waiting_for_input = 1'b0;

        end

        in_op_execute2: begin
            we = 1'b1;
            state_next = increment_pc;
        end

        // =====================
        // OUT
        // =====================
        wait_mem5: state_next = out_op_execute1;

        out_op_execute1: begin
            mdr_ld = 1'b1; mdr_in = mem;
            state_next = out_op_execute2;
        end

        out_op_execute2: begin
            out_next = mdr_out;
            state_next = increment_pc;
        end

        // =====================
        // STOP
        // =====================
        stop_op1: begin
            if(src_addr1_next != 3'b000) out_next = mem;
            mar_ld = 1'b1; mar_in = src_addr2_next;
            state_next = stop_op2;
        end

        stop_op2: begin
            if(src_addr2_next != 3'b000) out_next = mem;
            mar_ld = 1'b1; mar_in = dst_addr_next;
            state_next = stop_op3;
        end

        stop_op3: begin
            if(dst_addr_next != 3'b000) out_next = mem;
            state_next = stopped;
        end

        increment_pc: begin 
            pc_inc = 1'b1;
            state_next = fetch1;
        end
        stopped: state_next = stopped;

    endcase
end

endmodule
