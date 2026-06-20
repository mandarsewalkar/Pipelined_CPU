`timescale 1ns/1ns

module top_tb;

reg clk;
reg rst;

reg programming_mode;
reg [15:0] load_add;
reg [23:0] instr_load;

integer errors;

top dut(
    .clk(clk),
    .rst(rst),
    .programming_mode(programming_mode),
    .load_add(load_add),
    .instr_load(instr_load)
);

always #5 clk = ~clk;

initial begin

    clk = 0;
    rst = 1;
    errors = 0;

    programming_mode = 1;
    load_add = 0;
    instr_load = 0;

    #20;
    rst = 0;

    //--------------------------------------------------
    // R4 = 10 (memory value)
    //--------------------------------------------------
    load_add   = 16'd1;
    instr_load = {5'b00010,5'd4,5'd0,9'd10}; // ADDI R2,R0,#15
    #10;

    //--------------------------------------------------
    // R2 = 15 (memory address)
    //--------------------------------------------------
    load_add   = 16'd2;
    instr_load = {5'b00010,5'd2,5'd0,9'd15}; // ADDI R2,R0,#15
    #10;

    //--------------------------------------------------
    // STORE R4,[R2]
    //--------------------------------------------------
    load_add   = 16'd3;
    instr_load = {5'b01100,5'd4,5'd2,9'd0};
    #10;

    //--------------------------------------------------
    // LOAD R1,[R2]
    //--------------------------------------------------
    load_add   = 16'd4;
    instr_load = {5'b01011,5'd1,5'd2,9'd0}; // LOAD R1,[R2+0]
    #10;

    //--------------------------------------------------
    // Unrelated instruction
    //--------------------------------------------------
    load_add   = 16'd5;
    instr_load = {5'b00010,5'd5,5'd0,9'd123}; // ADDI R5,R0,#123
    #10;

    //--------------------------------------------------
    // STORE R1,[R2]
    //--------------------------------------------------
    load_add   = 16'd6;
    instr_load = {5'b01100,5'd1,5'd2,9'd0};
    #10;

    //--------------------------------------------------
    // LOAD R3,[R2]
    //--------------------------------------------------
    load_add   = 16'd7;
    instr_load = {5'b01011,5'd3,5'd2,9'd0}; // LOAD R3,[R2+0]
    #10;

    //-----------------------------------------
    // START EXECUTION
    //-----------------------------------------
    programming_mode = 0;

    #500;

    //-----------------------------------------
    // CHECK RESULTS
    //-----------------------------------------

    if(dut.regfile.mem[1] !== 10) begin
        $display("FAIL: R1 expected 10 got %0d",
                 dut.regfile.mem[1]);
        errors = errors + 1;
    end

    if(dut.regfile.mem[2] !== 10) begin
        $display("FAIL: R2 expected 10 got %0d",
                 dut.regfile.mem[2]);
        errors = errors + 1;
    end

    //-----------------------------------------
    // BEQ flush verification
    //-----------------------------------------

    if(dut.regfile.mem[3] !== 0) begin
        $display("FAIL: R3 should be flushed");
        errors = errors + 1;
    end

    if(dut.regfile.mem[4] !== 0) begin
        $display("FAIL: R4 should be flushed");
        errors = errors + 1;
    end

    if(dut.regfile.mem[5] !== 0) begin
        $display("FAIL: R5 should be flushed");
        errors = errors + 1;
    end

    //-----------------------------------------
    // Branch target reached
    //-----------------------------------------

    if(dut.regfile.mem[6] !== 55) begin
        $display("FAIL: R6 expected 55 got %0d",
                 dut.regfile.mem[6]);
        errors = errors + 1;
    end

    //-----------------------------------------
    // JMP verification
    //-----------------------------------------

    if(dut.regfile.mem[7] !== 0) begin
        $display("FAIL: R7 should be skipped by JMP");
        errors = errors + 1;
    end

    if(dut.regfile.mem[8] !== 0) begin
        $display("FAIL: R8 should be skipped by JMP");
        errors = errors + 1;
    end

    //-----------------------------------------
    // Jump target reached
    //-----------------------------------------

    if(dut.regfile.mem[9] !== 99) begin
        $display("FAIL: R9 expected 99 got %0d",
                 dut.regfile.mem[9]);
        errors = errors + 1;
    end

    //-----------------------------------------
    // FINAL RESULT
    //-----------------------------------------

    if(errors == 0)
    begin
        $display("");
        $display("==================================");
        $display("========= TEST PASSED ==========");
        $display("==================================");
    end
    else
    begin
        $display("");
        $display("==================================");
        $display("========= TEST FAILED ==========");
        $display("Errors = %0d", errors);
        $display("==================================");
        $fatal;
    end

    $finish;

end

endmodule