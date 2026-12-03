import uvm_pkg::*;
`include "uvm_macros.svh"

class alu_monitor extends uvm_monitor;

    `uvm_component_utils(alu_monitor)

    virtual alu_if vif;

    uvm_analysis_port #(alu_transaction) analysis_port;

    function new(string name = "alu_monitor",
                 uvm_component parent = null);
        super.new(name, parent);
        analysis_port = new("analysis_port", this);
    endfunction

    function void build_phase(uvm_phase phase);

        super.build_phase(phase);

        if (!uvm_config_db #(virtual alu_if)::get(
            this, "", "vif", vif))
            `uvm_fatal("MON", "Virtual interface not found")

    endfunction

    task run_phase(uvm_phase phase);

        alu_transaction tr;

        @(negedge vif.clk);

        forever begin

            @(posedge vif.clk);
            #1;

            tr = alu_transaction::type_id::create("tr");

            tr.A = vif.A;
            tr.B = vif.B;
            tr.sel = vif.sel;
            tr.cin = vif.cin;

            tr.expected_out = vif.out;
            tr.expected_cout = vif.cout;
            tr.expected_zero = vif.zero;

            analysis_port.write(tr);

        end

    endtask

endclass