###################################################################

# Created by write_sdc on Sat Dec 29 13:39:04 2018

###################################################################
set sdc_version 1.9

set_units -time ns -resistance MOhm -capacitance fF -voltage V -current mA
set_operating_conditions -max worst_low -max_library                           \
NangateOpenCellLibrary_ss0p95vn40c\
                         -min fast -min_library                                \
NangateOpenCellLibrary_ff1p25v0c
set_max_area 0
create_clock [get_ports clk]  -period 4  -waveform {0 2}
set_clock_uncertainty -setup 0.35  [get_clocks clk]
set_clock_uncertainty -hold 0.02  [get_clocks clk]
set_input_delay -clock clk  -max 2  [get_ports rst_n]
set_input_delay -clock clk  -max 2  [get_ports Tx_start]
set_input_delay -clock clk  -max 2  [get_ports {Tx_data[10]}]
set_input_delay -clock clk  -max 2  [get_ports {Tx_data[9]}]
set_input_delay -clock clk  -max 2  [get_ports {Tx_data[8]}]
set_input_delay -clock clk  -max 2  [get_ports {Tx_data[7]}]
set_input_delay -clock clk  -max 2  [get_ports {Tx_data[6]}]
set_input_delay -clock clk  -max 2  [get_ports {Tx_data[5]}]
set_input_delay -clock clk  -max 2  [get_ports {Tx_data[4]}]
set_input_delay -clock clk  -max 2  [get_ports {Tx_data[3]}]
set_input_delay -clock clk  -max 2  [get_ports {Tx_data[2]}]
set_input_delay -clock clk  -max 2  [get_ports {Tx_data[1]}]
set_input_delay -clock clk  -max 2  [get_ports {Tx_data[0]}]
set_output_delay -clock clk  -max 2  [get_ports Tx_busy]
set_output_delay -clock clk  -max 2  [get_ports RX_error]
set_output_delay -clock clk  -max 2  [get_ports Rx_valid]
set_output_delay -clock clk  -max 2  [get_ports {Rx_data[10]}]
set_output_delay -clock clk  -max 2  [get_ports {Rx_data[9]}]
set_output_delay -clock clk  -max 2  [get_ports {Rx_data[8]}]
set_output_delay -clock clk  -max 2  [get_ports {Rx_data[7]}]
set_output_delay -clock clk  -max 2  [get_ports {Rx_data[6]}]
set_output_delay -clock clk  -max 2  [get_ports {Rx_data[5]}]
set_output_delay -clock clk  -max 2  [get_ports {Rx_data[4]}]
set_output_delay -clock clk  -max 2  [get_ports {Rx_data[3]}]
set_output_delay -clock clk  -max 2  [get_ports {Rx_data[2]}]
set_output_delay -clock clk  -max 2  [get_ports {Rx_data[1]}]
set_output_delay -clock clk  -max 2  [get_ports {Rx_data[0]}]
