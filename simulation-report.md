
# SWYNEX – Document Timing and Results

## 1. Project Overview

This project documents the simulation timing and validation results of a digital controller using Verilog HDL.

The controller output logic is:

Y = (~reset) & enable & input_a & input_b

The reset signal has the highest priority.

## 2. Tools Used

- Visual Studio Code
- Icarus Verilog
- GTKWave
- Verilog HDL

## 3. Input Data

The simulation uses synthetic practice data.

Input fields:
- case_id
- reset
- enable
- input_a
- input_b
- expected_output

The original practice data and data dictionary are preserved. Working copies are stored in the task4-output folder.

## 4. Simulation Setup

The Verilog testbench was compiled using Icarus Verilog.

The simulation was executed successfully, and a VCD waveform file was generated.

Waveform file: task4-waveform.vcd

## 5. Timing Assumptions

- Timescale used: 1ns/1ps.
- Each #10 delay represents 10 ns.
- The simulation runs for 190 ns.
- The controller is combinational and does not use a clock.
- No physical propagation delay is modelled.
- Timing results are based only on simulation.

## 6. Validation Results

| Test ID | Test Case | Expected | Observed | Result |
|---|---|---|---|---|
| T01 | Normal input | 1 | 1 | PASS |
| T02 | Undriven input (Z) | X | X | PASS |
| T03 | Unknown input (X) | X | X | PASS |

## 7. Waveform Observation

The waveform was viewed using GTKWave.

The output becomes HIGH when reset is LOW and all other inputs are HIGH.

When reset is HIGH, the output remains LOW.

For undriven and unknown input conditions, the output becomes X in the Verilog simulation.

## 8. Limitations

- Only synthetic practice data was used.
- Physical hardware testing was not performed.
- Real propagation delay was not measured.
- No physical timing signoff was performed.
- The results represent simulation behaviour only.

## 9. Conclusion

The digital controller simulation was completed successfully.

All three validation cases produced the expected simulation results. The waveform was generated and inspected using GTKWave.

The timing assumptions, validation results and simulation limitations were documented.
