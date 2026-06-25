`timescale 1ns/1ps

module top_module_tb;

    // Inputs
    reg clk;
    reg rst_n;
    reg sw;

    // Outputs
    wire [6:0] giay_ngay_tens;
    wire [6:0] giay_ngay_units;
    wire [6:0] phut_thang_tens;
    wire [6:0] phut_thang_units;
    wire [6:0] gio_nam_tens;
    wire [6:0] gio_nam_units;

    // Instantiate the top module
    top_module uut (
        .clk(clk),
        .rst_n(rst_n),
        .sw(sw),
        .giay_ngay_tens(giay_ngay_tens),
        .giay_ngay_units(giay_ngay_units),
        .phut_thang_tens(phut_thang_tens),
        .phut_thang_units(phut_thang_units),
        .gio_nam_tens(gio_nam_tens),
        .gio_nam_units(gio_nam_units)
    );

    // Clock generation
    initial begin
        clk = 0;
        forever #5 clk = ~clk; // 10ns clock period
    end

    // Testbench logic
    initial begin
        // Initialize inputs
        rst_n = 0;
        sw = 0;

        // Reset sequence
        #10;
        rst_n = 1;

        // Test case 1: giophutgiay mode
        #20;
        sw = 0;
        #100;

        // Test case 2: ngaythangnam mode
        #20;
        sw = 1;
        #100;

        // End simulation
        $finish;
    end

    // Monitor outputs
    initial begin
        $monitor("Time: %0dns, sw: %b, giay_ngay_tens: %b, giay_ngay_units: %b, phut_thang_tens: %b, phut_thang_units: %b, gio_nam_tens: %b, gio_nam_units: %b",
                 $time, sw, giay_ngay_tens, giay_ngay_units, phut_thang_tens, phut_thang_units, gio_nam_tens, gio_nam_units);
    end

endmodule
