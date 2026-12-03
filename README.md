
# 4-Bit ALU Design and UVM Functional Verification

<p align="center">
  <b>RTL Design | SystemVerilog | UVM | Functional Verification</b>
</p>

<p align="center">
  <img src="https://img.shields.io/badge/Language-Verilog%20%7C%20SystemVerilog-blue">
  <img src="https://img.shields.io/badge/Verification-UVM%201.2-green">
  <img src="https://img.shields.io/badge/Simulator-QuestaSim-orange">
  <img src="https://img.shields.io/badge/Functional%20Coverage-100%25-brightgreen">
</p>

---

## 1. Project Overview

This project focuses on the design and functional verification of a 4-bit Arithmetic Logic Unit (ALU) using Verilog HDL and Universal Verification Methodology (UVM).

The ALU performs arithmetic and logical operations based on the selected opcode. A SystemVerilog-based UVM verification environment is developed to verify the functionality of the design.

The verification environment includes transaction generation, sequencing, driving, monitoring, scoreboard-based checking, and functional coverage collection.

The complete simulation and verification process is carried out using QuestaSim 10.7c.

## 2. Project Objectives

- Design a 4-bit Arithmetic Logic Unit using Verilog HDL.
- Develop a reusable UVM-based verification environment.
- Generate test transactions using SystemVerilog sequences.
- Verify DUT functionality using a scoreboard.
- Monitor input and output transactions.
- Measure functional coverage of ALU operations.
- Analyze simulation waveforms and verification results.

## 3. ALU Architecture

The 4-bit ALU accepts two 4-bit operands and an operation-select signal. Depending on the opcode, it performs the corresponding arithmetic or logical operation.


### Inputs and Outputs

| Signal | Width | Description |
|---|---|---|
| A | 4-bit | First input operand |
| B | 4-bit | Second input operand |
| Opcode | As defined in RTL | Operation selection |
| Result | As defined in RTL | ALU output |
| Carry | 1-bit | Carry flag, if implemented |
| Zero | 1-bit | Zero flag, if implemented |

## 4. Supported ALU Operations

Update the opcode mapping below according to your actual RTL implementation.

| Opcode | Operation | Description |
|---|---|---|
| 000 | ADD | Addition |
| 001 | SUB | Subtraction |
| 010 | AND | Bitwise AND |
| 011 | OR | Bitwise OR |
| 100 | XOR | Bitwise XOR |
| 101 | NOT | Bitwise NOT |
| 110 | Shift Left | Logical left shift |
| 111 | Shift Right | Logical right shift |

## 5. UVM Verification Architecture

The verification environment follows a modular UVM architecture.

### UVM Components

| Component | Function |
|---|---|
| Transaction | Defines input stimulus and transaction data |
| Sequence | Generates ALU test transactions |
| Sequencer | Controls transaction flow |
| Driver | Drives transactions to the DUT |
| Monitor | Observes DUT inputs and outputs |
| Agent | Groups sequencer, driver and monitor |
| Scoreboard | Compares expected and actual results |
| Coverage | Collects functional coverage |
| Environment | Integrates verification components |
| Test | Configures and executes verification |


## 6. Verification Methodology

The project follows a transaction-based verification approach.

1. The UVM test starts the verification environment.
2. The sequence generates ALU transactions.
3. The sequencer provides transactions to the driver.
4. The driver applies inputs to the DUT.
5. The ALU processes the selected operation.
6. The monitor captures input and output transactions.
7. The scoreboard compares actual outputs with expected results.
8. The coverage component records functional coverage.
9. The simulation completes after the test finishes.

### Verification Flowchart
<img width="865" height="866" alt="image" src="https://github.com/user-attachments/assets/8c73d6a6-cc96-4654-95f7-e4b38683a5d1" />


## 7. Tools and Technologies

| Tool / Technology | Purpose |
|---|---|
| Verilog HDL | RTL design |
| SystemVerilog | Verification development |
| UVM 1.2 | Verification methodology |
| QuestaSim 10.7c | Compilation and simulation |
| Windows | Development environment |

## 8. Repository Structure

