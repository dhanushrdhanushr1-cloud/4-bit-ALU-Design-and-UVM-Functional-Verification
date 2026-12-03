`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 01.12.2026 22:37:28
// Design Name: 
// Module Name: alu_tb
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


module alu_tb;

reg [3:0] A, B;
reg [3:0] sel;
reg cin;

wire [3:0] out;
wire cout;
wire zero;

integer pass_count;
integer fail_count;

// Instantiate the ALU
alu_4bit uut (
    .A(A),
    .B(B),
    .sel(sel),
    .cin(cin),
    .out(out),
    .cout(cout),
    .zero(zero)
);

// Task to check ALU output
task check_result;
    input [3:0] expected_out;
    input expected_cout;
    input [4:0] test_number;

    begin
        #10;

        if (out === expected_out &&
            cout === expected_cout &&
            zero === (expected_out == 4'b0000)) begin

            $display("PASS: Test %0d | SEL=%b | OUT=%b | COUT=%b | ZERO=%b",
                     test_number, sel, out, cout, zero);
            pass_count = pass_count + 1;

        end
        else begin

            $display("FAIL: Test %0d | SEL=%b | Expected OUT=%b COUT=%b | Actual OUT=%b COUT=%b",
                     test_number, sel, expected_out,
                     expected_cout, out, cout);
            fail_count = fail_count + 1;

        end
    end
endtask

initial begin

    pass_count = 0;
    fail_count = 0;

    $display("--------------------------------------");
    $display("     4-BIT ALU VERIFICATION START");
    $display("--------------------------------------");

    A = 4'd12;
    B = 4'd10;
    cin = 0;

    // Test 1: AND
    sel = 4'b0000;
    check_result(4'b1000, 0, 1);

    // Test 2: OR
    sel = 4'b0001;
    check_result(4'b1110, 0, 2);

    // Test 3: XOR
    sel = 4'b0010;
    check_result(4'b0110, 0, 3);

    // Test 4: NOT A
    sel = 4'b0011;
    check_result(4'b0011, 0, 4);

    // Test 5: ADD
    A = 4'd9;
    B = 4'd7;
    cin = 0;
    sel = 4'b0100;
    check_result(4'b0000, 1, 5);

    // Test 6: SUB
    A = 4'd9;
    B = 4'd4;
    cin = 0;
    sel = 4'b0101;
    check_result(4'b0101, 0, 6);

    // Test 7: Shift Left
    A = 4'b0011;
    sel = 4'b0110;
    check_result(4'b0110, 0, 7);

    // Test 8: Shift Right
    A = 4'b1000;
    sel = 4'b0111;
    check_result(4'b0100, 0, 8);

    // Test 9: Increment
    A = 4'd5;
    sel = 4'b1000;
    check_result(4'd6, 0, 9);

    // Test 10: Decrement
    A = 4'd5;
    sel = 4'b1001;
    check_result(4'd4, 0, 10);

    // Test 11: Set Less Than
    A = 4'd3;
    B = 4'd7;
    sel = 4'b1010;
    check_result(4'b0001, 0, 11);

    // Test 12: AND NOT B
    A = 4'b1100;
    B = 4'b1010;
    sel = 4'b1011;
    check_result(4'b0100, 0, 12);

    // Test 13: OR NOT B
    A = 4'b1100;
    B = 4'b1010;
    sel = 4'b1100;
    check_result(4'b1101, 0, 13);

    // Test 14: NOR
    A = 4'b1100;
    B = 4'b1010;
    sel = 4'b1101;
    check_result(4'b0001, 0, 14);

    // Test 15: NAND
    A = 4'b1100;
    B = 4'b1010;
    sel = 4'b1110;
    check_result(4'b0111, 0, 15);

    // Test 16: XNOR
    A = 4'b1100;
    B = 4'b1010;
    sel = 4'b1111;
    check_result(4'b1001, 0, 16);

    // Final summary
    $display("--------------------------------------");
    $display("       VERIFICATION SUMMARY");
    $display("--------------------------------------");
    $display("Total Tests : 16");
    $display("PASS        : %0d", pass_count);
    $display("FAIL        : %0d", fail_count);

    if (fail_count == 0)
        $display("RESULT: ALL TESTS PASSED");
    else
        $display("RESULT: VERIFICATION FAILED");

    $display("--------------------------------------");

    $finish;

end

endmodule

