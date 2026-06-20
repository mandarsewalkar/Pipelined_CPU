`timescale 1ns/1ns

module alu (
    input [3:0] alu_code,
    input alu_src,
    input memRead,
    input memWrite,
    input [15:0] MDR,

    input [1:0] forwardA,
    input [1:0] forwardB,

    input [15:0] rs1_val,
    input [15:0] rs2_val,
    
    input [15:0] base_address,

    input [15:0] imm_val,

    input [15:0] ex_result_val,

    input [15:0] wb_data,

    output reg [15:0] y,

    // status reg
    output reg ov_flag,
    output reg equal_flag,
    output reg less_than_flag,
    output reg greater_than_flag
);

reg [15:0] a;
reg [15:0] b;
wire [8:0] immediate = imm_val[8:0];

always @(*) begin
    case(forwardA)
        2'b00: a = rs1_val;
        2'b01: a = ex_result_val;
        2'b10: a = wb_data;
        2'b11: a = MDR;
        default: a = rs1_val;
    endcase

    case(forwardB)
        2'b00: b = rs2_val;
        2'b01: b = ex_result_val;
        2'b10: b = wb_data;
        2'b11: b = MDR;
        default: b = rs2_val;
    endcase
end

always @(*)
begin

    y = 16'd0;
    ov_flag = 1'b0;
    equal_flag = 1'b0;
    less_than_flag = 1'b0;
    greater_than_flag = 1'b0;
    
    case(alu_code)
    
    4'd0:
    begin
        if (alu_src)
        begin
            if (immediate[8])
                {ov_flag, y} = ((memRead || memWrite) ? b : a) - {8'd0, immediate[7:0]};
            else
                {ov_flag, y} = ((memRead || memWrite) ? b : a) + {8'd0, immediate[7:0]};
        end
        else
        begin
            {ov_flag, y} = a + b;
        end
    end
    4'd1: {ov_flag , y} = a - b;
    4'd2: 
        begin
        if (alu_src)
        begin
            y = a * {8'd0, immediate[7:0]};
        end
        else
        begin
             y = a * b;
        end
    end
    4'd3: y = a & b;
    4'd4: y = a | b;
    4'd5: y = a ^ b;
    4'd6: y = ~a;
    4'd7: 
    begin
        if (immediate[8])
            y = a >> immediate[3:0];
        else
            y = a << immediate[3:0];
    end
    4'd8:
    begin
        if(a < b)
            less_than_flag = 1'b1;

        else if(a > b)
            greater_than_flag = 1'b1;

        else
            equal_flag = 1'b1;
    end

    default: y = 16'd0;
    
    endcase

end


endmodule
