`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2025/09/19 14:34:03
// Design Name: 
// Module Name: tb_cpu_core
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


module tb_cpu_core();

    logic clk=0, rst=1;

    cpu_core U_CPU_CORE(
        .clk(clk),
        .rst(rst)
    );

    always #5 clk = ~clk;

    // 신호 모니터링을 위한 변수들
    logic [31:0] current_instr;
    logic [4:0] WA, RA1, RA2;
    logic [31:0] PC;
    logic [3:0] ALU_Sel;
    logic [31:0] ALU_A, ALU_B, ALU_Out;
    
    // 내부 신호 접근
    assign current_instr = U_CPU_CORE.w_instr_opcode;
    assign PC = U_CPU_CORE.w_pc;
    assign WA = current_instr[11:7];
    assign RA1 = current_instr[19:15];  
    assign RA2 = current_instr[24:20];
    assign ALU_Sel = U_CPU_CORE.w_controls;
    assign ALU_A = U_CPU_CORE.U_DP.w_regfile_rd1;
    assign ALU_B = U_CPU_CORE.U_DP.w_regfile_rd2;
    assign ALU_Out = U_CPU_CORE.U_DP.w_ALU_OUT;

    initial begin
        #20;
        rst = 0;
        
        // 각 클럭마다 instruction과 ALU 연산 결과 출력
        repeat(10) begin
            @(posedge clk);
            $display("Time: %0t, PC: %0d, ALU_Sel: %0d, A: %0d(0x%h), B: %0d(0x%h), Result: %0d(0x%h)", 
                     $time, PC, ALU_Sel, ALU_A, ALU_A, ALU_B, ALU_B, ALU_Out, ALU_Out);
            $display("  -> Instr: %h, WA: x%0d, RA1: x%0d, RA2: x%0d", 
                     current_instr, WA, RA1, RA2);
        end
        
        $stop;
    end
endmodule
