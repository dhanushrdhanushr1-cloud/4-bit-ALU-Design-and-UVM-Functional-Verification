# 4-bit-ALU-Design-and-UVM-Functional-Verification
4-bit ALU design and UVM-based functional verification using SystemVerilog and QuestaSim.
Project Overview

This project implements a 4-bit Arithmetic Logic Unit (ALU) using Verilog HDL and verifies its functionality using the Universal Verification Methodology (UVM).

The verification environment is developed using SystemVerilog and simulated using QuestaSim 10.7c. The project focuses on transaction-based verification, automated checking, and functional coverage analysis.

Objectives

Design a 4-bit ALU using Verilog HDL.

Develop a reusable UVM-based verification environment.

Generate and apply test transactions using sequences.

Verify ALU functionality using a scoreboard.

Measure functional coverage of ALU operations.


Verification Architecture

The UVM testbench consists of:

Transaction

Sequence

Sequencer

Driver

Monitor

Agent

Scoreboard

Functional Coverage

Environment

Test

Tools and Technologies

Verilog HDL

SystemVerilog

Universal Verification Methodology (UVM 1.2)

QuestaSim 10.7c

Windows OS

Verification Methodology

Generate ALU input transactions.

Send transactions through the UVM sequencer.

Drive inputs to the DUT using the driver.

Monitor the DUT inputs and outputs.

Compare actual and expected results using the scoreboard.

Collect functional coverage.

Generate the final coverage report.

Verification Results

Parameter

Result

RTL Compilation

Successful

UVM Compilation

Successful

UVM Simulation

Completed

Functional Coverage

100%

Scoreboard

See simulation log

Project Outputs

RTL source code

UVM verification environment

Simulation scripts

Main simulation waveform

Functional coverage report



Future Enhancements

Add constrained-random verification.

Implement assertion-based verification.

Improve functional coverage using cross coverage.

Add additional corner-case scenarios.

Extend the verification environment for parameterized ALU designs.

Author

M.Tech – VLSI Design and Embedded Systems

Project Type

ASIC Design Verification | UVM | SystemVerilog | Functional Coverage
