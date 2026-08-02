module uart_comb(
    input clk,
    input reset,
    input [7:0] data_in,
    input tx_start,
    input rdy_clr,
    output rdy,
    output busy,
    output [7:0] data_out,
    output tx_out
);

wire tx_clk_enb;
wire rx_clk_enb; 
wire tx_line;

Baud baud_gen(
    .clk(clk),
    .reset(reset),
    .tx_enb(tx_clk_enb),
    .rx_enb(rx_clk_enb)
);

trans transmitter(
    .clk(clk),
    .reset(reset),
    .tx_start(tx_start),
    .tx_clk_enb(tx_clk_enb),
    .data_in(data_in),
    .tx(tx_line),
    .busy(busy)
);

receiver receiver_inst(
    .clk(clk),
    .reset(reset),
    .rx_clk_enb(rx_clk_enb),
    .rx(tx_line),  
    .rdy_clr(rdy_clr),
    .rdy(rdy),
    .data_out(data_out)
);

assign tx_out = tx_line;

endmodule