module alu_uvm_tb;
timeunit 1ns;
timeprecision 1ps;

    import uvm_pkg::*;

    // ALU interface
    alu_if alu_vif();

    // Instantiate the ALU DUT
    alu_4bit dut (
        .A    (alu_vif.A),
        .B    (alu_vif.B),
        .sel  (alu_vif.sel),
        .cin  (alu_vif.cin),
        .out  (alu_vif.out),
        .cout (alu_vif.cout),
        .zero (alu_vif.zero)
    );

    // Generate 100 MHz clock (10 ns period)
    initial begin
        alu_vif.clk = 0;
        forever #5 alu_vif.clk = ~alu_vif.clk;
    end

    // Initialize inputs
    initial begin
        alu_vif.A = 0;
        alu_vif.B = 0;
        alu_vif.sel = 0;
        alu_vif.cin = 0;
    end

    // Configure virtual interface and start UVM
    initial begin
        uvm_config_db #(virtual alu_if)::set(
            null, "*", "vif", alu_vif
        );

        run_test("alu_test");
    end

endmodule