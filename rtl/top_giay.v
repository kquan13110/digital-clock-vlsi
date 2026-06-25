module top_giay (
    input wire clk,
    input wire rst_n,
    output wire [7:0] giay
);

// Declare internal signals for bcd_plus1 and bcd_minus1 modules
wire [7:0] giay_plus1;

// Instantiate the dem_giay module (the countdown timer)
dem_giay dem_giay_inst (
    .clk(clk),
    .rst_n(rst_n),
    .giay(giay)
);

// Instantiate the bcd_plus1 and bcd_minus1 modules
bcd_plus1 bcd_plus1_inst (
    .BCD_in(giay),
    .BCD_out(giay_plus1)
);
endmodule
