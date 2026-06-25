module tb_top_gio;

// Declare testbench signals
reg clk;             // Tín hiệu đồng hồ
reg rst_n;           // Tín hiệu reset (active low)
// reg switch;
wire [7:0] giay;     // Tín hiệu giây từ dem_giay
wire [7:0] phut;     // Tín hiệu phút từ dem_phut
wire [7:0] gio;      // Tín hiệu giờ từ dem_gio

// Instantiate the top_gio module
top_gio uut (
    .clk(clk),
    .rst_n(rst_n),
    // .switch(switch),
    .giay(giay),
    .phut(phut),
    .gio(gio)
);

// Generate clock signal
always begin
    #5 clk = ~clk;  // Đảo giá trị đồng hồ mỗi 5 time units (chu kỳ 10)
end

// Testbench logic
initial begin
    // Initial values
    clk = 0;
    rst_n = 0;      // Đặt reset thấp để khởi động
    // switch = 0;
    #10 rst_n = 1;  // Đặt reset cao sau 10 time units để bắt đầu mô phỏng

    // Kiểm tra quá trình đếm giây, phút và giờ từ 00:00:00
    // In giá trị giay, phut, gio mỗi 100 time units

    // Đếm thời gian từ 00:00:00
    #50;
    $display("Time: %0t | giay: %h | phut: %h | gio: %h", $time, giay, phut, gio);

    #100;
    $display("Time: %0t | giay: %h | phut: %h | gio: %h", $time, giay, phut, gio);

    #200;
    $display("Time: %0t | giay: %h | phut: %h | gio: %h", $time, giay, phut, gio);

    // Tiếp tục đếm thời gian
    #500;
    $display("Time: %0t | giay: %h | phut: %h | gio: %h", $time, giay, phut, gio);

    // Sau khi đạt 59 giây, giây sẽ quay lại 00 và phút tăng lên
    #600;
    $display("Time: %0t | giay: %h | phut: %h | gio: %h", $time, giay, phut, gio);

    // Sau khi đạt 59 phút, phút sẽ quay lại 00 và giờ tăng lên
    #1000;
    $display("Time: %0t | giay: %h | phut: %h | gio: %h", $time, giay, phut, gio);

    // Kết thúc mô phỏng
    $finish;
end

endmodule
