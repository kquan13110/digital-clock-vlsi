module dem_gio
(
	input wire clk,
	input wire rst_n,
	input [7:0] giay,
	input [7:0] phut,
	output reg [7:0] gio
);

wire [7:0] gio_plus1;
bcd_plus1 bcd_inst(
    .BCD_in(gio),
    .BCD_out(gio_plus1)
);

always @(posedge clk or negedge rst_n)
begin
	if (~rst_n) gio <= 8'b00000000;
	else
		if (giay == 8'b0101_1001 && phut == 8'b0101_1001) //59':59s
			if (gio == 8'b0010_0011) gio <= 8'b00000000; //if gio = 23 then gio = 00
			else gio <= gio_plus1;
		else gio <= gio;
end

endmodule