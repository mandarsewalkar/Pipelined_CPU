`timescale 1ns/1ns

module decoder(
    input [39:0] instr_in,

    // outputs
    output reg [4:0] op_code,
    output reg [15:0] pc,
    output reg [3:0] alu_code,
    output reg [4:0] rd,
    output reg [4:0] rs1,
    output reg [4:0] rs2,
    output reg [15:0] immediate_label,

    // control signals
    output reg regWrite,
    output reg aluSrc,
    output reg memRead,
    output reg memToReg,
    output reg memWrite,
    output reg branch,
    output reg jump,
    output reg psr_flag_write_en
);

// reg [4:0] code;

// * Instruction set 
//     - ALU
//         1. ADD  0x00000
//         2. SUB  0x00001
//         3. ADDI  0x00010
//         4. SUBI  0x00011

//     - Logical
//         1. AND  0x00100
//         2. OR  0x00101
//         3. XOR  0x00110
//         4. NOT  0x00111
//         5. SHL 0x01000
//         6. SHR 0x01001

//     - Comparison

//         1. CMP 0x01010

//     - Data Movement
//         1. LOAD  0x01011
//         2. STORE  0x01100
       
//    - Flow control
//         1. JMP  0x01101
//         2. BEQ  0x01110
//         3. BNE  0x01111
//         4. BLT 0x10000
//         5. BLE 0x10001
//         6. BHT 0x10010
//         7. BHE 0x10011

always@(*)
begin

    //initialization
    op_code = 5'd0;
    pc = 16'd0;
    alu_code = 4'd0;
    rd = 5'd0;
    rs1 = 5'd0;
    rs2 = 5'd0;
    immediate_label = 16'd0;

    regWrite = 1'd0;
    aluSrc = 1'd0;
    memRead = 1'd0;
    memToReg = 1'd0;
    memWrite = 1'd0;
    branch = 1'd0;
    jump = 1'd0;
    psr_flag_write_en = 1'd0;

    // code = instr_in[23:19];

    case(instr_in[23:19])

    // ADD
    5'b00000: begin 
        op_code = instr_in[23:19];
        pc = instr_in[39:24];
        alu_code = 4'd0;
        rd  = instr_in[18:14];
        rs1 = instr_in[13:9];
        rs2 = instr_in[8:4];
        immediate_label = 16'd0;

        regWrite = 1'd1;
        aluSrc = 1'd0;
        memRead = 1'd0;
        memToReg = 1'd0;
        memWrite = 1'd0;
        branch = 1'd0;
        jump = 1'd0;
        psr_flag_write_en = 1'd0;
    end

    // SUB
    5'b00001: begin
        op_code = instr_in[23:19];
        pc = instr_in[39:24];
        alu_code = 4'd1;
        rd  = instr_in[18:14];
        rs1 = instr_in[13:9];
        rs2 = instr_in[8:4];
        immediate_label = 16'd0;

        regWrite = 1'd1;
        aluSrc = 1'd0;
        memRead = 1'd0;
        memToReg = 1'd0;
        memWrite = 1'd0;
        branch = 1'd0;
        jump = 1'd0;
        psr_flag_write_en = 1'd0;
    end

    // ADDI
    5'b00010: begin 

        op_code = instr_in[23:19];
        pc = instr_in[39:24];
        alu_code = 4'd0;
        rd  = instr_in[18:14];
        rs1 = instr_in[13:9];
        rs2 = 5'd0;
        immediate_label = {7'd0, instr_in[8:0]};

        regWrite = 1'd1;
        aluSrc = 1'd1;
        memRead = 1'd0;
        memToReg = 1'd0;
        memWrite = 1'd0;
        branch = 1'd0;
        jump = 1'd0;
        psr_flag_write_en = 1'd0;
    end

    // MUL
    5'b00011: begin
        op_code = instr_in[23:19];
        pc = instr_in[39:24];
        alu_code = 4'd2;
        rd  = instr_in[18:14];
        rs1 = instr_in[13:9];
        rs2 = instr_in[8:4];
        immediate_label = 16'd0;

        regWrite = 1'd1;
        aluSrc = 1'd0;
        memRead = 1'd0;
        memToReg = 1'd0;
        memWrite = 1'd0;
        branch = 1'd0;
        jump = 1'd0;
        psr_flag_write_en = 1'd0;
    end

    // MULI
    5'b00100: begin

        op_code = instr_in[23:19];
        pc = instr_in[39:24];
        alu_code = 4'd2;
        rd  = instr_in[18:14];
        rs1 = instr_in[13:9];
        rs2 = 5'd0;
        immediate_label = {7'd0, instr_in[8:0]};

        regWrite = 1'd1;
        aluSrc = 1'd1;
        memRead = 1'd0;
        memToReg = 1'd0;
        memWrite = 1'd0;
        branch = 1'd0;
        jump = 1'd0;
        psr_flag_write_en = 1'd0;
    end

    // AND
    5'b00101: begin
        op_code = instr_in[23:19];
        pc = instr_in[39:24];
        alu_code = 4'd3;
        rd  = instr_in[18:14];
        rs1 = instr_in[13:9];
        rs2 = instr_in[8:4];
        immediate_label = 16'd0;

        regWrite = 1'd1;
        aluSrc = 1'd0;
        memRead = 1'd0;
        memToReg = 1'd0;
        memWrite = 1'd0;
        branch = 1'd0;
        jump = 1'd0;
        psr_flag_write_en = 1'd0;
    end

    // ANDI
    // 5'b00110: begin
    //     op_code = instr_in[23:19];
    //     pc = instr_in[39:24];
    //     alu_code = 4'd3;
    //     rd  = instr_in[18:14];
    //     rs1 = instr_in[13:9];
    //     rs2 = 5'd0;
    //     immediate_label = instr_in[7:0];

    //     regWrite = 1'd1;
    //     aluSrc = 1'd1;
    //     memRead = 1'd0;
    //     memToReg = 1'd0;
    //     memWrite = 1'd0;
    //     branch = 1'd0;
    //     jump = 1'd0;
    // end

    // OR
    5'b00110: begin
        op_code = instr_in[23:19];
        pc = instr_in[39:24];
        alu_code = 4'd4;
        rd  = instr_in[18:14];
        rs1 = instr_in[13:9];
        rs2 = instr_in[8:4];
        immediate_label = 16'd0;

        regWrite = 1'd1;
        aluSrc = 1'd0;
        memRead = 1'd0;
        memToReg = 1'd0;
        memWrite = 1'd0;
        branch = 1'd0;
        jump = 1'd0;
        psr_flag_write_en = 1'd0;
    end

    // ORI
    // 5'b01000: begin

    //     op_code = instr_in[23:19];
    //     pc = instr_in[39:24];
    //     alu_code = 4'd4;
    //     rd  = instr_in[18:14];
    //     rs1 = instr_in[13:9];
    //     rs2 = 5'd0;
    //     immediate_label = instr_in[7:0];

    //     regWrite = 1'd1;
    //     aluSrc = 1'd1;
    //     memRead = 1'd0;
    //     memToReg = 1'd0;
    //     memWrite = 1'd0;
    //     branch = 1'd0;
    //     jump = 1'd0;
    // end

    // XOR
    5'b00111: begin

        op_code = instr_in[23:19];
        pc = instr_in[39:24];
        alu_code = 4'd5;
        rd  = instr_in[18:14];
        rs1 = instr_in[13:9];
        rs2 = instr_in[8:4];
        immediate_label = 16'd0;

        regWrite = 1'd1;
        aluSrc = 1'd0;
        memRead = 1'd0;
        memToReg = 1'd0;
        memWrite = 1'd0;
        branch = 1'd0;
        jump = 1'd0;
        psr_flag_write_en = 1'd0;
    end

    // XORI
    // 5'b01010: begin

    //     op_code = instr_in[23:19];
    //     pc = instr_in[39:24];
    //     alu_code = 4'd5;
    //     rd  = instr_in[18:14];
    //     rs1 = instr_in[13:9];
    //     rs2 = 5'd0;
    //     immediate_label = instr_in[7:0];

    //     regWrite = 1'd1;
    //     aluSrc = 1'd1;
    //     memRead = 1'd0;
    //     memToReg = 1'd0;
    //     memWrite = 1'd0;
    //     branch = 1'd0;
    //     jump = 1'd0;
    // end
    
    // NOT
    5'b01000: begin
        op_code = instr_in[23:19];
        pc = instr_in[39:24];
        alu_code = 4'd6;
        rd  = instr_in[18:14];
        rs1 = instr_in[13:9];
        rs2 = 5'd0;
        immediate_label = 16'd0;

        regWrite = 1'd1;
        aluSrc = 1'd0;
        memRead = 1'd0;
        memToReg = 1'd0;
        memWrite = 1'd0;
        branch = 1'd0;
        jump = 1'd0;
        psr_flag_write_en = 1'd0;
    end

    // SHIFT
    5'b01001: begin
        op_code = instr_in[23:19];
        pc = instr_in[39:24];
        alu_code = 4'd7;
        rd  = instr_in[18:14];
        rs1 = instr_in[13:9];
        rs2 = 5'd0;
        immediate_label = {7'd0, instr_in[8:0]};

        regWrite = 1'd1;
        aluSrc = 1'd1;
        memRead = 1'd0;
        memToReg = 1'd0;
        memWrite = 1'd0;
        branch = 1'd0;
        jump = 1'd0;
        psr_flag_write_en = 1'd0;
    end

    // CMP
    5'b01010: begin
        op_code = instr_in[23:19];
        pc = instr_in[39:24];
        alu_code = 4'd8;
        rd  = 5'd0;
        rs1 = instr_in[18:14];
        rs2 = instr_in[13:9];
        immediate_label = 16'd0;

        regWrite = 1'd0;
        aluSrc = 1'd0;
        memRead = 1'd0;
        memToReg = 1'd0;
        memWrite = 1'd0;
        branch = 1'd0;
        jump = 1'd0;
        psr_flag_write_en = 1'd1;
    end

    // LOAD
    5'b01011: begin
        op_code = instr_in[23:19];
        pc = instr_in[39:24];
        alu_code = 4'd0;
        rd  = instr_in[18:14];
        rs2 = instr_in[13:9];
        rs1 = 5'd0;
        immediate_label = {7'd0, instr_in[8:0]};

        regWrite = 1'd1;
        aluSrc = 1'd1;
        memRead = 1'd1;
        memToReg = 1'd1;
        memWrite = 1'd0;
        branch = 1'd0;
        jump = 1'd0;
        psr_flag_write_en = 1'd0;
    end

    // STORE
    5'b01100: begin
        op_code = instr_in[23:19];
        pc = instr_in[39:24];
        alu_code = 4'd0;
        rd  = 5'd0;
        rs1 = instr_in[18:14];
        rs2 = instr_in[13:9];
        immediate_label = {7'd0, instr_in[8:0]};

        regWrite = 1'd0;
        aluSrc = 1'd1;
        memRead = 1'd0;
        memToReg = 1'd0;
        memWrite = 1'd1;
        branch = 1'd0;
        jump = 1'd0;
        psr_flag_write_en = 1'd0;
    end

    // JUMP
    5'b01101: begin
        op_code = instr_in[23:19];
        pc = instr_in[39:24];
        alu_code = 4'b1111;
        rd  = 5'd0;
        rs1 = 5'd0;
        rs2 = 5'd0;
        immediate_label = instr_in[15:0];

        regWrite = 1'd0;
        aluSrc = 1'd0;
        memRead = 1'd0;
        memToReg = 1'd0;
        memWrite = 1'd0;
        branch = 1'd0;
        jump = 1'd1;
        psr_flag_write_en = 1'd0;
    end

    5'b01110,
    5'b01111,
    5'b10000,
    5'b10001,
    5'b10010,
    5'b10011: begin
        op_code = instr_in[23:19];
        pc = instr_in[39:24];
        alu_code = 4'b1111;
        rd  = 5'd0;
        rs1 = 5'd0;
        rs2 = 5'd0;
        immediate_label = instr_in[15:0];

        regWrite = 1'd0;
        aluSrc = 1'd0;
        memRead = 1'd0;
        memToReg = 1'd0;
        memWrite = 1'd0;
        branch = 1'd1;
        jump = 1'd0;
        psr_flag_write_en = 1'd0;
    end

    5'b11111:begin
        // NOP
    end

    default: begin
        // INVALID OPCODE
    end
    
    endcase
end

endmodule