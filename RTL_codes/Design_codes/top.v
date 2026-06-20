`timescale 1ns/1ns

module top(
    input clk,
    input rst,

    input programming_mode,
    input [15:0] load_add,
    input [23:0] instr_load
);

// PC
wire branch_taken;
wire [15:0] curr_address;

// PROG MEM
wire [23:0] curr_instr;

// IF/ID reg 
wire [39:0] data_out;

// DECODER 
wire [4:0] op_code;
wire [15:0] pc;
wire [3:0] alu_code;
wire [4:0] rd_add;
wire [4:0] rs1_add;
wire [4:0] rs2_add;
wire [15:0] immediate_label;

// control signals
wire regWrite;
wire aluSrc;
wire memRead;
wire memToReg;
wire memWrite;
wire branch;
wire jump;
wire psr_flag_write_en;

// REG FILE 
wire [15:0] rs1_val;
wire [15:0] rs2_val;

// HAZARD SIGNALS
wire [1:0] haz_flag;
wire [1:0] forwardA;
wire [1:0] forwardA_id_ex;
wire [1:0] forwardB;
wire [1:0] forwardB_id_ex;
wire flag_fwd;
wire pc_write;
wire if_id_write_en;
wire [1:0] store_val_reg_write_en;
wire store_val_use_en;

// ID/EX REG 
wire [4:0] op_code_out_id_ex;
wire [15:0] pc_out_id_ex;
wire [3:0] alu_op_out_id_ex;
wire [4:0] rd_out_id_ex;
wire [4:0] rs1_out_id_ex;
wire [4:0] rs2_out_id_ex;
wire [15:0] rs1_val_out_id_ex;
wire [15:0] rs2_val_out_id_ex;
wire [15:0] S_imme_label_out_id_ex;

wire regWrite_out_id_ex;
wire aluSrc_out_id_ex;
wire memRead_out_id_ex;
wire memToReg_out_id_ex;
wire memWrite_out_id_ex;
wire branch_out_id_ex;
wire jump_out_id_ex;
wire psr_flag_write_en_out_id_ex;

// ALU 
wire [15:0] alu_exe_output;
wire [15:0] wb_data;
wire ov_flag;
wire equal_flag;
wire less_than_flag;
wire greater_than_flag;

// PSR
wire ov_flag_out;
wire equal_flag_out;
wire less_than_flag_out;
wire greater_than_flag_out;

// EX_MEM_REG
wire [4:0] op_code_out_ex_mem;
wire [4:0] rd_out_ex_mem;
wire [4:0] rs1_out_ex_mem;
wire [15:0] alu_output_out_ex_mem;
wire [15:0] store_val_out_ex_mem;

wire regWrite_out_ex_mem;
wire memRead_out_ex_mem;
wire memToReg_out_ex_mem;
wire memWrite_out_ex_mem;

// STORE VAL REG
wire [15:0] rs1_val_out_store_reg;

// DATA MEM
wire [15:0] data_mem_out;

// WB REG
wire [4:0] rd_out_wb;
wire [15:0] wb_out;

wire regWrite_out_wb;
wire memToReg_out_wb;
 
// PC MODULE
prog_counter prog_counter(
    clk,
    rst,

    jump_out_id_ex,
    branch_out_id_ex,

    pc_write,
    programming_mode,

    op_code_out_id_ex,
    S_imme_label_out_id_ex,

    equal_flag_out,
    less_than_flag_out,
    greater_than_flag_out,

    curr_address,
    branch_taken
);
    
// PROG MEM MODULE
prog_mem prog_mem(
    clk,
    rst,
    programming_mode,

    curr_address,

    load_add,
    instr_load,
    // output
    curr_instr
);

// IF/ID reg MODULE
if_id_reg if_id_reg(
    clk,
    rst,
    if_id_write_en,
    haz_flag,
    curr_address,
    curr_instr,
    // output
    data_out
);

// DECODER MODULE
decoder decoder(
    data_out,

    // outputs
    op_code,
    pc,
    alu_code,
    rd_add,
    rs1_add,
    rs2_add,
    immediate_label,

    // control signals
    regWrite,
    aluSrc,
    memRead,
    memToReg,
    memWrite,
    branch,
    jump,
    psr_flag_write_en
);

// REG FILE MODULE
reg_file regfile(
    clk,
    rst,
    regWrite_out_wb,

    rs1_add,
    rs2_add,
    rd_out_wb,

    wb_out,
    // outputs
    rs1_val,
    rs2_val
);

// HAZARD CONTROLLER
hazard_controller hazard_controller(
    clk,
    rst,
    
    regWrite_out_ex_mem,
    regWrite_out_wb,
    memWrite,
    memWrite_out_id_ex,
    memWrite_out_ex_mem,
    memRead_out_ex_mem,
    memToReg_out_wb,

    branch_taken,
    branch_out_id_ex,
    op_code_out_id_ex,
    op_code_out_ex_mem,

    rs1_add,
    rs2_add,
    rs1_out_id_ex,
    rs2_out_id_ex,
    rs1_out_ex_mem,

    rd_out_id_ex,
    rd_out_ex_mem,
    rd_out_wb,
    // outputs
    forwardA,
    forwardA_id_ex,
    forwardB,
    forwardB_id_ex,
    flag_fwd,

    pc_write,
    if_id_write_en,

    store_val_reg_write_en,
    store_val_use_en,
    
    haz_flag
);

// ID/EX REG MODULE
ID_EX_reg id_ex_reg(
    clk,
    rst,
    haz_flag,

    // Inputs
    op_code,
    pc,
    alu_code,
    rd_add,
    rs1_add,
    rs2_add,
    rs1_val,
    rs2_val,
    wb_out,
    immediate_label,

    // control signals
    forwardA_id_ex,
    forwardB_id_ex,
    regWrite,
    aluSrc,
    memRead,
    memToReg,
    memWrite,
    branch,
    jump,
    psr_flag_write_en,

    // Output
    op_code_out_id_ex,
    pc_out_id_ex,
    alu_op_out_id_ex,
    rd_out_id_ex,
    rs1_out_id_ex,
    rs2_out_id_ex,
    rs1_val_out_id_ex,
    rs2_val_out_id_ex,
    S_imme_label_out_id_ex,

    regWrite_out_id_ex,
    aluSrc_out_id_ex,
    memRead_out_id_ex,
    memToReg_out_id_ex,
    memWrite_out_id_ex,
    branch_out_id_ex,
    jump_out_id_ex,
    psr_flag_write_en_out_id_ex
);


alu alu(
    alu_op_out_id_ex,
    aluSrc_out_id_ex,
    memRead_out_id_ex,
    memWrite_out_id_ex,
    data_mem_out, 

    forwardA,
    forwardB,

    rs1_val_out_id_ex,
    rs2_val_out_id_ex,

    rs2_val_out_id_ex,

    S_imme_label_out_id_ex,

    alu_output_out_ex_mem,
    wb_out,
    
    // outputs
    alu_exe_output,

    // status reg
    ov_flag,
    equal_flag,
    less_than_flag,
    greater_than_flag
);

status_reg psr(
    clk,
    rst,

    flag_fwd,
    psr_flag_write_en_out_id_ex,

    ov_flag,
    equal_flag,
    less_than_flag,
    greater_than_flag,
    
    ov_flag_out,
    equal_flag_out,
    less_than_flag_out,
    greater_than_flag_out
);

EX_MEM_reg ex_mem_reg(
    clk,
    rst,

    op_code_out_id_ex,
    rd_out_id_ex,
    rs1_out_id_ex,
    alu_exe_output,
    rs1_val_out_id_ex,

    regWrite_out_id_ex,
    memRead_out_id_ex,
    memToReg_out_id_ex,
    memWrite_out_id_ex,

    // outputs
    op_code_out_ex_mem,
    rd_out_ex_mem,
    rs1_out_ex_mem,
    alu_output_out_ex_mem,
    store_val_out_ex_mem,

    regWrite_out_ex_mem,
    memRead_out_ex_mem,
    memToReg_out_ex_mem,
    memWrite_out_ex_mem
    
);

store_val_reg store_val_reg(
    clk,
    rst,

    store_val_reg_write_en,

    alu_output_out_ex_mem,
    data_mem_out,

    rs1_val_out_store_reg
);

data_mem data_mem(
    clk,
    rst,
    store_val_use_en,
    memWrite_out_ex_mem,
    memRead_out_ex_mem,
    alu_output_out_ex_mem,
    store_val_out_ex_mem,
    rs1_val_out_store_reg,
    // outputs
    data_mem_out
);

WB_reg wb_reg(
    clk,
    rst,

    rd_out_ex_mem,
    alu_output_out_ex_mem,
    data_mem_out,

    regWrite_out_ex_mem,
    memToReg_out_ex_mem,

    // outputs
    rd_out_wb,
    wb_out,

    regWrite_out_wb,
    memToReg_out_wb  
);


endmodule