`timescale 1ns/1ns

module ID_EX_reg(
    input clk,
    input rst,
    input [1:0] haz_ip,

    // Inputs
    input [4:0] op_code,
    input [15:0] pc,
    input [3:0] alu_op,
    input [4:0] rd,
    input [4:0] rs1,
    input [4:0] rs2,
    input [15:0] rs1_val,
    input [15:0] rs2_val,
    input [15:0] rd_val_wb,
    input [15:0] S_imme_label,

    // control signals
    input [1:0] forwardA,
    input [1:0] forwardB,
    input regWrite,
    input aluSrc,
    input memRead,
    input memToReg,
    input memWrite,
    input branch,
    input jump,
    input psr_flag_write_en,

    // Output
    // output reg [95:0] id_ex_reg_val;
    output reg [4:0] op_code_out,
    output reg [15:0] pc_out,
    output reg [3:0] alu_op_out,
    output reg [4:0] rd_out,
    output reg [4:0] rs1_out,
    output reg [4:0] rs2_out,
    output reg [15:0] rs1_val_out,
    output reg [15:0] rs2_val_out,
    output reg [15:0] S_imme_label_out,

    output reg regWrite_out,
    output reg aluSrc_out,
    output reg memRead_out,
    output reg memToReg_out,
    output reg memWrite_out,
    output reg branch_out,
    output reg jump_out,
    output reg psr_flag_write_en_out
);

always@(posedge clk)
begin

    // op_code_out = 5'd0;
    // pc_out = 16'd0;
    // alu_op_out = 4'd0;
    // rd_out = 5'd0;
    // rs1_out = 5'd0;
    // rs2_out = 5'd0;
    // rs1_val_out = 16'd0;
    // rs2_val_out = 16'd0;
    // S_imme_label_out = 16'd0;

    // regWrite_out = 1'd0;
    // aluSrc_out = 1'd0;
    // memRead_out = 1'd0;
    // memToReg_out = 1'd0;
    // memWrite_out = 1'd0;
    // branch_out = 1'd0;
    // jump_out = 1'd0;
    
    if(rst || haz_ip == 2'b11) // reset or pipeline flush
    begin
        op_code_out <= 5'd0;
        pc_out <= 16'd0;
        alu_op_out <= 4'd0;
        rd_out <= 5'd0;
        rs1_out <= 5'd0;
        rs2_out <= 5'd0;
        rs1_val_out <= 16'd0;
        rs2_val_out <= 16'd0;
        S_imme_label_out <= 16'd0;

        regWrite_out <= 1'd0;
        aluSrc_out <= 1'd0;
        memRead_out <= 1'd0;
        memToReg_out <= 1'd0;
        memWrite_out <= 1'd0;
        branch_out <= 1'd0;
        jump_out <= 1'd0;
        psr_flag_write_en_out <= 1'd0;
    end
    else if(haz_ip == 2'b01) // NOP insertion
    begin
        op_code_out <= 5'b11111;
        pc_out <= 16'd0;
        alu_op_out <= 4'd0;
        rd_out <= 5'd0;
        rs1_out <= 5'd0;
        rs2_out <= 5'd0;
        rs1_val_out <= 16'd0;
        rs2_val_out <= 16'd0;
        S_imme_label_out <= 16'd0;

        regWrite_out <= 1'd0;
        aluSrc_out <= 1'd0;
        memRead_out <= 1'd0;
        memToReg_out <= 1'd0;
        memWrite_out <= 1'd0;
        branch_out <= 1'd0;
        jump_out <= 1'd0;
        psr_flag_write_en_out <= 1'd0;

    end
    else 
    begin

        op_code_out <= op_code;
        pc_out <= pc;
        alu_op_out <= alu_op;
        rd_out <= rd;
        rs1_out <= rs1;
        rs2_out <= rs2;
        
        if(forwardA == 2'b10)
            rs1_val_out <= rd_val_wb;
        else 
            rs1_val_out <= rs1_val;
        
        if(forwardB == 2'b10)
            rs2_val_out <= rd_val_wb;
        else 
            rs2_val_out <= rs2_val;

        // rs1_val_out <= rs1_val;
        // rs2_val_out <= rs2_val;
        S_imme_label_out <= S_imme_label;

        regWrite_out <= regWrite;
        aluSrc_out <= aluSrc;
        memRead_out <= memRead;
        memToReg_out <= memToReg;
        memWrite_out <= memWrite;
        branch_out <= branch;
        jump_out <= jump;
        psr_flag_write_en_out <= psr_flag_write_en;

    end
    

end

endmodule