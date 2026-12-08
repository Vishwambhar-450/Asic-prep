`timescale 1ns/1ps

module and_gate_tb;
    reg a, b;
    wire y;

    // Connect the module (Device Under Test)
    and_gate dut (
        .a(a),
        .b(b),
        .y(y)
    );

    initial begin
        // Create waveform file for GTKWave
        $dumpfile("wave.vcd");
        $dumpvars(0, and_gate_tb);

        // Print values to the terminal whenever they change
        $display("Time | a b | y");
        $monitor("%4t | %b %b | %b", $time, a, b, y);

        // Apply test cases (wait 10ns between each)
        a = 0; b = 0; #10;
        a = 0; b = 1; #10;
        a = 1; b = 0; #10;
        a = 1; b = 1; #10;

        $finish; // Stop simulation
    end
endmodule