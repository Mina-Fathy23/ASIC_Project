create_clock -name clk -period 2 -waveform {0 1} [get_ports clk]
set_input_delay -max 1 -clock [get_clocks clk] [remove_from_collection [all_inputs] [get_ports clk]]
set_output_delay -max 1 -clock [get_clocks clk] [all_outputs]
set_clock_uncertainty -setup 0.3 [get_clocks]
set_clock_uncertainty -hold 0.02 [get_clocks]
set_max_area 0
