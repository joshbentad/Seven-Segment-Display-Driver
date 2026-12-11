## Clock signal (100 MHz System Clock)
set_property -dict { PACKAGE_PIN E3    IOSTANDARD LVCMOS33 } [get_ports clk]
create_clock -add -name sys_clk_pin -period 10.00 -waveform {0 5} [get_ports clk]

## Switches (sw[7:0])
set_property -dict { PACKAGE_PIN J15   IOSTANDARD LVCMOS33 } [get_ports {sw[0]}]
set_property -dict { PACKAGE_PIN L16   IOSTANDARD LVCMOS33 } [get_ports {sw[1]}]
set_property -dict { PACKAGE_PIN M13   IOSTANDARD LVCMOS33 } [get_ports {sw[2]}]
set_property -dict { PACKAGE_PIN R15   IOSTANDARD LVCMOS33 } [get_ports {sw[3]}]
set_property -dict { PACKAGE_PIN R17   IOSTANDARD LVCMOS33 } [get_ports {sw[4]}]
set_property -dict { PACKAGE_PIN T18   IOSTANDARD LVCMOS33 } [get_ports {sw[5]}]
set_property -dict { PACKAGE_PIN U18   IOSTANDARD LVCMOS33 } [get_ports {sw[6]}]
set_property -dict { PACKAGE_PIN R13   IOSTANDARD LVCMOS33 } [get_ports {sw[7]}]

## 7-Segment Display Cathodes (sseg[6:0] - Segment A through G)
set_property -dict { PACKAGE_PIN T10   IOSTANDARD LVCMOS33 } [get_ports {sseg[0]}] ;# CA (Segment a)
set_property -dict { PACKAGE_PIN R10   IOSTANDARD LVCMOS33 } [get_ports {sseg[1]}] ;# CB (Segment b)
set_property -dict { PACKAGE_PIN K16   IOSTANDARD LVCMOS33 } [get_ports {sseg[2]}] ;# CC (Segment c)
set_property -dict { PACKAGE_PIN K13   IOSTANDARD LVCMOS33 } [get_ports {sseg[3]}] ;# CD (Segment d)
set_property -dict { PACKAGE_PIN P15   IOSTANDARD LVCMOS33 } [get_ports {sseg[4]}] ;# CE (Segment e)
set_property -dict { PACKAGE_PIN T11   IOSTANDARD LVCMOS33 } [get_ports {sseg[5]}] ;# CF (Segment f)
set_property -dict { PACKAGE_PIN L18   IOSTANDARD LVCMOS33 } [get_ports {sseg[6]}] ;# CG (Segment g)

## Decimal Point (DP)
set_property -dict { PACKAGE_PIN H15   IOSTANDARD LVCMOS33 } [get_ports DP]

## 7-Segment Display Anodes (AN[7:0] - All 8 digits on Nexys A7)
set_property -dict { PACKAGE_PIN J17   IOSTANDARD LVCMOS33 } [get_ports {AN[0]}] ;# Rightmost Digit
set_property -dict { PACKAGE_PIN J18   IOSTANDARD LVCMOS33 } [get_ports {AN[1]}]
set_property -dict { PACKAGE_PIN T9    IOSTANDARD LVCMOS33 } [get_ports {AN[2]}]
set_property -dict { PACKAGE_PIN J14   IOSTANDARD LVCMOS33 } [get_ports {AN[3]}]
set_property -dict { PACKAGE_PIN P14   IOSTANDARD LVCMOS33 } [get_ports {AN[4]}]
set_property -dict { PACKAGE_PIN T14   IOSTANDARD LVCMOS33 } [get_ports {AN[5]}]
set_property -dict { PACKAGE_PIN K2    IOSTANDARD LVCMOS33 } [get_ports {AN[6]}]
set_property -dict { PACKAGE_PIN U13   IOSTANDARD LVCMOS33 } [get_ports {AN[7]}] ;# Leftmost Digit

## Push Buttons
set_property -dict { PACKAGE_PIN M18   IOSTANDARD LVCMOS33 } [get_ports btnU]        ;# Up Button
set_property -dict { PACKAGE_PIN P18   IOSTANDARD LVCMOS33 } [get_ports btnD]        ;# Down Button
set_property -dict { PACKAGE_PIN N17   IOSTANDARD LVCMOS33 } [get_ports btnC]        ;# Middle Button (Load)
set_property -dict { PACKAGE_PIN C12   IOSTANDARD LVCMOS33 } [get_ports btnCpuReset] ;# Red CPU Reset Button (Active Low)

## Configuration Options
set_property CFGBVS VCCO [current_design]
set_property CONFIG_VOLTAGE 3.3 [current_design]
