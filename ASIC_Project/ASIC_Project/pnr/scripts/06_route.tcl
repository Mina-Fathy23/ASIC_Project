route_opt

# fill the empty gaps in the rows
insert_stdcell_filler -cell_without_metal {FILLCELL_X32 FILLCELL_X16 FILLCELL_X8 FILLCELL_X4 FILLCELL_X2 FILLCELL_X1} \
    -connect_to_power VDD -connect_to_ground VSS
derive_pg_connection -power_net VDD -power_pin VDD -ground_net VSS -ground_pin VSS

verify_zrt_route > reports/route_drc.rpt
verify_lvs -ignore_floating_port > reports/route_lvs.rpt
report_timing -delay_type max > reports/route_setup.rpt
report_timing -delay_type min > reports/route_hold.rpt
save_mw_cel -as route_done
