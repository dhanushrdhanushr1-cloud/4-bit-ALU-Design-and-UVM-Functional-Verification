
import uvm_pkg::*;
`include "uvm_macros.svh"

class alu_coverage extends uvm_subscriber #(alu_transaction);

    `uvm_component_utils(alu_coverage)

    bit [3:0] tr_sel;
    bit [3:0] tr_A;
    bit [3:0] tr_B;
    bit tr_cin;

    int unsigned transaction_count = 0;

    covergroup alu_cg;

        // Operation coverage
        SEL_COVER: coverpoint tr_sel {
            bins all_operations[] = {[0:15]};
        }

        // Operand A coverage
        A_COVER: coverpoint tr_A {
            bins zero_value = {0};
            bins max_value  = {15};
            bins others     = {[1:14]};
        }

        // Operand B coverage
        B_COVER: coverpoint tr_B {
            bins zero_value = {0};
            bins max_value  = {15};
            bins others     = {[1:14]};
        }

        // Carry input coverage
        CIN_COVER: coverpoint tr_cin {
            bins cin_zero = {0};
            bins cin_one  = {1};
        }

        // Cross coverage: operation and carry
        SEL_CIN_CROSS: cross SEL_COVER, CIN_COVER;

        // Cross coverage: operation and operands
        SEL_A_CROSS: cross SEL_COVER, A_COVER;
        SEL_B_CROSS: cross SEL_COVER, B_COVER;

    endgroup

    function new(string name = "alu_coverage",
                 uvm_component parent = null);

        super.new(name, parent);
        alu_cg = new();

    endfunction

    function void write(alu_transaction t);

        tr_sel = t.sel;
        tr_A   = t.A;
        tr_B   = t.B;
        tr_cin = t.cin;

        alu_cg.sample();
        transaction_count++;

    endfunction

    function void report_phase(uvm_phase phase);

        `uvm_info("COVERAGE",
            $sformatf("Functional Coverage = %0.2f%%",
                      alu_cg.get_coverage()),
            UVM_NONE)

        `uvm_info("COVERAGE",
            $sformatf("Transactions Sampled = %0d",
                      transaction_count),
            UVM_NONE)

    endfunction

endclass

