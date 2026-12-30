place_opt

# connect power to any cells added during optimization
derive_pg_connection -power_net VDD -power_pin VDD -ground_net VSS -ground_pin VSS

check_legality
report_placement_utilization > reports/place_util.rpt
report_timing > reports/place_timing.rpt
verify_pg_nets
save_mw_cel -as place_done
