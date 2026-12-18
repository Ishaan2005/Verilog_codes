module Testbench;

reg in, clk, reset;
wire out;

vlsi v1(
    .in(in),
    .clk(clk),
    .reset(reset),
    .out(out)
);

// Clock generation
initial clk = 0;
always #5 clk = ~clk;

// Apply input at falling edges
task send_bit;
    input bit_in;
    begin
        @(negedge clk);
        in = bit_in;
    end
endtask

initial begin
    $dumpfile("vlsi.vcd");
    $dumpvars(0, Testbench);

    $monitor("Time=%0t | reset=%b | in=%b | out=%b",
              $time, reset, in, out);

    // Initialize
    in = 0;
    reset = 0;

    // Hold reset
    repeat(2) @(negedge clk);
    reset = 1;

    // Test 1: 110 -> 1 detection
    send_bit(1);
    send_bit(1);
    send_bit(0);

    // Test 2: 1110 -> 1 detection
    send_bit(1);
    send_bit(1);
    send_bit(1);
    send_bit(0);

    // Test 3: 110110 -> 2 detections
    send_bit(1);
    send_bit(1);
    send_bit(0);
    send_bit(1);
    send_bit(1);
    send_bit(0);

    // Test 4: 101010 -> 0 detections
    send_bit(1);
    send_bit(0);
    send_bit(1);
    send_bit(0);
    send_bit(1);
    send_bit(0);

    // Test 5: 11010 -> 1 detection
    send_bit(1);
    send_bit(1);
    send_bit(0);
    send_bit(1);
    send_bit(0);

    // Finish
    repeat(2) @(negedge clk);
    $finish;
end

endmodule
