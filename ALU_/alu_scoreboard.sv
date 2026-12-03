import uvm_pkg::*;
`include "uvm_macros.svh"

class alu_scoreboard extends uvm_scoreboard;

    `uvm_component_utils(alu_scoreboard)

    uvm_analysis_imp #(alu_transaction, alu_scoreboard) analysis_export;

    int pass_count = 0;
    int fail_count = 0;

    function new(string name = "alu_scoreboard",
                 uvm_component parent = null);
        super.new(name, parent);
        analysis_export = new("analysis_export", this);
    endfunction

    function void write(alu_transaction tr);

        logic [4:0] temp;
        logic [3:0] exp_out;
        logic exp_cout;
        logic exp_zero;

        temp = 0;
        exp_out = 0;
        exp_cout = 0;

        case (tr.sel)

            4'h0: exp_out = tr.A & tr.B;
            4'h1: exp_out = tr.A | tr.B;
            4'h2: exp_out = tr.A ^ tr.B;
            4'h3: exp_out = ~tr.A;

            4'h4: begin
                temp = {1'b0, tr.A} + {1'b0, tr.B} + tr.cin;
                exp_out = temp[3:0];
                exp_cout = temp[4];
            end

            4'h5: begin
            temp = {1'b0, tr.A} - {1'b0, tr.B} - tr.cin;
            exp_out = temp[3:0];
            exp_cout = temp[4];
            end

            4'h6: exp_out = tr.A << 1;
            4'h7: exp_out = tr.A >> 1;

            4'h8: exp_out = tr.A + 1'b1;
            4'h9: exp_out = tr.A - 1'b1;

            4'hA: exp_out = (tr.A < tr.B) ? 4'h1 : 4'h0;

            4'hB: exp_out = tr.A & ~tr.B;
            4'hC: exp_out = tr.A | ~tr.B;
            4'hD: exp_out = ~(tr.A | tr.B);
            4'hE: exp_out = ~(tr.A & tr.B);
            4'hF: exp_out = ~(tr.A ^ tr.B);

        endcase

        exp_zero = (exp_out == 0);

        if ((tr.expected_out === exp_out) &&
            (tr.expected_cout === exp_cout) &&
            (tr.expected_zero === exp_zero)) begin

            pass_count++;

            `uvm_info("SCOREBOARD",
                $sformatf("PASS: A=%h B=%h SEL=%h OUT=%h",
                tr.A, tr.B, tr.sel, tr.expected_out),
                UVM_MEDIUM)

        end
        else begin

            fail_count++;

            `uvm_error("SCOREBOARD",
                $sformatf("FAIL: A=%h B=%h SEL=%h ACTUAL=%h EXPECTED=%h",
                tr.A, tr.B, tr.sel, tr.expected_out, exp_out))

        end

    endfunction

    function void report_phase(uvm_phase phase);

        `uvm_info("RESULT",
            $sformatf("PASS COUNT = %0d | FAIL COUNT = %0d",
            pass_count, fail_count),
            UVM_NONE)

    endfunction

endclass