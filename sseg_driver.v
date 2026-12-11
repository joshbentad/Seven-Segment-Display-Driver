`timescale 1ns / 1ps
module sseg_driver (
    input clk,
    input reset_n,
    input [5:0] I0, I1, I2, I3, I4, I5, I6, I7,
    output [6:0] sseg,
    output reg [7:0] AN,
    output DP
);

    wire timer_done;
    wire [2:0] select;
    reg [5:0] D_out;
    reg [7:0] decoder_out;

    // 1. Timer generating refresh tick (~2 ms)
    timer_parameter #(.FINAL_VALUE(199_999)) timer_inst (
        .clk(clk),
        .reset_n(reset_n),
        .enable(1'b1),
        .done(timer_done)
    );

    // 2. 3-bit Up Counter for digit scanning
    udl_counter #(.BITS(3)) scan_counter (
        .clk(clk),
        .reset_n(reset_n),
        .enable(timer_done),
        .up(1'b1),
        .load(1'b0),
        .D(3'b000),
        .Q(select)
    );

    // 3. 8-to-1 Multiplexer (6-bit wide)
    always @(*) begin
        case (select)
            3'd0: D_out = I0;
            3'd1: D_out = I1;
            3'd2: D_out = I2;
            3'd3: D_out = I3;
            3'd4: D_out = I4;
            3'd5: D_out = I5;
            3'd6: D_out = I6;
            3'd7: D_out = I7;
            default: D_out = 6'b000000;
        endcase
    end

    // 4. 3x8 Active-Low Anode Decoder with Enable (I[5])
    // Active low output for 7-segment anodes (0 = digit ON, 1 = digit OFF)
    always @(*) begin
        if (D_out[5]) begin // Digit Enable
            case (select)
                3'd0: AN = 8'b11111110;
                3'd1: AN = 8'b11111101;
                3'd2: AN = 8'b11111011;
                3'd3: AN = 8'b11110111;
                3'd4: AN = 8'b11111000; // wait: 8'b11101111
                3'd4: AN = 8'b11101111;
                3'd5: AN = 8'b11011111;
                3'd6: AN = 8'b10111111;
                3'd7: AN = 8'b01111111;
                default: AN = 8'b11111111;
            endcase
        end else begin
            AN = 8'b11111111; // Disabled digit
        end
    end

    // 5. HEX to 7-segment decoder
    hex2sseg hex_decoder_inst (
        .hex(D_out[4:1]),
        .sseg(sseg)
    );

    // 6. Decimal Point (Active-low on standard FPGA boards)
    assign DP = ~D_out[0];

endmodule
