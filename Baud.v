module Baud(
    input clk,
    input reset,
    output reg tx_enb,
    output reg rx_enb 
);
    
parameter CLK_FREQ = 50000000; 
parameter BAUD_RATE = 625000;

localparam TX_COUNT = CLK_FREQ / BAUD_RATE;
localparam RX_COUNT = CLK_FREQ / (BAUD_RATE * 16);  

reg [12:0] tx_counter = 0;
reg [9:0] rx_counter = 0;

always @(posedge clk or posedge reset) begin
    if (reset) begin
        tx_counter <= 0;
        tx_enb <= 0;
    end
    else if (tx_counter == TX_COUNT - 1) begin
        tx_counter <= 0;
        tx_enb <= 1;
    end
    else begin
        tx_counter <= tx_counter + 1'b1;
        tx_enb <= 0;
    end
end

always @(posedge clk or posedge reset) begin
    if (reset) begin
        rx_counter <= 0;
        rx_enb <= 0;
    end
    else if (rx_counter == RX_COUNT - 1) begin
        rx_counter <= 0;
        rx_enb <= 1;
    end
    else begin
        rx_counter <= rx_counter + 1'b1;
        rx_enb <= 0;
    end
end

endmodule