```text
ALU_UVM_Functional_Verification/
│
├── RTL/
│   └── alu_4bit.v
│
├── testbench/
│   ├── alu_interface.sv
│   └── alu_uvm_tb.sv
│
├── uvm/
│   ├── alu_transaction.sv
│   ├── alu_sequence.sv
│   ├── alu_sequencer.sv
│   ├── alu_driver.sv
│   ├── alu_monitor.sv
│   ├── alu_scoreboard.sv
│   ├── alu_coverage.sv
│   ├── alu_agent.sv
│   ├── alu_env.sv
│   └── alu_test.sv
│
├── simulation/
│   ├── compile.do
│   ├── simulate.do
│   └── waveform.do
│
├── waveforms/
│   └── ALU_Main_Waveform.png
│
├── coverage/
│   ├── coverage_summary.png
│   └── alu_coverage.ucdb
│
├── documentation/
│   ├── ALU_UVM_Verification_Report.pdf
│   ├── Block_Diagram.png
│   ├── UVM_Architecture.png
│   └── Flowchart.png
│
├── results/
│   ├── simulation_log.txt
│   └── verification_summary.txt
│
├── README.md
├── .gitignore
└── LICENSE
```

## 9. Simulation and Compilation

### Step 1: Open QuestaSim

Navigate to the project directory.

```tcl
cd E:/UVM_verification/ALU_Verification
```

### Step 2: Compile RTL

```tcl
vlog alu_4bit.v
```

### Step 3: Compile UVM Files

```tcl
vlog -mfcu -L uvm -work work +incdir+E:/QuestaSim/verilog_src/uvm-1.2/src alu_transaction.sv alu_sequence.sv alu_sequencer.sv alu_driver.sv alu_monitor.sv alu_scoreboard.sv alu_coverage.sv alu_agent.sv alu_env.sv alu_test.sv alu_uvm_tb.sv
```

### Step 4: Load Simulation

```tcl
vsim -suppress 3009 -voptargs=+acc -L uvm work.alu_uvm_tb
```

### Step 5: Run Simulation

```tcl
run -all
```

### Step 6: Save Functional Coverage

```tcl
coverage save alu_coverage.ucdb
```

### Step 7: Generate HTML Coverage Report

```tcl
vcover report -html -cvg -htmldir alu_coverage_report alu_coverage.ucdb
```

## 10. Simulation Results

### Main Simulation Waveform

<img width="836" height="348" alt="image" src="https://github.com/user-attachments/assets/a2c72518-1018-4cc7-a4a2-c73fc74145b4" />


### UVM Simulation Output
<img width="930" height="266" alt="image" src="https://github.com/user-attachments/assets/42eea506-a7b4-491b-be6b-5f37a28de537" />


### Functional Coverage Report

<img width="905" height="437" alt="image" src="https://github.com/user-attachments/assets/519e34eb-4db2-48b1-94fd-40cf17c74a7d" />

## 11. Verification Summary

| Verification Parameter | Status |
|---|---|
| RTL Compilation | Successful |
| UVM Compilation | Successful |
| UVM Simulation | Completed |
| Scoreboard Checking | Refer to simulation log |
| Functional Coverage | 100% |

**Functional Coverage Achieved: 100%**

The functional coverage result indicates that all coverage goals defined in the implemented coverage model were achieved. It does not independently establish complete design correctness.

## 12. Future Enhancements

- Implement constrained-random verification.
- Add SystemVerilog Assertions (SVA).
- Introduce cross coverage for operands and opcodes.
- Improve corner-case verification.
- Add RTL code coverage analysis.
- Develop automated regression testing.
- Extend the design to a parameterized ALU.

## 13. Key Learning Outcomes

- RTL design using Verilog HDL.
- SystemVerilog-based verification.
- UVM testbench architecture and components.
- Transaction-based verification.
- Scoreboard-based functional checking.
- Functional coverage analysis.
- Simulation debugging using QuestaSim.

## 14. Author

**M.Tech – VLSI Design and Embedded Systems**

**Project Domain:** ASIC Design Verification

**Technologies:** Verilog | SystemVerilog | UVM | QuestaSim

---

<p align="center">
  <b>End of Project Documentation</b>
</p>
