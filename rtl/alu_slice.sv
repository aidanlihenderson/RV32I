module alu_slice (
    input logic [31:0] a_i,
    input logic [31:0] b_i,
    input logic [1:0] op_i,
    output logic [31:0] y_o
);

    always_comb begin
        case(op_i)
            // sized integer literals - <width>'<base><value>
            2'b00: y_o = a_i + b_i; // 2-bit binary 00
            2'b01: y_o = a_i - b_i; // 2-bit binary 01
            2'b10: y_o = a_i ^ b_i; // 2-bit binary 10
            default: y_o = 32'b0;   // 32-bit binary 0
        endcase
    end

endmodule
