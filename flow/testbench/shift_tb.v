`timescale 1ns / 1ps

module shift_tb;
    reg clk, rst, direction;
    reg [7:0] data_in;
    reg [2:0] shift_amount;
    wire [7:0] data_out;

    // DUT Instantiation
    shifter_8bit uut (
        .clk(clk),
        .rst(rst),
        .data_in(data_in),
        .shift_amount(shift_amount),
        .direction(direction),
        .data_out(data_out)
    );

    // Clock generation
    always #5 clk = ~clk;

    initial begin
        clk = 1;
        rst = 1;
        #10 rst = 0;

        // Test 1: Left shift
        data_in = 8'b00110011;
        shift_amount = 3'b010;
        direction = 0;
        #10; // wait for clk
        $display("time=%0t | data_in=%b | shift_amount=%d | direction=%b | data_out=%b",
                  $time, data_in, shift_amount, direction, data_out);

        // Test 2: Right shift
        data_in = 8'b00110011;
        shift_amount = 3'b010;
        direction = 1;
        #10;
        $display("time=%0t | data_in=%b | shift_amount=%d | direction=%b | data_out=%b",
                  $time, data_in, shift_amount, direction, data_out);

        // Test 3: Left shift
        data_in = 8'b11010010;
        shift_amount = 3'b011;
        direction = 0;
        #10;
        $display("time=%0t | data_in=%b | shift_amount=%d | direction=%b | data_out=%b",
                  $time, data_in, shift_amount, direction, data_out);

        // Test 4: Right shift
        data_in = 8'b11010010;
        shift_amount = 3'b011;
        direction = 1;
        #10;
        $display("time=%0t | data_in=%b | shift_amount=%d | direction=%b | data_out=%b",
                  $time, data_in, shift_amount, direction, data_out);

        #10 $finish;
    end
endmodule
