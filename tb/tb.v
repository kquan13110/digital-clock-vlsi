// tb cho BCD minus
// module tb;

//     // Declare testbench signals
//     reg [7:0] BCD_in;         // Đầu vào BCD
//     wire [7:0] BCD_out;       // Đầu ra BCD

//     // Instantiate the bcd_minus1 module
//     bcd_minus1 uut (
//         .BCD_in(BCD_in),
//         .BCD_out(BCD_out)
// );

// initial begin
//     // Display the results in the format: time, BCD_in, BCD_out
//     $display("Time\tBCD_in\tBCD_out");

//     // Test case 1: BCD_in = 00
//     BCD_in = 8'b0000_0000;  // 00
//     #10; // Wait for 10 time units
//     $display("%0t\t%h\t%h", $time, BCD_in, BCD_out); // Display result

//     // Test case 2: BCD_in = 10
//     BCD_in = 8'b0001_0000;  // 10
//     #10; 
//     $display("%0t\t%h\t%h", $time, BCD_in, BCD_out);

//     // Test case 3: BCD_in = 01
//     BCD_in = 8'b0000_0001;  // 01
//     #10;
//     $display("%0t\t%h\t%h", $time, BCD_in, BCD_out);

//     // Test case 4: BCD_in = 09
//     BCD_in = 8'b0000_1001;  // 09
//     #10; 
//     $display("%0t\t%h\t%h", $time, BCD_in, BCD_out);

//     // Test case 5: BCD_in = 11
//     BCD_in = 8'b0001_0001;  // 11
//     #10; 
//     $display("%0t\t%h\t%h", $time, BCD_in, BCD_out);

//     // Test case 6: BCD_in = 99
//     BCD_in = 8'b1001_1001;  // 99
//     #10;
//     $display("%0t\t%h\t%h", $time, BCD_in, BCD_out);

//     // Test case 7: BCD_in = 20
//     BCD_in = 8'b0010_0000;  // 20
//     #10;
//     $display("%0t\t%h\t%h", $time, BCD_in, BCD_out);

//     // Test case 8: BCD_in = 05
//     BCD_in = 8'b0000_0101;  // 05
//     #10;
//     $display("%0t\t%h\t%h", $time, BCD_in, BCD_out);

//     // Finish the simulation
//     $finish;
// end

// endmodule



// testbench cho giây
// module tb;

//     // Declare testbench signals
//     reg clk;             // Tín hiệu đồng hồ
//     reg rst_n;           // Tín hiệu reset (đặt active low)
//     wire [7:0] giay;     // Tín hiệu đầu ra (giây)

//     // Instantiate the dem_giay module
//     dem_giay uut (
//         .clk(clk),
//         .rst_n(rst_n),
//         .giay(giay)
//     );

//     // Generate clock signal
//     always begin
//         #5 clk = ~clk;  // Đảo giá trị đồng hồ mỗi 5 time units
//     end

//     // Testbench logic
//     initial begin
//         // Initial values
//         clk = 0;
//         rst_n = 0;      // Đặt reset thấp để khởi động
//         #10 rst_n = 1;  // Đặt reset cao sau 10 time units để bắt đầu mô phỏng

//         // Wait for a few cycles to see the output
//         #50;    // Đợi sau 50 đơn vị thời gian
//         $display("Time: %0t | giay: %h", $time, giay);

//         // Đếm từ 00 đến 59 và quay lại 00
//         #600;    // Chờ sau 200 time units để xem đếm hết 59 giây
//         $display("Time: %0t | giay: %h", $time, giay);

//         // Kết thúc mô phỏng
//         $finish;
//     end

// endmodule



//testbench cho phut 
// module tb;

//     // Declare testbench signals
//     reg clk;             // Tín hiệu đồng hồ
//     reg rst_n;           // Tín hiệu reset (active low)
//     wire [7:0] giay;     // Tín hiệu giây từ dem_giay
//     wire [7:0] phut;     // Tín hiệu phút từ dem_phut

//     // Instantiate the top_phut module
//     top_phut uut (
//         .clk(clk),
//         .rst_n(rst_n),
//         .giay(giay),
//         .phut(phut)
//     );

//     // Generate clock signal
//     always begin
//         #5 clk = ~clk;  // Đảo giá trị đồng hồ mỗi 5 time units (chu kỳ 10)
//     end

//     // Testbench logic
//     initial begin
//         // Initial values
//         clk = 0;
//         rst_n = 0;      // Đặt reset thấp để khởi động
//         #10 rst_n = 1;  // Đặt reset cao sau 10 time units để bắt đầu mô phỏng

//         // Đếm từ 00 đến 59 giây, sau đó tăng phút khi giây đạt 59
//         // Sau mỗi chu kỳ đồng hồ, hiển thị giá trị giây và phút
//         #50;
//         $display("Time: %0t | giay: %h | phut: %h", $time, giay, phut);

//         #100;
//         $display("Time: %0t | giay: %h | phut: %h", $time, giay, phut);

//         #200;
//         $display("Time: %0t | giay: %h | phut: %h", $time, giay, phut);

//         #300;
//         $display("Time: %0t | giay: %h | phut: %h", $time, giay, phut);

//         // Sau khi đếm tới 59 giây, giây sẽ quay lại 00 và phút tăng lên 1
//         #600;
//         $display("Time: %0t | giay: %h | phut: %h", $time, giay, phut);

//         // Tiếp tục đếm giây và phút
//         #1000;
//         $display("Time: %0t | giay: %h | phut: %h", $time, giay, phut);

//         // Kết thúc mô phỏng
//         $finish;
//     end

// endmodule



