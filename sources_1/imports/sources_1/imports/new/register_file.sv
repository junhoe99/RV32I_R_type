`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2025/09/19 11:40:05
// Design Name: 
// Module Name: register_file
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


module register_file (
    input logic clk,
    input logic rst,  // reset 신호 추가
    //Inputs
    input logic [4:0] RA1,   //Read address가 5bit인 이유? 32개의 레지스터를 5bit로 표현 가능
    input logic [4:0] RA2,
    input logic [4:0] WA,
    input logic we,
    input logic [31:0] WData,
    //Outputs
    output logic [31:0] RD1,
    output logic [31:0] RD2
);

    logic [31:0] reg_file[0:31];  //32개의 32bit 레지스터

    //Write operation과 Reset 로직 결합
    always_ff @(posedge clk or posedge rst) begin
        if (rst) begin
            // Reset 시 레지스터 초기화 (확실한 ALU 테스트 결과를 위해)
            reg_file[0] <= 32'd0;       // x0 is always 0
            reg_file[1] <= 32'd16;      // 0x10 (for clear shift results)
            reg_file[2] <= 32'd2;       // shift amount (small)
            reg_file[3] <= 32'd0;       // will be set by ADD
            reg_file[4] <= 32'd0;       // will be set by SUB
            reg_file[5] <= 32'd0;       // will be set by AND
            reg_file[6] <= 32'd100;     // large value for comparisons
            reg_file[7] <= 32'd50;      // medium value
            reg_file[8] <= 32'hFFFFFFE0; // negative value (-32)
            reg_file[9] <= 32'd3;       // small shift amount
            // 나머지 레지스터들은 0으로 초기화
            for (int i = 10; i < 32; i++) begin
                reg_file[i] <= 32'd0;
            end
        end else begin
            // 정상 동작 시 write operation
            if(we && WA != 5'b00000) begin  // x0 레지스터에는 쓰기 금지
                reg_file[WA] <= WData;
            end
        end
    end


    //Read operation - x0는 항상 0 반환
    assign RD1 = (RA1 == 5'b00000) ? 32'h00000000 : reg_file[RA1];
    assign RD2 = (RA2 == 5'b00000) ? 32'h00000000 : reg_file[RA2];
endmodule
