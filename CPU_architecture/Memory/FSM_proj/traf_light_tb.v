`timescale 1ns/1ps

module tb_traf_lt;

// STEP 1: Testbench signals
reg clk;
reg rst;
wire [2:0] light;

// STEP 2: DUT instantiation
traf_lt DUT(
    .clk(clk),
    .rst(rst),
    .light(light)
);

// STEP 3: Clock generation
always #5 clk = ~clk;

// STEP 4: Output checking task
task check_light;
    input [2:0] expected;
    begin
        if(light !== expected)
        begin
            $display("FAIL! Expected %b, Got %b",
                     expected, light);
            $finish;
        end
        else
            $display("PASS! Light = %b", light);
    end
endtask

// STEP 5: Apply inputs and test
initial
begin

    // Initialize
    clk = 0;
    rst = 1;

    // Reset
    #12;
    rst = 0;

    #1;
    check_light(3'b100);

    // RED: 5 clock cycles
    repeat(4)
    begin
        @(posedge clk);
        #1;
        check_light(3'b100);
    end

    // 5th edge: GREEN
    @(posedge clk);
    #1;
    check_light(3'b010);

    // GREEN: 4 clock cycles
    repeat(3)
    begin
        @(posedge clk);
        #1;
        check_light(3'b010);
    end

    // 4th edge: YELLOW
    @(posedge clk);
    #1;
    check_light(3'b001);

    // YELLOW: 2 clock cycles
  repeat(2)
    begin
    @(posedge clk);
    #1;
    check_light(3'b001);
    end

    // 2nd edge: RED again
    @(posedge clk);
    #1;
    check_light(3'b100);
    
    $display("TRAFFIC LIGHT FSM TEST COMPLETED");
    $finish;
    
    $dumpfile("traffic.vcd");
    $dumpvars(0, tb_traffic_light);
end

endmodule
