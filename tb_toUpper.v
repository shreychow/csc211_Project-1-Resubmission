`timescale 1ns / 1ps

// File: tb_toUpper.v

module tb_toUpper;
    reg [7:0] char_in;
    wire [7:0] char_out;
    integer inter_input_delay;
    
    // Instantiate the Unit Under Test (UUT)
    toUpper uut (
        .char_in(char_in),
        .char_out(char_out)
    );
    
    initial begin
        // Generate VCD file for waveform viewing
        $dumpfile("toupper.vcd");
        $dumpvars(0, tb_toUpper);
        
        // Set inter-input delay - MUST be longer than circuit propagation delay
        inter_input_delay = 200;
        
        $display("\n================================================================");
        $display("Testing toUpper() Implementation");
        $display("Inter-input delay: %0d ns", inter_input_delay);
        $display("================================================================");
        $display("Time(ns) | Dec | Binary   | Input | Output | Expected | Status");
        $display("------------------------------------------------------------------------");
        
        // Initial input
        char_in = 8'd0;
        #50; // Allow circuit to stabilize
        
        // Test case 1: 40 - (
        char_in = 8'd40;
        #inter_input_delay;
        $display("%8d | %3d | %8b | %-5s | %-6s | %-8s | %s", 
                 $time, 40, 8'b00101000, "(", (char_out == 40) ? "(" : "ERROR", "(", 
                 (char_out == 40) ? "PASS ✓" : "FAIL ✗");
        
        // Test case 2: 72 - H (uppercase, should stay H)
        char_in = 8'd72;
        #inter_input_delay;
        $display("%8d | %3d | %8b | %-5s | %-6s | %-8s | %s", 
                 $time, 72, 8'b01001000, "H", (char_out == 72) ? "H" : "ERROR", "H", 
                 (char_out == 72) ? "PASS ✓" : "FAIL ✗");
        
        // Test case 3: 183 - ·
        char_in = 8'd183;
        #inter_input_delay;
        $display("%8d | %3d | %8b | %-5s | %-6s | %-8s | %s", 
                 $time, 183, 8'b10110111, "·", (char_out == 183) ? "·" : "ERROR", "·", 
                 (char_out == 183) ? "PASS ✓" : "FAIL ✗");
        
        // Test case 4: 131 - ƒ
        char_in = 8'd131;
        #inter_input_delay;
        $display("%8d | %3d | %8b | %-5s | %-6s | %-8s | %s", 
                 $time, 131, 8'b10000011, "ƒ", (char_out == 131) ? "ƒ" : "ERROR", "ƒ", 
                 (char_out == 131) ? "PASS ✓" : "FAIL ✗");
        
        // Test case 5: 124 - |
        char_in = 8'd124;
        #inter_input_delay;
        $display("%8d | %3d | %8b | %-5s | %-6s | %-8s | %s", 
                 $time, 124, 8'b01111100, "|", (char_out == 124) ? "|" : "ERROR", "|", 
                 (char_out == 124) ? "PASS ✓" : "FAIL ✗");
        
        // Test case 6: 20 - DC4
        char_in = 8'd20;
        #inter_input_delay;
        $display("%8d | %3d | %8b | %-5s | %-6s | %-8s | %s", 
                 $time, 20, 8'b00010100, "DC4", (char_out == 20) ? "DC4" : "ERROR", "DC4", 
                 (char_out == 20) ? "PASS ✓" : "FAIL ✗");
        
        // Test case 7: 235 - ë
        char_in = 8'd235;
        #inter_input_delay;
        $display("%8d | %3d | %8b | %-5s | %-6s | %-8s | %s", 
                 $time, 235, 8'b11101011, "ë", (char_out == 235) ? "ë" : "ERROR", "ë", 
                 (char_out == 235) ? "PASS ✓" : "FAIL ✗");
        
        // Test case 8: 97 - a (lowercase, should convert to A=65)
        char_in = 8'd97;
        #inter_input_delay;
        $display("%8d | %3d | %8b | %-5s | %-6s | %-8s | %s", 
                 $time, 97, 8'b01100001, "a", (char_out == 65) ? "A" : "ERROR", "A (65)", 
                 (char_out == 65) ? "PASS ✓" : "FAIL ✗");
        
        // Test case 9: 65 - A (uppercase, should stay A)
        char_in = 8'd65;
        #inter_input_delay;
        $display("%8d | %3d | %8b | %-5s | %-6s | %-8s | %s", 
                 $time, 65, 8'b01000001, "A", (char_out == 65) ? "A" : "ERROR", "A", 
                 (char_out == 65) ? "PASS ✓" : "FAIL ✗");
        
        // Test case 10: 122 - z (lowercase, should convert to Z=90)
        char_in = 8'd122;
        #inter_input_delay;
        $display("%8d | %3d | %8b | %-5s | %-6s | %-8s | %s", 
                 $time, 122, 8'b01111010, "z", (char_out == 90) ? "Z" : "ERROR", "Z (90)", 
                 (char_out == 90) ? "PASS ✓" : "FAIL ✗");
        
        // Test case 11: 71 - G (uppercase, should stay G)
        char_in = 8'd71;
        #inter_input_delay;
        $display("%8d | %3d | %8b | %-5s | %-6s | %-8s | %s", 
                 $time, 71, 8'b01000111, "G", (char_out == 71) ? "G" : "ERROR", "G", 
                 (char_out == 71) ? "PASS ✓" : "FAIL ✗");
        
        // Test case 12: 109 - m (lowercase, should convert to M=77)
        char_in = 8'd109;
        #inter_input_delay;
        $display("%8d | %3d | %8b | %-5s | %-6s | %-8s | %s", 
                 $time, 109, 8'b01101101, "m", (char_out == 77) ? "M" : "ERROR", "M (77)", 
                 (char_out == 77) ? "PASS ✓" : "FAIL ✗");
        
        // Test case 13: 146 - '
        char_in = 8'd146;
        #inter_input_delay;
        $display("%8d | %3d | %8b | %-5s | %-6s | %-8s | %s", 
                 $time, 146, 8'b10010010, "'", (char_out == 146) ? "'" : "ERROR", "'", 
                 (char_out == 146) ? "PASS ✓" : "FAIL ✗");
        
        // Test case 14: 48 - 0
        char_in = 8'd48;
        #inter_input_delay;
        $display("%8d | %3d | %8b | %-5s | %-6s | %-8s | %s", 
                 $time, 48, 8'b00110000, "0", (char_out == 48) ? "0" : "ERROR", "0", 
                 (char_out == 48) ? "PASS ✓" : "FAIL ✗");
        
        // Test case 15: 207 - Ï
        char_in = 8'd207;
        #inter_input_delay;
        $display("%8d | %3d | %8b | %-5s | %-6s | %-8s | %s", 
                 $time, 207, 8'b11001111, "Ï", (char_out == 207) ? "Ï" : "ERROR", "Ï", 
                 (char_out == 207) ? "PASS ✓" : "FAIL ✗");
        
        // Test case 16: 58 - :
        char_in = 8'd58;
        #inter_input_delay;
        $display("%8d | %3d | %8b | %-5s | %-6s | %-8s | %s", 
                 $time, 58, 8'b00111010, ":", (char_out == 58) ? ":" : "ERROR", ":", 
                 (char_out == 58) ? "PASS ✓" : "FAIL ✗");
        
        // Test case 17: 123 - {
        char_in = 8'd123;
        #inter_input_delay;
        $display("%8d | %3d | %8b | %-5s | %-6s | %-8s | %s", 
                 $time, 123, 8'b01111011, "{", (char_out == 123) ? "{" : "ERROR", "{", 
                 (char_out == 123) ? "PASS ✓" : "FAIL ✗");
        
        // Test case 18: 148 - "
        char_in = 8'd148;
        #inter_input_delay;
        $display("%8d | %3d | %8b | %-5s | %-6s | %-8s | %s", 
                $time, 148, 8'b10010100, "\"", (char_out == 148) ? "\"" : "ERROR", "\"", 
                (char_out == 148) ? "PASS ✓" : "FAIL ✗");
        
        // Test case 19: 127 - DEL
        char_in = 8'd127;
        #inter_input_delay;
        $display("%8d | %3d | %8b | %-5s | %-6s | %-8s | %s", 
                 $time, 127, 8'b01111111, "DEL", (char_out == 127) ? "DEL" : "ERROR", "DEL", 
                 (char_out == 127) ? "PASS ✓" : "FAIL ✗");
        
        $display("------------------------------------------------------------------------");
        
        #100;
        $display("\n================================================================");
        $display("All Required Tests Complete");
        $display("Waveform saved to: toupper.vcd");
        $display("View with: gtkwave toupper.vcd");
        $display("================================================================\n");
        $finish;
    end
    
endmodule