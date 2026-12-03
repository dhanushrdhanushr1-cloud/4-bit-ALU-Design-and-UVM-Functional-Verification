
import uvm_pkg::*;
`include "uvm_macros.svh"

class alu_sequence extends uvm_sequence #(alu_transaction);

    `uvm_object_utils(alu_sequence)

    function new(string name = "alu_sequence");
        super.new(name);
    endfunction

    task body();

        alu_transaction tr;

        // Coverage-driven directed testing
        for (int sel = 0; sel < 16; sel++) begin

            for (int a_cat = 0; a_cat < 3; a_cat++) begin

                for (int b_cat = 0; b_cat < 3; b_cat++) begin

                    for (int c = 0; c < 2; c++) begin

                        tr = alu_transaction::type_id::create("tr");

                        start_item(tr);

                        tr.sel = sel;

                        // Operand A categories
                        case (a_cat)
                            0: tr.A = 0;
                            1: tr.A = 15;
                            2: tr.A = 7;
                        endcase

                        // Operand B categories
                        case (b_cat)
                            0: tr.B = 0;
                            1: tr.B = 15;
                            2: tr.B = 7;
                        endcase

                        tr.cin = c;

                        finish_item(tr);

                    end

                end

            end

        end

        // Additional random testing
        repeat (100) begin

            tr = alu_transaction::type_id::create("tr");

            start_item(tr);

            if (!tr.randomize())
                `uvm_error("SEQ", "Randomization failed")

            finish_item(tr);

        end

    endtask

endclass

