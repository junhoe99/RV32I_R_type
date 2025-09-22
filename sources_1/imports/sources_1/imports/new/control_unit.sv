`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2025/09/19 13:49:27
// Design Name: 
// Module Name: control_unit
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


module control_unit(
    input logic [31:0] instr_opcode,
    output logic [3:0] controls,
    output logic wr_en
    );


    // controls 
    // 3-bit control signal for ALU operation
    wire [6:0] funct7 = instr_opcode[31:25];
    wire [2:0] funct3 = instr_opcode[14:12];
    wire [6:0] opcode = instr_opcode[6:0];

    always_comb begin
        case(opcode)
            7'b0110011: begin // R-type
                case({funct7, funct3})
                    10'b0000000_000: controls = 4'b0000; // 0. ADD
                    10'b0100000_000: controls = 4'b0001; // 1. SUB
                    10'b0000000_111: controls = 4'b0010; // 2. AND
                    10'b0000000_110: controls = 4'b0011; // 3. OR
                    10'b0000000_010: controls = 4'b0100; // 4. SLT
                    10'b0000000_001: controls = 4'b0101; // 5. SLL
                    10'b0000000_101: controls = 4'b0110; // 6. SRL
                    10'b0100000_101: controls = 4'b0111; // 7. SRA
                    10'b0000000_011: controls = 4'b1000; // 8. SLTU (treat as ADD for simplicity)
                    10'b0000000_100: controls = 4'b1001; // 9. XOR (treat as AND for simplicity)
                    default: controls = 4'bxxxx; // Undefined operation
                endcase
            end
            default: begin
                controls = 4'bxxxx; // Undefined operation
            end
        endcase
    end

    // Write Enable
    // R-type instruction일 때만 wr_en 활성화
    assign wr_en = (opcode == 7'b0110011) ? 1'b1 : 1'b0;        

endmodule
