
# SWYNEX – Write Verilog

## Project Description
Implementation of a Digital Controller using Verilog HDL.

## Logic
Y = (~reset) & enable & input_a & input_b

## Tools Used
- Visual Studio Code
- Icarus Verilog
- Verilog HDL

## Project Files
- digital_controller.v – Verilog design
- testbench.v – Simulation testbench
- practice-data.csv – Input test dataset
- data-dictionary.csv – Dataset field descriptions
- output/validation-results.csv – Validation results
- output/simulation-evidence.png – Simulation screenshot

## Simulation Results
A total of 16 test cases (T01–T16) were simulated successfully.

- Total test cases: 16
- Passed: 16
- Failed: 0

All observed outputs matched the expected outputs.

## Compilation
The Verilog design and testbench were compiled using Icarus Verilog.

## Conclusion
The digital controller was successfully implemented and simulated. All 16 test cases passed validation.

---

# Task 3 – Simulate Testbench

## Objective
To simulate the testbench with normal, missing, and unknown input conditions and compare expected and observed outputs.

## Validation Cases

| Test ID | Test Case | Expected | Observed | Result |
|---|---|---|---|---|
| V01 | Normal Input | 1 | 1 | PASS |
| V02 | Missing Input (Z) | X | X | PASS |
| V03 | Constraint Violation (X) | X | X | PASS |

## Simulation Tool
- Icarus Verilog
- Visual Studio Code

## Simulation Observation
- Normal input produced output 1.
- Undriven (Z) input produced unknown output (X).
- Unknown (X) input produced unknown output (X).

## Evidence
- output/task3-simulation-evidence.png
- task3-validation-results.csv

## Conclusion
The testbench was successfully simulated for normal and additional input conditions. The observed outputs were compared with the expected simulation results.

---

# Task 4 – Document Timing and Results

## Objective
To document simulation timing, waveform observations and validation results of the digital controller.

## Timing Assumptions
- Timescale: 1ns/1ps
- Each simulation delay (#10) represents 10 ns.
- Total simulation duration: 190 ns.
- The controller is combinational and does not use a clock.
- Physical propagation delay is not modelled.
- No physical timing signoff was performed.

## Validation Results

| Test ID | Test Case | Expected | Observed | Result |
|---|---|---|---|---|
| T01 | Normal Input | 1 | 1 | PASS |
| T02 | Missing Input (Z) | X | X | PASS |
| T03 | Constraint Violation (X) | X | X | PASS |

## Tools Used
- Icarus Verilog
- GTKWave
- Visual Studio Code

## Output Files
- task4-output/task4-practice-data.csv
- task4-output/task4-data-dictionary.csv
- task4-output/task4-validation-results.csv
- task4-output/task4-waveform.vcd
- task4-output/task4-waveform-evidence.png
- task4-output/simulation-report.md

## Simulation Observation
The waveform was generated and viewed using GTKWave. The output became HIGH for the valid normal input condition. Unknown input conditions produced X in the simulation.

## Limitations
- Synthetic practice data was used.
- No physical hardware testing was performed.
- Physical timing signoff was not performed.

## Conclusion
The digital controller simulation was completed successfully. Three validation cases were tested, and the timing assumptions and waveform observations were documented.