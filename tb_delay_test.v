`timescale 1ns / 1ps

// Test different delays to find minimum valid delay
module tb_delay_test;
    reg [7:0] char_in;
    wire [7:0] char_out;
    integer test_delay;
    integer pass_count, fail_count;
    
    toUpper uut (
        .char_in(char_in),
        .char_out(char_out)
    );
    
    initial begin
        $dumpfile("delay_test.vcd");
        $dumpvars(0, tb_delay_test);
        
        // Test different delays
        for (test_delay = 20; test_delay <= 35; test_delay = test_delay + 1) begin
            pass_count = 0;
            fail_count = 0;
            
            $display("\n========================================");
            $display("Testing with delay = %0d ns", test_delay);
            $display("========================================");
            
            // Test lowercase 'a' -> 'A'
            char_in = 8'd97;
            #test_delay;
            if (char_out == 8'd65) pass_count = pass_count + 1;
            else begin
                fail_count = fail_count + 1;
                $display("FAIL at %0dns: 'a' (97) -> %d (expected 65)", test_delay, char_out);
            end
            
            // Test lowercase 'z' -> 'Z'
            char_in = 8'd122;
            #test_delay;
            if (char_out == 8'd90) pass_count = pass_count + 1;
            else begin
                fail_count = fail_count + 1;
                $display("FAIL at %0dns: 'z' (122) -> %d (expected 90)", test_delay, char_out);
            end
            
            // Test lowercase 'm' -> 'M'
            char_in = 8'd109;
            #test_delay;
            if (char_out == 8'd77) pass_count = pass_count + 1;
            else begin
                fail_count = fail_count + 1;
                $display("FAIL at %0dns: 'm' (109) -> %d (expected 77)", test_delay, char_out);
            end
            
            // Test uppercase 'A' -> 'A' (no change)
            char_in = 8'd65;
            #test_delay;
            if (char_out == 8'd65) pass_count = pass_count + 1;
            else begin
                fail_count = fail_count + 1;
                $display("FAIL at %0dns: 'A' (65) -> %d (expected 65)", test_delay, char_out);
            end
            
            // Test symbol '|' -> '|' (no change)
            char_in = 8'd124;
            #test_delay;
            if (char_out == 8'd124) pass_count = pass_count + 1;
            else begin
                fail_count = fail_count + 1;
                $display("FAIL at %0dns: '|' (124) -> %d (expected 124)", test_delay, char_out);
            end
            
            if (fail_count == 0) begin
                $display("✓ All tests PASSED with %0d ns delay", test_delay);
            end else begin
                $display("✗ %0d/%0d tests FAILED with %0d ns delay", 
                         fail_count, pass_count + fail_count, test_delay);
            end
        end
        
        $display("\n========================================");
        $display("Theoretical Critical Path:");
        $display("  NOT gate: 5 ns");
        $display("  AND gate: 10 ns");
        $display("  OR gate:  10 ns");
        $display("  TOTAL:    25 ns minimum");
        $display("========================================\n");
        
        #100;
        $finish;
    end
endmodule