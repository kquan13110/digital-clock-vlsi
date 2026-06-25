module top_module 
(
    input clk,                
	input rst_n, 
	input sw,             // 1 sw - giophutgiay (0) or ngaythangnam (1)              
    output [6:0] giay_ngay_tens,         // giay/ngay (chuc)
	output [6:0] giay_ngay_units,		   // giay/ngay (donvi)
	output [6:0] phut_thang_tens,         // phut/thang (chuc)
	output [6:0] phut_thang_units,         // phut/thang (donvi)
	output [6:0] gio_nam_tens,         // gio/nam (chuc)
	output [6:0] gio_nam_units         // gio/nam (donvi)
);

wire [7:0] giay;
wire [7:0] phut;
wire [7:0] gio;
wire [7:0] ngay;
wire [7:0] thang;
wire [7:0] nam;
wire [6:0] led1;  // LED 7 don vi cho gio
wire [6:0] led2;  // LED 7 chuc cho gio
wire [6:0] led3;  // LED 7 don vi cho phut
wire [6:0] led4;  // LED 7 chuc cho phut
wire [6:0] led5;  // LED 7 don vi cho giay
wire [6:0] led6;  // LED 7 chuc cho giay
wire [6:0] led7;  // LED 7 don vi cho ngay
wire [6:0] led8;  // LED 7 chuc cho ngay
wire [6:0] led9;  // LED 7 don vi cho thang
wire [6:0] led10; // LED 7 chuc cho thang
wire [6:0] led11; // LED 7 don vi cho nam
wire [6:0] led12; // LED 7 chuc cho nam

reg [6:0] giay_ngay_tens_reg, giay_ngay_units_reg, phut_thang_tens_reg, phut_thang_units_reg, gio_nam_tens_reg, gio_nam_units_reg;

dem_giay IC2 (
	.clk(clk),
	.rst_n(rst_n),
	.giay(giay)
);

dem_phut IC3 (
	.clk(clk),
	.rst_n(rst_n),
    .giay(giay),
	.phut(phut)
);

dem_gio IC4 (
	.clk(clk),
	.rst_n(rst_n),
    .giay(giay),
	.phut(phut),
	.gio(gio)
);

dem_ngay IC5 (
	.clk(clk),
	.rst_n(rst_n),
    .giay(giay),
	.phut(phut),
	.gio(gio),
	.thang(thang),
	.nam(nam),
	.ngay(ngay)
);

dem_thang IC6 (
	.clk(clk),
	.rst_n(rst_n),
    .giay(giay),
	.phut(phut),
	.gio(gio),
	.ngay(ngay),
	.nam(nam),
	.thang(thang)
);

dem_nam IC7 (
	.clk(clk),
	.rst_n(rst_n),
    .giay(giay),
	.phut(phut),
	.gio(gio),
	.ngay(ngay),
	.thang(thang),
	.nam(nam)
);

hienthigiophutgiay IC8(
	.giay(giay),
	.phut(phut),
	.gio(gio),
	.led1(led1),
	.led2(led2),
	.led3(led3),
	.led4(led4),
	.led5(led5),
	.led6(led6)
);

hienthingaythangnam IC9
(
	.ngay(ngay),
	.thang(thang),
	.nam(nam),
	.led7(led7),
	.led8(led8),
	.led9(led9),
	.led10(led10),
	.led11(led11),
	.led12(led12)
);


always @(*) begin
	if (sw == 0)
	begin
		giay_ngay_tens_reg = led6;
		giay_ngay_units_reg = led5;
		phut_thang_tens_reg = led4;
		phut_thang_units_reg = led3;
		gio_nam_tens_reg = led2;
		gio_nam_units_reg = led1;
	end
	else
	begin
		giay_ngay_tens_reg = led8;
		giay_ngay_units_reg = led7;
		phut_thang_tens_reg = led10;
		phut_thang_units_reg = led9;
		gio_nam_tens_reg = led12;
		gio_nam_units_reg = led11;
	end
end

assign giay_ngay_tens = giay_ngay_tens_reg;
assign giay_ngay_units = giay_ngay_units_reg;
assign phut_thang_tens = phut_thang_tens_reg;
assign phut_thang_units = phut_thang_units_reg;
assign gio_nam_tens = gio_nam_tens_reg;
assign gio_nam_units = gio_nam_units_reg;

endmodule
