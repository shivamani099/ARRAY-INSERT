// Code your testbench here
// or browse Examples
 module tb;

    reg [3:0] old_array [0:4];
    reg [2:0] insert_index;
    reg [3:0] insert_value;

    wire [3:0] value [0:5];

    array_insert dut(old_array, insert_index, insert_value, value);

    initial begin
        old_array[0] = 1;
        old_array[1] = 2;
        old_array[2] = 3;
        old_array[3] = 4;
        old_array[4] = 5;

        insert_index = 2;
        insert_value = 6;

        #10;

        $display("Output array:");

        $display("%d %d %d %d %d %d",
            value[0], value[1], value[2],
            value[3], value[4], value[5]);

        $finish;
    end

endmodule
  