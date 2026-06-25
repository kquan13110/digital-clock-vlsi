module dem_thang (
    input wire clk,
    input wire rst_n,
    input [7:0] giay,
    input [7:0] phut,
    input [7:0] gio,
    input [7:0] ngay,
    input [7:0] nam,
    output reg [7:0] thang
);

wire year_DivisibleByFour;
DivisibleByFour DBF_inst (
    .bcd_number(nam),
    .divisible_by_four(year_DivisibleByFour)
);

wire [7:0] thang_plus1;
bcd_plus1 bcd_inst(
    .BCD_in(thang),
    .BCD_out(thang_plus1)
);
always @(posedge clk or negedge rst_n) begin
    if (~rst_n) begin
        thang <= 8'b0000_0001;
    end else begin
            if (giay == 8'b0101_1001 && phut == 8'b0101_1001 && gio == 8'b0010_0011 ) begin // 23:59:59
                if (thang == 8'b00000010) begin // tháng 2
                    if (ngay == 8'b0010_1001 && year_DivisibleByFour) begin // năm nhuận, 2/29 -> 1/3
                        thang <= thang_plus1;
                    end else if (ngay == 8'b0010_1000 && ~year_DivisibleByFour) begin // năm ko nhuận, 2/28 -> 1/3
                        thang <= thang_plus1;
                    end else begin
                        thang <= thang;
                    end
                end
                else if (thang == 8'b0000_0100 || thang == 8'b0000_0110 || thang == 8'b0000_1001 || thang == 8'b0001_0001) begin
                    if (ngay == 8'b0011_0000) begin // 30
                        thang <= thang_plus1;
                    end else begin
                        thang <= thang;
                    end
                end
                else if (thang == 8'b00000001 || thang == 8'b00000011 || thang == 8'b00000101 || thang == 8'b00000111 || thang == 8'b00001000 || thang == 8'b00010000) begin
                    if (ngay == 8'b00110001) begin // 31
                        thang <= thang_plus1;
                    end else begin
                        thang <= thang;
                    end
                end
                else if (thang == 8'b00010010) begin // 12
                    if (ngay == 8'b00110001) begin // 31
                        thang <= 8'b00000001; // 1
                    end else begin
                        thang <= thang;
                    end
                end
        end
    end
end

endmodule
