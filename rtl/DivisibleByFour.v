module DivisibleByFour(
    input [7:0] bcd_number, 
    output reg divisible_by_four
);

always @(bcd_number) begin
	
	case (bcd_number[7:4]) // Tens
	
	4'b0000, 4'b0010, 4'b0100, 4'b0110, 4'b1000: // 0,2,4,6,8
		case (bcd_number[3:0]) // Units
		4'b0000, 4'b0100, 4'b1000: // 0,4,8
			divisible_by_four = 1;
		default: 
			divisible_by_four = 0;
		endcase
		 
	4'b0001, 4'b0011, 4'b0101, 4'b0111, 4'b1001: // 1,3,5,7,9
		case (bcd_number[3:0]) // Units
		4'b0010, 4'b0110: // 2,6
			divisible_by_four = 1;
		default: 
			divisible_by_four = 0;
		endcase
	
	default: 
		divisible_by_four = 0;
	
	endcase

end
endmodule
