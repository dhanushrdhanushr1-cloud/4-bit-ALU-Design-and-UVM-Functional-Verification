interface alu_if;

    logic clk;

    logic [3:0] A;
    logic [3:0] B;
    logic [3:0] sel;
    logic cin;

    logic [3:0] out;
    logic cout;
    logic zero;

endinterface
