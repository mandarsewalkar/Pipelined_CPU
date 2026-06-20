`timescale 1ns/1ns

//====================================================
// Registers
//====================================================

`define R0   5'd0
`define R1   5'd1
`define R2   5'd2
`define R3   5'd3
`define R4   5'd4
`define R5   5'd5
`define R6   5'd6
`define R7   5'd7
`define R8   5'd8
`define R9   5'd9
`define R10  5'd10
`define R11  5'd11
`define R12  5'd12
`define R13  5'd13
`define R14  5'd14
`define R15  5'd15
`define R16  5'd16
`define R17  5'd17
`define R18  5'd18
`define R19  5'd19
`define R20  5'd20
`define R21  5'd21
`define R22  5'd22
`define R23  5'd23
`define R24  5'd24
`define R25  5'd25
`define R26  5'd26
`define R27  5'd27
`define R28  5'd28
`define R29  5'd29
`define R30  5'd30
`define R31  5'd31

module top_instructions_tb;

reg clk;
reg rst;

reg programming_mode;
reg [15:0] load_add;
reg [23:0] instr_load;

top dut(
    .clk(clk),
    .rst(rst),
    .programming_mode(programming_mode),
    .load_add(load_add),
    .instr_load(instr_load)
);

//--------------------------------------------------
// Clock
//--------------------------------------------------

initial begin
    clk = 0;
    forever #5 clk = ~clk;
end

//--------------------------------------------------
// Loader
//--------------------------------------------------


task load_instruction;
input [15:0] address;
input [23:0] instruction;
begin
    @(posedge clk);
    load_add   = address;
    instr_load = instruction;
end
endtask

//--------------------------------------------------
// Tasks
//--------------------------------------------------

task ADD;
input [15:0] addr;
input [4:0] rd;
input [4:0] rs1;
input [4:0] rs2;
begin
    load_instruction(
        addr,
        {5'b00000,rd,rs1,rs2,4'd0}
    );
end
endtask

task SUB;
input [15:0] addr;
input [4:0] rd;
input [4:0] rs1;
input [4:0] rs2;
begin
    load_instruction(
        addr,
        {5'b00001,rd,rs1,rs2,4'd0}
    );
end
endtask

task ADDI;
input [15:0] addr;
input [4:0] rd;
input [4:0] rs1;
input [8:0] imm;
begin
    load_instruction(
        addr,
        {5'b00010,rd,rs1,imm}
    );
end
endtask

task MUL;
input [15:0] addr;
input [4:0] rd;
input [4:0] rs1;
input [4:0] rs2;
begin
    load_instruction(
        addr,
        {5'b00011,rd,rs1,rs2,4'd0}
    );
end
endtask

task MULI;
input [15:0] addr;
input [4:0] rd;
input [4:0] rs1;
input [8:0] imm;
begin
    load_instruction(
        addr,
        {5'b00100,rd,rs1,imm}
    );
end
endtask

task AND_OP;
input [15:0] addr;
input [4:0] rd;
input [4:0] rs1;
input [4:0] rs2;
begin
    load_instruction(
        addr,
        {5'b00101,rd,rs1,rs2,4'd0}
    );
end
endtask

task OR_OP;
input [15:0] addr;
input [4:0] rd;
input [4:0] rs1;
input [4:0] rs2;
begin
    load_instruction(
        addr,
        {5'b00110,rd,rs1,rs2,4'd0}
    );
end
endtask

task XOR_OP;
input [15:0] addr;
input [4:0] rd;
input [4:0] rs1;
input [4:0] rs2;
begin
    load_instruction(
        addr,
        {5'b00111,rd,rs1,rs2,4'd0}
    );
end
endtask

task NOT_OP;
input [15:0] addr;
input [4:0] rd;
input [4:0] rs1;
begin
    load_instruction(
        addr,
        {5'b01000,rd,rs1,9'd0}
    );
end
endtask

task SH;
input [15:0] addr;
input [4:0] rd;
input [4:0] rs1;
input [8:0] imm;
begin
    load_instruction(
        addr,
        {5'b01001,rd,rs1,imm}
    );
end
endtask


task CMP;
input [15:0] addr;
input [4:0] rs1;
input [4:0] rs2;
begin
    load_instruction(
        addr,
        {5'b01010,rs1,rs2,9'd0}
    );
end
endtask

task LOAD;
input [15:0] addr;
input [4:0] rd;
input [4:0] rs1;
input [8:0] imm;
begin
    load_instruction(
        addr,
        {5'b01011,rd,rs1,imm}
    );
end
endtask

task STORE;
input [15:0] addr;
input [4:0] data_reg;
input [4:0] addr_reg;
input [8:0] imm;
begin
    load_instruction(
        addr,
        {5'b01100,data_reg,addr_reg,imm}
    );
end
endtask

task JMP;
input [15:0] addr;
input [15:0] label;
begin
    load_instruction(
        addr,
        {5'b01101,3'd0,label}
    );
end
endtask

task BEQ;
input [15:0] addr;
input [15:0] label;
begin
    load_instruction(
        addr,
        {5'b01110,3'd0,label}
    );
end
endtask

task BNE;
input [15:0] addr;
input [15:0] label;
begin
    load_instruction(
        addr,
        {5'b01111,3'd0,label}
    );
end
endtask

task BLT;
input [15:0] addr;
input [15:0] label;
begin
    load_instruction(
        addr,
        {5'b10000,3'd0,label}
    );
end
endtask

task BLE;
input [15:0] addr;
input [15:0] label;
begin
    load_instruction(
        addr,
        {5'b10001,3'd0,label}
    );
end
endtask

task BGT;
input [15:0] addr;
input [15:0] label;
begin
    load_instruction(
        addr,
        {5'b10010,3'd0,label}
    );
end
endtask

task BGE;
input [15:0] addr;
input [15:0] label;
begin
    load_instruction(
        addr,
        {5'b10011,3'd0,label}
    );
end
endtask



//--------------------------------------------------
// Test Program
//--------------------------------------------------

initial begin

    rst = 1'b1;
    programming_mode = 1'b0;
    load_add = 16'd0;
    instr_load = 24'd0;

    repeat(2) @(posedge clk);
    rst = 1'b0;
    programming_mode = 1'b1;

    //--------------------------------------------------
    // CREATE MATRIX A
    //--------------------------------------------------

    ADDI(1 ,`R1,`R0,1);
    STORE(2 ,`R1,`R0,0);

    ADDI(3 ,`R1,`R0,2);
    STORE(4 ,`R1,`R0,1);

    ADDI(5 ,`R1,`R0,3);
    STORE(6 ,`R1,`R0,2);

    ADDI(7 ,`R1,`R0,4);
    STORE(8 ,`R1,`R0,3);

    //--------------------------------------------------
    // CREATE MATRIX B
    //--------------------------------------------------

    ADDI(9 ,`R1,`R0,5);
    STORE(10,`R1,`R0,4);

    ADDI(11,`R1,`R0,6);
    STORE(12,`R1,`R0,5);

    ADDI(13,`R1,`R0,7);
    STORE(14,`R1,`R0,6);

    ADDI(15,`R1,`R0,8);
    STORE(16,`R1,`R0,7);

    //==================================================
    // C00 = A00*B00 + A01*B10
    //==================================================

    LOAD(20,`R1,`R0,0);      // 1
    LOAD(21,`R2,`R0,4);      // 5
    MUL (22,`R3,`R1,`R2);    // 5

    LOAD(23,`R1,`R0,1);      // 2
    LOAD(24,`R2,`R0,6);      // 7
    MUL (25,`R4,`R1,`R2);    // 14

    ADD (26,`R5,`R3,`R4);    // 19

    ADDI(27,`R6,`R0,20);
    STORE(28,`R5,`R6,0);

    //==================================================
    // C01 = A00*B01 + A01*B11
    //==================================================

    LOAD(29,`R1,`R0,0);      // 1
    LOAD(30,`R2,`R0,5);      // 6
    MUL (31,`R3,`R1,`R2);    // 6

    LOAD(32,`R1,`R0,1);      // 2
    LOAD(33,`R2,`R0,7);      // 8
    MUL (34,`R4,`R1,`R2);    // 16

    ADD (35,`R5,`R3,`R4);    // 22

    ADDI(36,`R6,`R0,21);
    STORE(37,`R5,`R6,0);

    //==================================================
    // C10 = A10*B00 + A11*B10
    //==================================================

    LOAD(38,`R1,`R0,2);      // 3
    LOAD(39,`R2,`R0,4);      // 5
    MUL (40,`R3,`R1,`R2);    // 15

    LOAD(41,`R1,`R0,3);      // 4
    LOAD(42,`R2,`R0,6);      // 7
    MUL (43,`R4,`R1,`R2);    // 28

    ADD (44,`R5,`R3,`R4);    // 43

    ADDI(45,`R6,`R0,22);
    STORE(46,`R5,`R6,0);

    //==================================================
    // C11 = A10*B01 + A11*B11
    //==================================================

    LOAD(47,`R1,`R0,2);      // 3
    LOAD(48,`R2,`R0,5);      // 6
    MUL (49,`R3,`R1,`R2);    // 18

    LOAD(50,`R1,`R0,3);      // 4
    LOAD(51,`R2,`R0,7);      // 8
    MUL (52,`R4,`R1,`R2);    // 32

    ADD (53,`R5,`R3,`R4);    // 50

    ADDI(54,`R6,`R0,23);
    STORE(55,`R5,`R6,0);

    //==================================================
    // VERIFY RESULTS
    //==================================================

    LOAD(56,`R10,`R0,20);    // 19
    LOAD(57,`R11,`R0,21);    // 22
    LOAD(58,`R12,`R0,22);    // 43
    LOAD(59,`R13,`R0,23);    // 50


    @(posedge clk);

    programming_mode = 1'b0;

    //--------------------------------------------------
    // Execute
    //--------------------------------------------------

    repeat(2000) @(posedge clk);

    $finish;

end


endmodule