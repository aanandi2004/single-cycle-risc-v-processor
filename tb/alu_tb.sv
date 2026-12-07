
module tb_alu;

    logic [31:0] a, b;
    logic [5:0] sel;

    logic [31:0] alu_out;
    logic carry, borrow, overflow, zero, negative;

    // DUT
    alu uut (
        .a(a),
        .b(b),
        .sel(sel),
        .alu_out(alu_out),
        .carry(carry),
        .borrow(borrow),
        .overflow(overflow),
        .zero(zero),
        .negative(negative)
    );

    initial begin

        $dumpfile("alu.vcd");
        $dumpvars(0, tb_alu);

        $monitor("Time=%0t | SEL=%0b | A=%0b | B=%0b | ALU_OUT=%0b | Carry=%0b | Borrow=%0b | Overflow=%0b | Zero=%0b | Negative=%0b",
                 $time, sel, a, b, alu_out, carry, borrow, overflow, zero, negative);

        // Initial values
        a = 32'd10;
        b = 32'd2;

        // 1. ADD
        sel = 6'b000000; #10;

        // 2. SUB
        sel = 6'b000001; #10;

        // 3. XOR
        sel = 6'b000011; #10;

        // 4. AND
        sel = 6'b000100; #10;

        // 5. OR
        sel = 6'b000101; #10;

        // 6. SLL
        sel = 6'b000110; #10;

        // 7. SRL
        sel = 6'b000111; #10;

        // 8. SRA
        sel = 6'b001000; #10;

        // 9. SLTU
        a = 32'd10;
        b = 32'd20;
        sel = 6'b001001; #10;

        // 10. SLT
        a = -32'd10;
        b = 32'd5;
        sel = 6'b001010; #10;

        // Zero flag test
        a = 32'd10;
        b = 32'd10;
        sel = 6'b000001; #10;

        $finish;

    end

endmodule
