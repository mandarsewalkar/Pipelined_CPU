`timescale 1ns/1ns

module status_reg(
    input clk,
    input rst,

    input flag_fwd,
    input flag_write_en,

    input ov_flag,
    input equal_flag,
    input less_than_flag,
    input greater_than_flag,
    
    output reg ov_flag_out,
    output equal_flag_out,
    output less_than_flag_out,
    output greater_than_flag_out
);

reg ov_flag_reg;
reg equal_flag_reg;
reg less_than_flag_reg;
reg greater_than_flag_reg;

assign equal_flag_out = equal_flag_reg;
    // flag_fwd ? equal_flag : equal_flag_reg;

assign less_than_flag_out = less_than_flag_reg;
    // flag_fwd ? less_than_flag : less_than_flag_reg;

assign greater_than_flag_out = greater_than_flag_reg;
    // flag_fwd ? greater_than_flag : greater_than_flag_reg;

always@(posedge clk)
begin

    if(rst)
    begin
        ov_flag_reg <= 1'b0;
        equal_flag_reg <= 1'b0;
        less_than_flag_reg <= 1'b0;
        greater_than_flag_reg <= 1'b0;
    end
    else if(flag_write_en)
    begin
        ov_flag_reg <= ov_flag;
        equal_flag_reg <= equal_flag;
        less_than_flag_reg <= less_than_flag;
        greater_than_flag_reg <= greater_than_flag;
    end

end

endmodule