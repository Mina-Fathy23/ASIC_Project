set design hamming_transeiver

set_app_var search_path "/home/standard_cell_libraries/NangateOpenCellLibrary_PDKv1_3_v2010_12/lib/Front_End/Liberty/NLDM"

set_app_var target_library "NangateOpenCellLibrary_ss0p95vn40c.db"
set_app_var link_library "* NangateOpenCellLibrary_ss0p95vn40c.db"

set SSDB "NangateOpenCellLibrary_ss0p95vn40c.db"
set FFDB "NangateOpenCellLibrary_ff1p25v0c.db"
set TTDB "NangateOpenCellLibrary_tt1p1v25c.db"


set target_library [list $SSDB $TTDB $FFDB]

set link_library [list * $SSDB $TTDB $FFDB]


sh rm -rf syn/work
sh rm -rf syn/report
sh rm -rf syn/netlist
sh mkdir -p syn/work
sh mkdir -p syn/report/area
sh mkdir -p syn/report/qor
sh mkdir -p syn/report/power
sh mkdir -p syn/report/timing
sh mkdir -p syn/netlist

define_design_lib work -path ./syn/work

set_svf ./syn/netlist/${design}.svf

analyze -library work -format verilog ./rtl/${design}.v
analyze -library work -format verilog ./rtl/transmitter.v
analyze -library work -format verilog ./rtl/receiver.v

elaborate $design -lib work
current_design
check_design

#Create a clock source named clk with period 4ns with 50% Duty cycle
# and connect to port called clk
#create_clock -name clk -period 4 -waveform {0 2} [get_ports clk]
#set_input_delay -max 2 -clock [get_clocks clk] [remove_from_collection [all_inputs] [get_ports clk]]
#set_output_delay -max 2 -clock [get_clocks clk] [all_outputs]
#set_clock_uncertainty -setup 0.35 [get_clocks]
#set_clock_uncertainty -hold 0.02 [get_clocks]
#set_max_area 0

source ./syn/scripts/cons.tcl

#reports
report_clock
check_timing
report_lib NangateOpenCellLibrary_ss0p95vn40c
report_design

set_operating_conditions \
	-min_library "NangateOpenCellLibrary_ff1p25v0c" -min "fast" \
	-max_library "NangateOpenCellLibrary_ss0p95vn40c" -max "worst_low"

#reference to real libraries
link

#compile and replace generic gates to pdk gates
compile -map_effort medium


#reports
report_area > ./syn/report/area/synth_area.rpt
report_cell > ./syn/report/area/synth_cells.rpt
report_qor > ./syn/report/qor/synth_qor.rpt
report_resources > ./syn/report/area/synth_resources.rpt
report_timing -max_paths 10 > ./syn/report/timing/synth_timing.rpt
report_timing -delay_type min > ./syn/report/timing/synth_timing_hold.rpt
report_power > ./syn/report/power/synth_power.rpt

write_sdc syn/netlist/${design}.sdc
define_name_rules no_case -case_insensitive
change_names -rule no_case -hierarchy
change_names -rule verilog -hierarchy
set verilogout_no_tri true
set verilogout_equation false
write -hierarchy -format verilog -output syn/netlist/${design}.v
write -f ddc -hierarchy -output syn/netlist/${design}.ddc
write_sdf syn/netlist/${design}.sdf

set_svf -off

quit

