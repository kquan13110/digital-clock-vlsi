module top_gio (
    input wire clk,           // Tín hiệu đồng hồ
    input wire rst_n,         // Tín hiệu reset (active low)
    output wire [7:0] giay,   // Tín hiệu giây
    output wire [7:0] phut,    // Tín hiệu phút
    output wire [7:0] gio
);

// Declare internal signals for the dem_giay and dem_gio modules
wire [7:0] giay_plus1;
wire [7:0] phut_plus1;
wire [7:0] gio_plus1;

bcd_plus1 bcd_plus1_giay (
    .BCD_in(giay),
    .BCD_out(giay_plus1)
);

bcd_plus1 bcd_plus1_phut (
    .BCD_in(phut),
    .BCD_out(phut_plus1)
);

bcd_plus1 bcd_plus1_gio (
    .BCD_in(gio),
    .BCD_out(gio_plus1)
);

// Instantiate the dem_giay module (đếm giây)
dem_giay dem_giay_inst (
    .clk(clk),
    .rst_n(rst_n),
    .giay(giay)
);

// Instantiate the dem_phut module (đếm phút)
dem_phut dem_phut_inst (
    .clk(clk),
    .rst_n(rst_n),
    .giay(giay),  // Kết nối tín hiệu giây từ dem_giay
    .phut(phut)
);

dem_gio dem_gio_inst (
    .clk(clk),
    .rst_n(rst_n),
    .giay(giay),  
    .phut(phut),
    .gio(gio)
);
endmodule
