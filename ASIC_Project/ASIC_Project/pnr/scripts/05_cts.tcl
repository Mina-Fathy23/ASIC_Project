set_clock_tree_options -target_skew 0.05
set_fix_hold [all_clocks]

# build the clock tree, optimize, and route the clock
clock_opt -fix_hold_all_clocks

derive_pg_connection -power_net VDD -power_pin VDD -ground_net VSS -ground_pin VSS

report_clock_tree -summary > reports/cts_tree.rpt
report_clock_timing -type skew > reports/cts_skew.rpt
report_timing -delay_type max > reports/cts_setup.rpt
report_timing -delay_type min > reports/cts_hold.rpt
save_mw_cel -as cts_done
