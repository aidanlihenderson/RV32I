module tb_smoke;

    // Signals connected to the DUT
    logic a;
    logic b;
    logic y;

    // Number of failed test cases
    int unsigned failures = 0;

    // Instantiate the design under test
    smoke dut (
        .a_i(a),
        .b_i(b),
        .y_o(y)
    );

    // Reusable task for testing an input combination
    task automatic check(input logic x1, input logic x2);

        // Apply input stimulus
        a = x1;
        b = x2;

        // Allow combinational logic to settle
        #1;

        // Independently verify the expected output
        if (y !== (x1 != x2)) begin
            $error("FAIL: a=%b b=%b y=%b",
                   a, b, y);
            failures++;
        end

        // Complete the 10 ns test interval
        #9;

    endtask

    initial begin

        // Configure waveform generation
        $dumpfile("build/smoke.vcd");
        $dumpvars(0, tb_smoke);

        // Exhaustively test all input combinations
        check(1'b0, 1'b0);
        check(1'b0, 1'b1);
        check(1'b1, 1'b0);
        check(1'b1, 1'b1);

        // Report verification results
        if (failures == 0)
            $display("smoke: 4/4 passed");
        else
            $fatal(1, "Verification failed");

        // Terminate the simulation
        $finish;

    end

endmodule
