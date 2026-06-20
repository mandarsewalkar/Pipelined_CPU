`timescale 1ns/1ns

module store_val_reg(
    input clk,
    input rst,

    input [1:0] reg_write_en,

    input [15:0] rs1_val,
    input [15:0] rd_val_wb,

    output reg [15:0] rs1_val_out
);

always@(posedge clk)
begin

    if(rst)
        rs1_val_out <= 16'd0;
    else if(reg_write_en == 2'b01)
        rs1_val_out <= rs1_val;
    else if(reg_write_en == 2'b10)
        rs1_val_out <= rd_val_wb;

end

endmodule