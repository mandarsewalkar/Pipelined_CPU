`timescale 1ns/1ns

module if_id_reg(
    input clk,
    input rst,
    input data_write_en,
    input [1:0] hazard_flag,
    input [15:0] curr_addr,
    input [23:0] curr_instr,
    output reg [39:0] data_out
);


always@(posedge clk)
begin
    if(rst || hazard_flag == 2'b11)
        data_out <= 40'd0;
    else if (data_write_en == 1'b1)
        data_out <= {curr_addr, curr_instr};
end

endmodule