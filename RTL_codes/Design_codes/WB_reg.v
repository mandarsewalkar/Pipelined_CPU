`timescale 1ns/1ns

module WB_reg(
    input clk,
    input rst,

    input [4:0] rd,
    input [15:0] alu_output,
    input [15:0] mem_output,

    input regWrite,
    input memToReg,

    output reg [4:0] rd_out,
    output reg [15:0] wb_out,

    output reg regWrite_out,
    output memToReg_out
    
);

assign memToReg_out = memToReg;

always@(posedge clk)
begin

    if(rst)
    begin
        rd_out <= 5'd0;
        wb_out <= 16'd0;

        regWrite_out <= 1'd0;
    end
    else
    begin
        rd_out <= rd;
        if(memToReg == 1'b1)
            wb_out <= mem_output;
        else
            wb_out <= alu_output;
        regWrite_out <= regWrite;
    end

end


endmodule