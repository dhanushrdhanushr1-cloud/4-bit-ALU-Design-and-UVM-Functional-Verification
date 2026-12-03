import uvm_pkg::*;
`include "uvm_macros.svh"

class alu_driver extends uvm_driver #(alu_transaction);

    `uvm_component_utils(alu_driver)

    virtual alu_if vif;

    function new(string name = "alu_driver",
                 uvm_component parent = null);
        super.new(name, parent);
    endfunction

    function void build_phase(uvm_phase phase);
        super.build_phase(phase);

        if (!uvm_config_db #(virtual alu_if)::get(
            this, "", "vif", vif))
            `uvm_fatal("DRV", "Virtual interface not found")
    endfunction

    task run_phase(uvm_phase phase);

        alu_transaction tr;

        forever begin

            seq_item_port.get_next_item(tr);

            @(negedge vif.clk);

            vif.A   = tr.A;
            vif.B   = tr.B;
            vif.sel = tr.sel;
            vif.cin = tr.cin;

            @(posedge vif.clk);

            seq_item_port.item_done();

        end

    endtask

endclass