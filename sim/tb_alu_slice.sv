module tb_alu_slice;

    // Testbench signals
    logic [31:0] a_i;
    logic [31:0] b_i;
    logic [1:0] op_i;
    logic [31:0] y_o;

    // DUT
    alu_slice dut (
        .a_i(a_i),
        .b_i(b_i),
        .op_i(op_i),
        .y_o(y_o)
    );

    initial begin
        // Waveform generation
        $dumpfile("build/alu_slice.vcd");
        $dumpvars(0, tb_alu_slice);
        
        // Addition
        a_i = 32'd10; // 32-bit decimal 10
        b_i = 32'd5;  // 32-bit decimal 5
        op_i = 2'b00; // Addition operation
        #1;
        
        assert (y_o == 32'd15)
            else $fatal(1, "Addition failed");

        // Subtraction
        a_i = 32'd15;
        b_i = 32'd5;
        op_i = 2'b01; // Subtraction operation
        #1;

        assert (y_o == 32'd10)
            else $fatal(1, "Subtraction failed");

        // XOR
        a_i = 32'b10101010;
        b_i = 32'b11001100;
        op_i = 2'b10; // XOR operation
        #1;

        assert (y_o == 32'b01100110)
            else $fatal(1, "XOR failed");

        // Arithmetic overflow
        a_i = 32'h7FFFFFFF; // Max positive 32-bit integer
        b_i = 32'd1;
        op_i = 2'b00; // Addition operation
        #1;

        assert (y_o == 32'h80000000)
            else $fatal(1, "Arithmetic overflow failed");

        // Reserved operation
        a_i = 32'd10;
        b_i = 32'd3;
        op_i = 2'b11; // Reserved operation
        #1;

        assert (y_o == 32'd0)
            else $fatal(1, "Reserved operation failed");

        $display("All tests passed!");
        $finish;
    end

endmodule
