`timescale 1ns/1ps
module trafficlight_tb;
    reg clk = 0, rst = 0;
    wire [2:0] LED_NS, LED_WE;
    localparam RED=3'b100, YELLOW=3'b010, GREEN=3'b001;
    trafficlight dut(.clk(clk), .rst(rst), .LED_NS(LED_NS), .LED_WE(LED_WE));
    always #5 clk = ~clk;

    // Sample on the falling edge, after sequential and combinational settling.
    task check_output;
        input [2:0] ns, we;
        begin
            if (LED_NS !== ns || LED_WE !== we)
                $fatal(1, "At %0t expected NS=%b WE=%b, got NS=%b WE=%b",
                       $time, ns, we, LED_NS, LED_WE);
            if ((LED_NS == GREEN) && (LED_WE == GREEN))
                $fatal(1, "Conflicting green signals at %0t", $time);
        end
    endtask
    task expect_phase;
        input [2:0] ns, we;
        input integer cycles;
        integer i;
        begin
            for (i = 0; i < cycles; i = i + 1) begin
                check_output(ns, we);
                @(negedge clk);
            end
        end
    endtask

    initial begin
        #1 rst = 1;
        @(negedge clk);
        check_output(GREEN, RED);
        rst = 0;
        repeat (2) begin
            expect_phase(GREEN, RED, 15);
            expect_phase(YELLOW, RED, 2);
            expect_phase(RED, RED, 3);
            expect_phase(RED, GREEN, 2);
            expect_phase(RED, YELLOW, 2);
            expect_phase(RED, RED, 2);
        end
        check_output(GREEN, RED);
        repeat (17) @(negedge clk);
        check_output(RED, RED);
        #1 rst = 1;
        #1 check_output(GREEN, RED);
        @(negedge clk);
        rst = 0;
        expect_phase(GREEN, RED, 15);
        check_output(YELLOW, RED);
        $display("PASS: two full FSM cycles, exact timing, reset and no conflicting greens");
        $finish;
    end
    initial begin
        #2000;
        $fatal(1, "Timeout");
    end
endmodule
