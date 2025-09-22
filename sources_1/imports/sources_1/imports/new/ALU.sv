`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2025/09/19 11:47:48
// Design Name: 
// Module Name: ALU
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


module ALU (
    input logic [31:0] A,
    input logic [31:0] B,
    input logic [3:0] ALU_Sel,  // Control Unit으로부터 입력되는 신호
    output logic [31:0] ALU_Out
);

    enum logic [3:0] {
        ADD = 4'b0000,
        SUB = 4'b0001,
        AND = 4'b0010,
        OR  = 4'b0011,
        SLT = 4'b0100,
        SLL = 4'b0101,
        SRL = 4'b0110,
        SRA = 4'b0111,
        SLTU= 4'b1000,
        XOR = 4'b1001
    } alu_op;

    always_comb begin
        case (ALU_Sel)
            ADD: ALU_Out = A + B;  // 0. ADD
            SUB: ALU_Out = A - B;  // 1. SUB
            AND: ALU_Out = A & B;  // 2. AND
            OR:  ALU_Out = A | B;  // 3. OR
            SLT: ALU_Out = (A < B) ? 32'h1 : 32'h0;  // 4. Set Less than
            SLL: ALU_Out = A << B; // 5. Shift Left Logical
            SRL: ALU_Out = A >> B; // 6. Shift Right Logical
            SRA: ALU_Out = A >>> B; // 7. Shift Right Arithmetic
            SLTU: ALU_Out = ($unsigned(A) < $unsigned(B)) ? 32'h1 : 32'h0; // 8. Set Less than Unsigned
            XOR: ALU_Out = A ^ B;  // 9. XOR
            default:    ALU_Out = 32'bx;  // X가 나오면 안됨.
        endcase
    end

endmodule
