module tb_data_mem;

      logic        clk,
      logic        rst,
      logic [31:0] add,
      logic [31:0] write_data,
      logic [31:0] read_out,
      logic        memwrite,
      logic        memread

    inst_mem uut (
        .clk(clk),
        .rst(rst),
        .add(add),
        .write_data(write_data),
        .read_out(read_out),
        .memwrite(memwrite),
        .memread(memread)
    );

    initial begin
    clk = 0;
    forever
    #5; clk = ~clk;
    end

    initial begin
        $dumpfile("data_mem.vcd");
        $dumpvars(0, tb_data_mem);

        $monitor()
        rst=1;
        #10;
        rst = 0;
        #10;
        memwrite=1;
        #10;
        write_data = 32'h0000000A;
        #10;
        memwrite = 0;
        #10
        memread =1; 


        $finish;
    end

endmodule