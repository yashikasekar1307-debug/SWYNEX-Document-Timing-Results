
`timescale 1ns/1ps

module testbench;

reg reset, enable, input_a, input_b;
wire output_y;

digital_controller dut (
    .reset(reset),
    .enable(enable),
    .input_a(input_a),
    .input_b(input_b),
    .output_y(output_y)
);

initial begin

    // Generate waveform file
    $dumpfile("task4-waveform.vcd");
    $dumpvars(0, testbench);

    $monitor("Time=%0t ns | reset=%b enable=%b input_a=%b input_b=%b output_y=%b",
             $time, reset, enable, input_a, input_b, output_y);

    // Original 16 practice dataset test cases

    reset=0; enable=0; input_a=0; input_b=0; #10;
    reset=0; enable=0; input_a=0; input_b=1; #10;
    reset=0; enable=0; input_a=1; input_b=0; #10;
    reset=0; enable=0; input_a=1; input_b=1; #10;

    reset=0; enable=1; input_a=0; input_b=0; #10;
    reset=0; enable=1; input_a=0; input_b=1; #10;
    reset=0; enable=1; input_a=1; input_b=0; #10;
    reset=0; enable=1; input_a=1; input_b=1; #10;

    reset=1; enable=0; input_a=0; input_b=0; #10;
    reset=1; enable=0; input_a=0; input_b=1; #10;
    reset=1; enable=0; input_a=1; input_b=0; #10;
    reset=1; enable=0; input_a=1; input_b=1; #10;

    reset=1; enable=1; input_a=0; input_b=0; #10;
    reset=1; enable=1; input_a=0; input_b=1; #10;
    reset=1; enable=1; input_a=1; input_b=0; #10;
    reset=1; enable=1; input_a=1; input_b=1; #10;

    // Task 3 validation cases

    // V01 - Normal input
    $display("V01 - Normal Input");
    reset=0; enable=1; input_a=1; input_b=1; #10;

    // V02 - Missing / undriven input
    $display("V02 - Missing Input (Z)");
    reset=0; enable=1; input_a=1'bz; input_b=1; #10;

    // V03 - Unknown input
    $display("V03 - Constraint Violation (X)");
    reset=0; enable=1; input_a=1'bx; input_b=1; #10;

    $finish;

end

endmodule
