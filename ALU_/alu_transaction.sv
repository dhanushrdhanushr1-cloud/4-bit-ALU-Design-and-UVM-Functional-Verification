
import uvm_pkg::*;
`include "uvm_macros.svh"

class alu_transaction extends uvm_sequence_item;

    // Random ALU inputs
    rand bit [3:0] A;
    rand bit [3:0] B;
    rand bit [3:0] sel;
    rand bit cin;

    // Expected outputs
    bit [3:0] expected_out;
    bit expected_cout;
    bit expected_zero;

    // Register transaction with UVM
    `uvm_object_utils(alu_transaction)

    // Constructor
    function new(string name = "alu_transaction");
        super.new(name);
    endfunction

endclass

