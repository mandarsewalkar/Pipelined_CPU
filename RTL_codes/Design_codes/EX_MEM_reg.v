`timescale 1ns/1ns

module EX_MEM_reg(
    input clk,
    input rst,

    input [4:0] op_code,
    input [4:0] rd,
    input [4:0] rs1,
    input [15:0] alu_output,
    input [15:0] store_val,

    input regWrite,
    input memRead,
    input memToReg,
    input memWrite,

    output reg [4:0] op_code_out,
    output reg [4:0] rd_out,
    output reg [4:0] rs1_out,
    output reg [15:0] alu_output_out,
    output reg [15:0] store_val_out,

    output reg regWrite_out,
    output reg memRead_out,
    output reg memToReg_out,
    output reg memWrite_out
    
);

always@(posedge clk)
begin

    if(rst)
    begin
        op_code_out <= 5'd0;
        rd_out <= 5'd0;
        rs1_out <= 5'd0;
        alu_output_out <= 16'd0;
        store_val_out <= 16'd0;

        regWrite_out <= 1'd0;
        memRead_out <= 1'd0;
        memToReg_out <= 1'd0;
        memWrite_out <= 1'd0;
    end
    else
    begin
        op_code_out <= op_code;
        rd_out <= rd;
        rs1_out <= rs1;
        alu_output_out <= alu_output;
        store_val_out <= store_val;

        regWrite_out <= regWrite;
        memRead_out <= memRead;
        memToReg_out <= memToReg;
        memWrite_out <= memWrite;
    end

end


endmodule