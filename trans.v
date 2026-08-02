`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 21.05.2026 22:48:19
// Design Name: 
// Module Name: trans
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////

module trans(
    input clk,
    input reset,
    input tx_start,
    input tx_clk_enb,
    input [7:0] data_in,
    output reg tx,
    output busy
);

localparam IDLE  = 2'b00;
localparam START = 2'b01;
localparam DATA  = 2'b10;
localparam STOP  = 2'b11;

reg [7:0] shift_reg;
reg [2:0] bit_index;
reg [1:0] state;

assign busy = (state != IDLE);

always @(posedge clk or posedge reset) begin
    if (reset) begin
        state <= IDLE;
        tx <= 1'b1;
        bit_index <= 0;
        shift_reg <= 0;
    end
    else begin
        case (state)
            IDLE: begin
                tx <= 1'b1;
                if (tx_start) begin
                    state <= START;
                    shift_reg <= data_in;
                    bit_index <= 0;
                end
            end
            
            START: begin
                if (tx_clk_enb) begin
                    tx <= 1'b0; 
                    state <= DATA;
                end
            end
            
            DATA: begin
                if (tx_clk_enb) begin
                    tx <= shift_reg[bit_index];
                    if (bit_index == 3'd7) begin
                        state <= STOP;
                    end
                    else begin
                        bit_index <= bit_index + 1'b1;
                    end
                end
            end
            
            STOP: begin
                if (tx_clk_enb) begin
                    tx <= 1'b1; 
                    state <= IDLE;
                end
            end
            
            default: begin
                state <= IDLE;
                tx <= 1'b1;
            end
        endcase
    end
end

endmodule