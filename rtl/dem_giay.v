module dem_giay(
    input wire clk,
    input wire rst_n,
    output reg [7:0] giay
);

wire [7:0] giay_plus1;

bcd_plus1 bcd_inst(
    .BCD_in(giay),
    .BCD_out(giay_plus1)
);

always @(posedge clk or negedge rst_n) 
begin
    if (~rst_n) 
        giay <= 8'b00000000;
    else
		begin
			if (giay == 8'b0101_1001) begin  // if 59
                giay <= 8'b0000_0000;        // =00
            end else begin
                giay <= giay_plus1;          //+1
            end
        end
end

endmodule