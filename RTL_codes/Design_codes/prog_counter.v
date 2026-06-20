`timescale 1ns/1ns

module prog_counter(
    input clk,
    input rst,

    input jump,
    input branch,

    input pc_write,
    input programming_mode,

    input [4:0] op_code,
    input [15:0] label,

    input equal_flag,
    input less_than_flag,
    input greater_than_flag,

    output reg [15:0] curr_address,
    output branch_taken_out
);

reg branch_taken;

assign branch_taken_out = branch_taken;

always @(*)
begin
    branch_taken = 1'b0;

    case(op_code)
        5'b01110: branch_taken = equal_flag;
        5'b01111: branch_taken = ~equal_flag;
        5'b10000: branch_taken = less_than_flag;
        5'b10001: branch_taken = less_than_flag || equal_flag;
        5'b10010: branch_taken = greater_than_flag;
        5'b10011: branch_taken = greater_than_flag || equal_flag;
    endcase
end

always @(posedge clk)
begin
    if(rst || programming_mode)
        curr_address <= 16'd0;

    else if(pc_write)
    begin
            if(jump)
                curr_address <= label;

            else if(branch_taken)
                curr_address <= label;

            else
                curr_address <= curr_address + 1;
    end
end

endmodule