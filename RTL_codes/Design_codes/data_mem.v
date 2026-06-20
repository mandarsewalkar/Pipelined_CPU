`timescale 1ns/1ns

module data_mem(
    input clk,
    input rst,
    input store_write_en,
    input data_write_en,
    input data_read_en,
    input [15:0] address,
    input [15:0] data_load,
    input [15:0] store_data_load,
    output reg [15:0] MDR
);

reg [15:0] data_mem [0:255];
integer i;

reg data_write_done;
reg data_read_done;

always@(posedge clk)
begin
    data_write_done = 1'b0;

    if(rst)
        begin
            for(i=0;i<256;i=i+1)
                data_mem[i] <= 16'd0;
        end
    else if(data_write_en == 1'b1 && store_write_en == 1'b1)
        begin
            data_mem[address] <= store_data_load;
            data_write_done = 1'b1;
        end
    else if(data_write_en == 1'b1)
        begin
            data_mem[address] <= data_load;
            data_write_done = 1'b1;
        end
end

always @(*)
begin
    if(data_read_en)
    begin
        MDR = data_mem[address];
        data_read_done = 1'b1;
    end
    else
    begin
        MDR = 16'd0;
        data_read_done = 1'b0;
    end
end

endmodule