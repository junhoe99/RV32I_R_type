`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2025/09/19 11:36:02
// Design Name: 
// Module Name: datapath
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


module datapath (
    input logic clk,
    input logic rst,

    //Instruction
    input logic [31:0] instr_opcode,
    //Control signals
    input logic [3:0] controls,
    input logic we,
    output logic [31:0] instr_rAddr
);

    logic [31:0] w_regfile_rd1, w_regfile_rd2, w_ALU_OUT;
    logic [31:0] w_pc_next;
    
    // PC는 4씩 증가
    assign w_pc_next = instr_rAddr + 4;

    register_file U_REG_FILE (
        .clk(clk),
        .rst(rst),                   // reset 신호 추가
        //Inputs
        .RA1(instr_opcode[19:15]),   //Read address 1. 5bit인 이유? 32개의 레지스터를 5bit로 표현 가능, RA1= 
        .RA2(instr_opcode[24:20]),   //Read address 2
        .WA(instr_opcode[11:7]),     //Write address
        .we(we),                     //Write enable
        .WData(w_ALU_OUT),           //Write data
        //Outputs
        .RD1(w_regfile_rd1),        //Read data 1
        .RD2(w_regfile_rd2)         //Read data 2
    );

    ALU U_ALU (
        .A(w_regfile_rd1),
        .B(w_regfile_rd2),
        .ALU_Sel(controls),
        .ALU_Out(w_ALU_OUT)
    );

    program_counter U_PC (
        .clk(clk),
        .rst(rst),
        .d(w_pc_next),
        .pc(instr_rAddr)
    );



endmodule
