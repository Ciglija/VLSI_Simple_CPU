// ==  ==  ==  ==  ==  ==  ==  ==  ==  ==  ==  ==  ==  ==  ==  ==  ==  == 
// Copyright (c) 2014 by Terasic Technologies Inc.
// ==  ==  ==  ==  ==  ==  ==  ==  ==  ==  ==  ==  ==  ==  ==  ==  ==  == 
//
// Permission:
//
//   Terasic grants permission to use and modify this code for use
//   in synthesis for all Terasic Development Boards and Altera Development
//   Kits made by Terasic. Other use of this code, including the selling,
//   duplication, or modification of any portion is strictly prohibited.
//
// Disclaimer:
//
//   This VHDL/Verilog or C/C++ source code is intended as a design reference
//   which illustrates how these types of functions can be implemented.
//   It is the user's responsibility to verify their design for
//   consistency and functionality through the use of formal
//   verification methods. Terasic provides no warranty regarding the use
//   or functionality of this code.
//
// ==  ==  ==  ==  ==  ==  ==  ==  ==  ==  ==  ==  ==  ==  ==  ==  ==  == 
//
//  Terasic Technologies Inc
//  9F., No.176, Sec.2, Gongdao 5th Rd, East Dist, Hsinchu City, 30070. Taiwan
//
//
//                     web: http://www.terasic.com/
//                     email: support@terasic.com
//
// ==  ==  ==  ==  ==  ==  ==  ==  ==  ==  ==  ==  ==  ==  ==  ==  ==  == 
//   Ver  :| Author            :| Mod. Date :| Changes Made:
//   V1.0 :| Yue Yang          :| 08/25/2014:| Initial Revision
// ==  ==  ==  ==  ==  ==  ==  ==  ==  ==  ==  ==  ==  ==  ==  ==  ==  == 

module DE0_CV_TOP(input CLOCK2_50,
                  input CLOCK3_50,
                  inout CLOCK4_50,
                  input CLOCK_50,
                  output [12:0] DRAM_ADDR,
                  output [1:0] DRAM_BA,
                  output DRAM_CAS_N,
                  output DRAM_CKE,
                  output DRAM_CLK,
                  output DRAM_CS_N,
                  inout [15:0] DRAM_DQ,
                  output DRAM_LDQM,
                  output DRAM_RAS_N,
                  output DRAM_UDQM,
                  output DRAM_WE_N,
                  inout [35:0] GPIO_0,
                  inout [35:0] GPIO_1,
                  output [6:0] HEX0,
                  output [6:0] HEX1,
                  output [6:0] HEX2,
                  output [6:0] HEX3,
                  output [6:0] HEX4,
                  output [6:0] HEX5,
                  input [3:0] KEY,
                  output [9:0] LEDR,
                  inout PS2_CLK,
                  inout PS2_CLK2,
                  inout PS2_DAT,
                  inout PS2_DAT2,
                  input RESET_N,
                  output SD_CLK,
                  inout SD_CMD,
                  inout [3:0] SD_DATA,
                  input [9:0] SW,
                  output [3:0] VGA_B,
                  output [3:0] VGA_G,
                  output VGA_HS,
                  output [3:0] VGA_R,
                  output VGA_VS);
    // ==  ==  ==  ==  ==  ==  ==  ==  ==  ==  ==  ==  ==  ==  ==  ==  == 
    //  REG/WIRE declarations
    // ==  ==  ==  ==  ==  ==  ==  ==  ==  ==  ==  ==  ==  ==  ==  ==  == 
    
    //assign {HEX3, HEX2} = 14'h3FFF;

    wire SW9_deb;
    wire SW9_red;

    wire SW8_deb;
    wire SW8_red;

    wire SW7_deb;
    wire SW7_red;

    wire SW6_deb;
    wire SW6_red;

    wire SW5_deb;
    wire SW5_red;

    wire SW4_deb;
    wire SW4_red;

    wire SW3_deb;
    wire SW3_red;

    wire SW2_deb;
    wire SW2_red;

    wire SW1_deb;
    wire SW1_red;

    wire SW0_deb;
    wire SW0_red;

    // ==  ==  ==  ==  ==  ==  ==  ==  ==  ==  ==  ==  ==  ==  ==  ==  == 
    //  Structural coding
    // ==  ==  ==  ==  ==  ==  ==  ==  ==  ==  ==  ==  ==  ==  ==  ==  == 

    // debouncer deb9(.clk(CLOCK_50), .rst_n(rst_n), .in(SW[9]), .out(SW9_deb));
    // red red_inst9(.clk(CLOCK_50), .rst_n(rst_n), .in(SW9_deb), .out(SW9_red));

    // debouncer deb8(.clk(CLOCK_50), .rst_n(rst_n), .in(SW[8]), .out(SW8_deb));
    // red red_inst8(.clk(CLOCK_50), .rst_n(rst_n), .in(SW8_deb), .out(SW8_red));

    // debouncer deb7(.clk(CLOCK_50), .rst_n(rst_n), .in(SW[7]), .out(SW7_deb));
    // red red_inst7(.clk(CLOCK_50), .rst_n(rst_n), .in(SW7_deb), .out(SW7_red));

    // debouncer deb6(.clk(CLOCK_50), .rst_n(rst_n), .in(SW[7]), .out(SW7_deb));
    // red red_inst6(.clk(CLOCK_50), .rst_n(rst_n), .in(SW7_deb), .out(SW7_red));

    // debouncer deb5(.clk(CLOCK_50), .rst_n(rst_n), .in(SW[5]), .out(SW5_deb));
    // red red_inst5(.clk(CLOCK_50), .rst_n(rst_n), .in(SW5_deb), .out(SW5_red));

    // debouncer deb4(.clk(CLOCK_50), .rst_n(rst_n), .in(SW[4]), .out(SW4_deb));
    // red red_inst4(.clk(CLOCK_50), .rst_n(rst_n), .in(SW4_deb), .out(SW4_red));

    // debouncer deb3(.clk(CLOCK_50), .rst_n(rst_n), .in(SW[3]), .out(SW3_deb));
    // red red_inst3(.clk(CLOCK_50), .rst_n(rst_n), .in(SW3_deb), .out(SW3_red));

    // debouncer deb2(.clk(CLOCK_50), .rst_n(rst_n), .in(SW[2]), .out(SW2_deb));
    // red red_inst2(.clk(CLOCK_50), .rst_n(rst_n), .in(SW2_deb), .out(SW2_red));

    // debouncer deb1(.clk(CLOCK_50), .rst_n(rst_n), .in(SW[1]), .out(SW1_deb));
    // red red_inst1(.clk(CLOCK_50), .rst_n(rst_n), .in(SW1_deb), .out(SW1_red));
    
    // debouncer deb0(.clk(CLOCK_50), .rst_n(rst_n), .in(SW[0]), .out(SW0_deb));
    // red red_inst0(.clk(CLOCK_50), .rst_n(rst_n), .in(SW0_deb), .out(SW0_red));


    top #(
      .DIVISOR(50_000_000),
      .FILE_NAME("mem_init.mif"),
      .ADDR_WIDTH(6),
      .DATA_WIDTH(16)
    ) top_inst (
      .clk(CLOCK_50),
      .kbd({PS2_DAT, PS2_CLK}),
      .btn(~KEY[2:0]),
      .sw(SW[9:0]),
      .mnt({VGA_HS, VGA_VS, VGA_R, VGA_G, VGA_B}),
      .led(LEDR[9:0]),
      .hex({HEX5, HEX4, HEX1, HEX0})
    );



endmodule
