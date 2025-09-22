`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2025/09/19 14:15:41
// Design Name: 
// Module Name: cpu_core
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


module cpu_core(
    input logic clk,
    input logic rst
    );


    wire [31:0] w_instr_opcode;
    wire [3:0] w_controls;
    wire w_wr_en;
    wire [31:0] w_pc;


    datapath U_DP(
        .clk(clk),
        .rst(rst),
        //Instruction
        .instr_opcode(w_instr_opcode),
        //Control signals
        .controls(w_controls),
        .we(w_wr_en),
        .instr_rAddr(w_pc)
    );    
    
    control_unit U_CU(
        .instr_opcode(w_instr_opcode),
        .controls(w_controls),
        .wr_en(w_wr_en)
    );

    instruction_memory U_ROM(
        .rAddr(w_pc),
        .rData(w_instr_opcode)
    );

endmodule
