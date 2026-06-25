module dem_nam
(
	input wire clk,
	input wire rst_n,
	input [7:0] giay,
	input [7:0] phut,
	input [7:0] gio,
	input [7:0] ngay,
	input [7:0] thang,
	output reg [7:0] nam
);

wire [7:0] nam_plus1;
bcd_plus1 bcd_inst(
    .BCD_in(nam),
    .BCD_out(nam_plus1)
);

always @(posedge clk or negedge rst_n)
begin
	if (~rst_n) nam <= 8'b00000000;
	else begin
		if (giay == 8'b01011001 && phut == 8'b01011001 && gio == 8'b00100011 && ngay == 8'b00110001 && thang == 8'b00010010)
			if (nam == 8'b10011001) nam <= 8'b00000000;
			else nam <= nam_plus1;
		else nam <= nam;
    end
end

endmodule