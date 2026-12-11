`timescale 1ns / 1ps

module counter_application_sim;
    reg clk;
    reg btnU;
    reg btnD;
    reg btnC;
    reg btnCpuReset;
    reg [7:0] sw;
    wire [7:0] AN;
    wire [6:0] sseg;
    wire DP;

  
    counter_application uut (
        .clk(clk),
        .btnU(btnU),
        .btnD(btnD),
        .btnC(btnC),
        .btnCpuReset(btnCpuReset),
        .sw(sw),
        .AN(AN),
        .sseg(sseg),
        .DP(DP)
    );

  
    always #5 clk = ~clk;

    initial begin
        // 1. Initialize Inputs
        clk = 0;
        btnU = 0;
        btnD = 0;
        btnC = 0;
        sw = 8'd0;
        
        // Assert Active-Low CPU Reset
        btnCpuReset = 0;
        #100;
        btnCpuReset = 1; // Release reset
        #100;

        // 2. Test LOAD functionality: Load value 195 (8'b11000011) using btnC
        sw = 8'd195;
        btnC = 1; #80; btnC = 0; // Hold pulse long enough for button.v shift reg
        #200;

        // 3. Test COUNT UP: Increment twice (195 -> 196 -> 197) using btnU
        btnU = 1; #80; btnU = 0;
        #200;
        btnU = 1; #80; btnU = 0;
        #200;

        // 4. Test COUNT DOWN: Decrement once (197 -> 196) using btnD
        btnD = 1; #80; btnD = 0;
        #200;

        // 5. Test RESET: Reset counter back to 0
        btnCpuReset = 0;
        #100;
        btnCpuReset = 1;
        #200;

        // 6. Test UNDERFLOW / WRAP-AROUND: Count down from 0 -> 255
        btnD = 1; #80; btnD = 0;
        #500;

        $finish;
    end

endmodule
