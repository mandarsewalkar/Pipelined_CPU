`timescale 1ns/1ns

module hazard_controller(
    input clk,
    input rst,

    input regWrite_ex_mem,
    input regWrite_wb,
    input memWrite_if_id,
    input memWrite_id_ex,
    input memWrite_ex_mem,
    input memRead_ex_mem,
    input memToReg_out_wb,

    input branch_taken,
    input branch_id_ex,
    input [4:0] op_code_id_ex,
    input [4:0] op_code_ex_mem,

    input [4:0] rs1_decoded,
    input [4:0] rs2_decoded,
    input [4:0] rs1_id_ex,
    input [4:0] rs2_id_ex,
    input [4:0] rs1_out_ex_mem, // for store val use signal

    input [4:0] rd_id_ex,
    input [4:0] rd_ex_mem,
    input [4:0] rd_wb,

    output reg [1:0] forwardA,
    output reg [1:0] forwardA_id_ex,
    output reg [1:0] forwardB,
    output reg [1:0] forwardB_id_ex,
    output reg flag_fwd,

    output reg pc_write,
    output reg if_id_write_en,

    output reg [1:0] store_val_write_en,
    output reg store_val_use_en,
    
    output reg [1:0] hazard_flag
);

// forward A
always@(*)
begin
    if(regWrite_ex_mem && rs1_id_ex == rd_ex_mem && rd_ex_mem != 5'b0
    && memWrite_id_ex == 1'b0)
        if(memRead_ex_mem == 1'b0) //. so that it wont send read_add instead of data
            forwardA = 2'b01;
        else
            forwardA = 2'b11;

    else if(regWrite_wb && rs1_id_ex == rd_wb && rd_wb != 5'b0
    && memWrite_id_ex == 1'b0)
        forwardA = 2'b10;
    else
        forwardA = 2'b00;
end

// forward A_id_ex
always@(*)
begin
    if(regWrite_wb && rs1_decoded == rd_wb 
    && rd_wb != 5'b0 && memWrite_id_ex == 1'b0)
        forwardA_id_ex = 2'b10;
    else
        forwardA_id_ex = 2'b00;
end

// forward B
always@(*)
begin
    if(regWrite_ex_mem && rs2_id_ex == rd_ex_mem && rd_ex_mem != 5'b0)
        if(memRead_ex_mem == 1'b0) //. so that it wont send read_add instead of data
            forwardB = 2'b01;
        else
            forwardB = 2'b11;

    else if(regWrite_wb && rs2_id_ex == rd_wb && rd_wb != 5'b0)
        forwardB = 2'b10;
    else
        forwardB = 2'b00;
end

// forward B_id_ex
always@(*)
begin
    if(regWrite_wb && rs2_decoded == rd_wb 
    && rd_wb != 5'b0 && memWrite_id_ex == 1'b0)
        forwardB_id_ex = 2'b10;
    else
        forwardB_id_ex = 2'b00;
end

// Flag forward
always@(*)
begin
    if(op_code_ex_mem == 5'b01010 && branch_id_ex == 1'b1)
        flag_fwd = 1'b1;
    else
        flag_fwd = 1'b0;
end

wire load_use_hazard;

assign load_use_hazard =
    (op_code_id_ex == 5'b01011) &&
    (rd_id_ex != 5'd0) &&
    (
        (rd_id_ex == rs1_decoded) ||
        (rd_id_ex == rs2_decoded)
    );

// FLUSHING
always@(*)
begin
    hazard_flag = 2'b00;
    pc_write = 1'b1;
    if_id_write_en = 1'b1;
    // Pipeline flushing
    if(branch_taken || op_code_id_ex == 5'b01101)
        hazard_flag = 2'b11;

    // NOP Insertion
    else if(load_use_hazard)
    begin
        // hazard_flag = 2'b01; // NOP INSERTION
        // pc_write = 1'b0; // PC HALT
        // if_id_write_en = 1'b0; // IF_ID HALT
    end
end

wire store_hazard_exe;
wire store_hazard_load;
wire store_haz_use;
reg store_haz_use_gap;

assign store_hazard_exe = 
    // ALU - STORE
    ((rd_ex_mem == rs1_id_ex) && (rd_ex_mem != 0)
    && (memWrite_id_ex == 1'b1))
    // ALU - X - STORE
    ||((memWrite_if_id == 1'b1) && (memRead_ex_mem == 1'b0)
    && (memWrite_ex_mem == 1'b0) && (rs1_decoded == rd_ex_mem)
    && (rd_ex_mem != 0));

assign store_haz_use = 
    // ALU - STORE
    ((memWrite_ex_mem == 1'b1) && (rd_wb == rs1_out_ex_mem)
    && (rd_wb != 0)) ||
    // LOAD - STORE
    ((memWrite_ex_mem == 1'b1) && (rd_wb == rs1_out_ex_mem)
    && memToReg_out_wb == 1'b1);


assign store_hazard_load = 
    // LOAD - STORE
    ((memRead_ex_mem) && 
    (rd_ex_mem == rs1_id_ex || rd_ex_mem == rs2_id_ex)
    && (memWrite_id_ex == 1'b1))
    // LOAD - X - STORE
    ||((memWrite_if_id == 1'b1) && (memRead_ex_mem == 1'b1)
    && (rs1_decoded == rd_ex_mem));

always@(posedge clk)
begin
    if(rst)
        store_haz_use_gap <= 1'b0;
    else if((memWrite_id_ex == 1'b1)
    && (rd_wb == rs1_id_ex) && (rd_wb != 1'b0))
        store_haz_use_gap <= 1'b1;
    else
        store_haz_use_gap <= 1'b0;
end

always @(*)
begin
    store_val_write_en = 2'b00;
    store_val_use_en   = 1'b0;

    if(store_hazard_exe)
        store_val_write_en = 2'b01;

    else if(store_hazard_load)
        store_val_write_en = 2'b10;

    else if(store_haz_use || store_haz_use_gap)
        store_val_use_en = 1'b1;
end

endmodule