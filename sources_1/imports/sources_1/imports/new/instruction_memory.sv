`timescale 1ns / 1ps
///////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2025/09/19 11:55:51
// Design Name: 
// Module Name: instruction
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
    
// Instruction Memory, 즉 ROM을 설계
module instruction_memory (
    input  logic [31:0] rAddr,
    output logic [31:0] rData
);

    logic [31:0] rom[0:63]; // 64개의 32bit 명령어 저장 가능

    initial begin
        // ALU 테스트용 명령어들 (정확한 RISC-V 인코딩)
        rom[0]  = 32'h00208133; // 0. ADD: x2 = x1 + x2 
        rom[1]  = 32'h402081b3; // 1. SUB: x3 = x1 - x2   
        rom[2]  = 32'h00737233; // 2. AND: x4 = x6 & x7 
        rom[3]  = 32'h007362b3; // 3. OR:  x5 = x6 | x7 
        rom[4]  = 32'h00732333; // 4. SLT: x6 = x6 < x7 ? 1 : 0 
        rom[5]  = 32'h00909433; // 5. SLL: x8 = x1 << x9[4:0] 
        rom[6]  = 32'h0090d4b3; // 6. SRL: x9 = x1 >> x9[4:0] 
        rom[7]  = 32'h4090d533; // 7. SRA: x10 = x1 >>> x9[4:0] (16 >>> 3 = 4)
        rom[8]  = 32'h00733533; // 8. SLTU: x10 = x6 <u x7 ? 1 : 0 (100 <u 50 = 0, but non-zero operands)
        rom[9]  = 32'h00914633; // 9. XOR: x12 = x1 ^ x9 
    end

    assign rData = rom[rAddr[31:2]]; // 32bit instruction이므로 word address로 변환 (하위 2bit 제거)
endmodule
