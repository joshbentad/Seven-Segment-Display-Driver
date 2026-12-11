`timescale 1ns / 1ps
module first_sseg_driver_test (
    input clk,
    input reset_n,
    output [6:0] sseg,
    output [7:0] AN,
    output DP
);

    wire timer_done;
    wire [2:0] active_digit;

   
    timer_parameter #(.FINAL_VALUE(199_999)) timer_inst (
        .clk(clk),
        .reset_n(reset_n),
        .enable(1'b1),
        .done(timer_done)
    );

   
    udl_counter #(.BITS(3)) digit_counter_inst (
        .clk(clk),
        .reset_n(reset_n),
        .enable(timer_done),
        .up(1'b1),
        .load(1'b0),
        .D(3'b000),
        .Q(active_digit)
    );

  
    first_sseg_driver driver_inst (
        .active_digit(active_digit),
        .num({1'b0, active_digit}), 
        .sseg(sseg),
        .AN(AN),
        .DP(DP)
    );

endmodule