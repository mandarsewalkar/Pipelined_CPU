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
// ARRAY CREATION
//--------------------------------------------------

//LINEAR SORT

// array creation
ADDI(1,`R2, `R0, 99);
ADDI(2,`R1, `R0, 0); // R1 = 0
STORE(3,`R2, `R1, 0);

ADDI(4,`R2, `R0, 23);
ADDI(5,`R1, `R1, 1); // R1 = 1
STORE(6,`R2, `R1, 0);

ADDI(7,`R2, `R0, 67);
ADDI(8,`R1, `R1, 1); // R1 = 2
STORE(9,`R2, `R1, 0);

ADDI(10,`R2, `R0, 38);
ADDI(11,`R1, `R1, 1); // R1 = 3
STORE(12,`R2, `R1, 0);

ADDI(13,`R2, `R0, 170);
ADDI(14,`R1, `R1, 1); // R1 = 4
STORE(15,`R2, `R1, 0);

ADDI(16,`R2, `R0, 4);
ADDI(17,`R1, `R1, 1); // R1 = 5
STORE(18,`R2, `R1, 0);

// DISPLAY ARRAY

ADDI(19,`R1, `R0, 0); // R1 = 0
LOAD(20,`R3, `R1, 0);

ADDI(21,`R1, `R1, 1); // R1 = 1
LOAD(22,`R4, `R1, 0);

ADDI(23,`R1, `R1, 1); // R1 = 2
LOAD(24,`R5, `R1, 0);

ADDI(25,`R1, `R1, 1); // R1 = 3
LOAD(26,`R6, `R1, 0);

ADDI(27,`R1, `R1, 1); // R1 = 4
LOAD(28,`R7, `R1, 0);

ADDI(29,`R1, `R1, 1); // R1 = 5
LOAD(30,`R8, `R1, 0);

// // SWAP FUNCTION
STORE(100, `R4, `R2, 0);
ADDI(101, `R2, `R2, 256+1); // R2 = PAST ADD
STORE(102, `R5, `R2, 0);
ADDI(103,`R2, `R2, 1); // R2 = CURR ADD
JMP(104, 34);


// LINEAR SORT
ADDI(31,`R3, `R0, 5); // R3 = 5 (ARRAY MAX INDEX)
ADDI(32,`R1, `R0, 0); // R1 = 0
ADDI(33,`R2, `R0, 0); // R2 = 0

LOAD(34,`R4, `R2, 0);   // R4 = MEM[R2]
ADDI(35,`R2, `R2, 1); // R2 = 1
LOAD(36,`R5, `R2, 0);   // R5 = MEM[R2]

// LOOP EXIT CONDITION R2 > 5
CMP(37, `R2, `R3);
BGT(38, 42);

CMP(39,`R4, `R5);
BGT(40, 100);
JMP(41, 34);

ADDI(42, `R1, `R1, 1);

// LOOP EXIT CONDITION R1 > 5
CMP(43, `R1, `R3);
BGT(44, 46);

// OUTER LOOP
JMP(45, 33);

// DISPLAY ARRAY

ADDI(46,`R1, `R0, 0); // R1 = 0
LOAD(47,`R3, `R1, 0);

ADDI(48,`R1, `R1, 1); // R1 = 1
LOAD(49,`R4, `R1, 0);

ADDI(50,`R1, `R1, 1); // R1 = 2
LOAD(51,`R5, `R1, 0);

ADDI(52,`R1, `R1, 1); // R1 = 3
LOAD(53,`R6, `R1, 0);

ADDI(54,`R1, `R1, 1); // R1 = 4
LOAD(55,`R7, `R1, 0);

ADDI(56,`R1, `R1, 1); // R1 = 5
LOAD(57,`R8, `R1, 0);


    @(posedge clk);

    programming_mode = 1'b0;

    //--------------------------------------------------
    // Execute
    //--------------------------------------------------

    repeat(2000) @(posedge clk);

    $finish;

end


endmodule