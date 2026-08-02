module receiver(
    input clk,
    input reset,
    input rx_clk_enb,
    input rx,
    input rdy_clr,
    output reg rdy,
    output reg [7:0] data_out
);

localparam IDLE = 2'b00;
localparam START = 2'b01;
localparam DATA = 2'b10;
localparam STOP = 2'b11;

reg [1:0] state;
reg [3:0] sample_cnt;
reg [2:0] bit_index;
reg [7:0] shift_reg;

always @(posedge clk or posedge reset) begin
    if (reset) begin
        state <= IDLE;
        rdy <= 0;
        data_out <= 0;
        sample_cnt <= 0;
        bit_index <= 0;
        shift_reg <= 0;
    end
    else begin
        // Clear ready flag when requested
        if (rdy_clr) begin
            rdy <= 0;
        end
        
        if (rx_clk_enb) begin
            case (state)
                IDLE: begin
                    if (rx == 0) begin  
                        state <= START;
                        sample_cnt <= 0;
                    end
                end
                
                START: begin
                    sample_cnt <= sample_cnt + 1'b1;
                    if (sample_cnt == 4'd7) begin  
                        if (rx == 0) begin  
                            state <= DATA;
                            sample_cnt <= 0;
                            bit_index <= 0;
                            shift_reg <= 0;
                        end
                        else begin
                            state <= IDLE;  
                        end
                    end
                end
                
                DATA: begin
                    sample_cnt <= sample_cnt + 1'b1;
                    if (sample_cnt == 4'd15) begin
                        sample_cnt <= 0;
                        shift_reg[bit_index] <= rx;
                        if (bit_index == 3'd7) begin
                            state <= STOP;
                        end
                        else begin
                            bit_index <= bit_index + 1'b1;
                        end
                    end
                end
                
                STOP: begin
                    sample_cnt <= sample_cnt + 1'b1;
                    if (sample_cnt == 4'd15) begin
                        if (rx == 1) begin  
                            data_out <= shift_reg;
                            rdy <= 1'b1;
                        end
                        state <= IDLE;
                        sample_cnt <= 0;
                    end
                end
                
                default: state <= IDLE;
            endcase
        end
    end
end

endmodule