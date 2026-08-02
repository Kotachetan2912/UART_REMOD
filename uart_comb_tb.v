`timescale 1ns / 1ps

module uart_comb_tb;

    // Inputs
    reg clk;
    reg reset;
    reg [7:0] data_in;
    reg tx_start;
    reg rdy_clr;

    // Outputs
    wire rdy;
    wire busy;
    wire [7:0] data_out;
    wire tx_out;

    // Instantiate DUT
    uart_comb uut (
        .clk(clk),
        .reset(reset),
        .data_in(data_in),
        .tx_start(tx_start),
        .rdy_clr(rdy_clr),
        .rdy(rdy),
        .busy(busy),
        .data_out(data_out),
        .tx_out(tx_out)
    );

    // ========================================================
    // SIMULATION CHEAT CODE: Speed up the Baud Rate!
    // This temporarily overrides the 9600 baud rate to a 
    // super-fast speed just for this testbench. 
    // Now the waveform will fit perfectly on your screen!
    // ========================================================

    // Clock Generation (50MHz)
    initial clk = 0;
    always #10 clk = ~clk;
initial begin
        
        reset = 1;
        data_in = 8'h00;
        tx_start = 0;
        rdy_clr = 0;

     
        #40;
        reset = 0;
        #40;

        data_in = 8'hA5;
        tx_start = 1;
        #20;
        tx_start = 0;

        wait(rdy == 1'b1); 
        #40;               
        
        rdy_clr = 1;       
        #20;
        rdy_clr = 0;

        #200;              
         data_in = 8'h3C;
        tx_start = 1;
        #20;
        tx_start = 0;

        wait(rdy == 1'b1);
        #40;
        
        rdy_clr = 1;
        #20;
        rdy_clr = 0;

        #200;

        data_in = 8'h04;
        tx_start = 1;
        #20;
        tx_start = 0;

        wait(rdy == 1'b1);
        #40;
        
        rdy_clr = 1;
        #20;
        rdy_clr = 0;

        #200;
        data_in = 8'hB6;
        tx_start = 1;
        #20;
        tx_start = 0;

        wait(rdy == 1'b1);
        #40;
        
        rdy_clr = 1;
        #20;
        rdy_clr = 0;

        #200;

        $finish;
    end
endmodule