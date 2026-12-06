
module alu (
    input  logic [31:0] a,
    input  logic [31:0] b,
    input  logic [5:0]  sel,

    output logic [31:0] alu_out,
    output logic carry,
    output logic borrow,
    output logic overflow,
    output logic zero,
    output logic negative
);

    logic [32:0] temp;
    logic [31:0] sub_result;

    always_comb begin

        alu_out    = 32'b0;
        carry      = 1'b0;
        borrow     = 1'b0;
        overflow   = 1'b0;
        zero       = 1'b0;
        negative   = 1'b0;
        temp       = 33'b0;
        sub_result = 32'b0;

        case (sel)

            // 1.ADD
            6'b000000: begin
                temp = {1'b0, a} + {1'b0, b};
                alu_out = temp[31:0];
                carry = temp[32];

                overflow = (~(a[31] ^ b[31])) &
                           (alu_out[31] ^ a[31]);
            end

            // 2.SUB
            6'b000001: begin
                sub_result = a - b;
                alu_out = sub_result;
                borrow = (a < b);

                overflow = (a[31] ^ b[31]) &
                           (alu_out[31] ^ a[31]);
            end

            // 3.XOR
            6'b000011: begin
                alu_out = a ^ b;
            end

            // 4.AND
            6'b000100: begin
                alu_out = a & b;
            end

            // 5.OR
            6'b000101: begin
                alu_out = a | b;
            end

            // 6.SLL
            6'b000110:begin
                alu_out = a << b[4:0];
            end

            // 7.SRL
            6'b000111:begin
                alu_out = a>>b[4:0];
            end

            //8. SRA-shift right arithmetic
            6'b001000:begin
                alu_out = $signed(a)>>>b[4:0];
            end

            //9. SLTU - set less than unsigned
            6'b001001:begin
                if(a < b)
                    alu_out = 32'b1;
                else
                    alu_out = 32'b0;
            end

            //10. SLT - set less than(signed)
            6'b001010: begin
                if($signed(a) < $signed(b))
                    alu_out = 32'b1;
                else
                    alu_out = 32'b0;
            end

            default: begin
                alu_out = 32'b0;
            end

        endcase

        zero = (alu_out == 32'b0);
        negative = alu_out[31];

    end

endmodule
