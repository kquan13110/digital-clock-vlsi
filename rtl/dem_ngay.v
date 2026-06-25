module dem_ngay (
    input wire clk,
    input wire rst_n,
    input [7:0] giay,
    input [7:0] phut,
    input [7:0] gio,
    input [7:0] thang,
    input [7:0] nam,
    output reg [7:0] ngay
);

// 1 if yes
wire year_DivisibleByFour; // Change reg to wire
DivisibleByFour DBF_inst(
    .bcd_number(nam),
    .divisible_by_four(year_DivisibleByFour)
);

wire [7:0] ngay_plus1;
bcd_plus1 bcd_inst(
    .BCD_in(ngay),
    .BCD_out(ngay_plus1)
);

always @(posedge clk or negedge rst_n)
begin
    if (~rst_n) ngay <= 8'b00000001;
    else
        if (giay == 8'b0101_1001 && phut == 8'b0101_1001 && gio == 8'b0010_0011) //23h:59':59s
            case (thang)
            8'b0000_0010://tháng 2 -> xét năm nhuận hay ko
                if (year_DivisibleByFour && ngay == 8'b0010_1001) ngay <= 8'b00000001; //năm nhuận , 2/29 -> 1/3
                else if (~year_DivisibleByFour && ngay == 8'b0010_1000) ngay <= 8'b00000001; //ko phải năm nhuận , 2/28 -> 1/3 
                else ngay <= ngay_plus1;
            8'b0000_0100, 8'b0000_0110, 8'b0000_1001, 8'b0001_0001: //04,06,09,11-> 30 ngày
                if (ngay == 8'b0011_0000) ngay <= 8'b00000001;
                else ngay <= ngay_plus1;
            8'b00000001, 8'b00000011, 8'b00000101, 8'b00000111, 8'b00001000, 8'b00010000, 8'b00010010:
                if (ngay == 8'b00110001) ngay <= 8'b00000001; //01,03,05,07,08,10,12 -> 31 ngày
                else ngay <= ngay_plus1;
            default: ngay <= ngay;
            endcase
        else ngay <= ngay;
end
endmodule
