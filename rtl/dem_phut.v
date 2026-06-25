module dem_phut
(
	input wire clk,
	input wire rst_n,
	input [7:0] giay,
	output reg [7:0] phut
);


wire [7:0] phut_plus1;
bcd_plus1 bcd_inst(
    .BCD_in(phut),
    .BCD_out(phut_plus1)
);
always @(posedge clk or negedge rst_n)
begin
	if (~rst_n) phut <= 8'b00000000;
	else
		begin
			if (giay == 8'b0101_1001) //59s
				if (phut == 8'b0101_1001) begin //59':59s
					phut <= 8'b00000000;
				end 
				else phut <= phut_plus1;
			else phut <= phut;
        end
end
endmodule