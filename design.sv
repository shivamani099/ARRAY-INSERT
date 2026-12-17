// Code your design here
 module array_insert(
    input [3:0] old_array [0:4],
    input [2:0] insert_index,
    input [3:0] insert_value,
    output reg [3:0] value [0:5]
);

    integer i;

    always @(*) begin
        for (i = 0; i < 6; i = i + 1) begin

            if (i < insert_index)
                value[i] = old_array[i];

            else if (i == insert_index)
                value[i] = insert_value;

            else
                value[i] = old_array[i-1];

        end
    end

endmodule