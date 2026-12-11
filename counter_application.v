`timescale 1ns / 1ps

module counter_application (
    input  wire        clk,          
    input  wire        btnU,         
    input  wire        btnD,        
    input  wire        btnC,         
    input  wire        btnCpuReset,  
    input  wire [7:0]  sw,           
    output wire [7:0]  AN,           
    output wire [6:0]  sseg,         
    output wire        DP            
);

   
    wire reset_n = btnCpuReset;

   
    wire up_pulse;
    wire down_pulse;
    wire load_pulse;

    button btn_up_inst (
        .clk(clk),
        .in(btnU),
        .out(up_pulse)
    );

    button btn_dn_inst (
        .clk(clk),
        .in(btnD),
        .out(down_pulse)
    );

    button btn_ld_inst (
        .clk(clk),
        .in(btnC),
        .out(load_pulse)
    );

    
    wire count_enable = up_pulse | down_pulse | load_pulse;

    
    wire count_up = up_pulse;

    
    wire [7:0] count_val;

    udl_counter #(.BITS(8)) u_main_counter (
        .clk(clk),
        .reset_n(reset_n),
        .enable(count_enable),
        .up(count_up),
        .load(load_pulse),
        .D(sw),
        .Q(count_val)
    );

    
    wire [3:0] bcd_hundreds;
    wire [3:0] bcd_tens;
    wire [3:0] bcd_ones;

    bin2bcd u_bin2bcd (
        .bin(count_val),
        .hundreds(bcd_hundreds),
        .tens(bcd_tens),
        .ones(bcd_ones)
    );

   
    wire [5:0] I0_val = {1'b1, bcd_ones,     1'b0}; 
    wire [5:0] I1_val = {1'b1, bcd_tens,     1'b0}; 
    wire [5:0] I2_val = {1'b1, bcd_hundreds, 1'b0}; 
    wire [5:0] I_off  = 6'b000000;                  

    // Instantiate Complete Display Driver[cite: 2]
    sseg_driver u_display_driver (
        .clk(clk),
        .reset_n(reset_n),
        .I0(I0_val),
        .I1(I1_val),
        .I2(I2_val),
        .I3(I_off),
        .I4(I_off),
        .I5(I_off),
        .I6(I_off),
        .I7(I_off),
        .AN(AN),
        .sseg(sseg),
        .DP(DP)
    );

endmodule
    



