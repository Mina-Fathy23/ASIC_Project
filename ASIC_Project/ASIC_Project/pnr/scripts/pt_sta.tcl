set DB /home/ahesham/Desktop/Teaching/ref_flow_test/standard_cell_libraries/NangateOpenCellLibrary_PDKv1_3_v2010_12/lib/Front_End/Liberty/NLDM

# run name, library, SPEF corner
foreach {name lib corner} {
    setup NangateOpenCellLibrary_ss0p95vn40c max
    hold  NangateOpenCellLibrary_ff1p25v0c  min
} {
    remove_design -all
    set link_path [list * $DB/$lib.db]

    read_verilog outputs/hamming_transeiver_pnr.v
    current_design hamming_transeiver
    link_design

    read_sdc outputs/hamming_transeiver_pnr.sdc
    remove_input_delay [get_ports clk]
    set_propagated_clock [all_clocks]
    read_parasitics -format spef [glob outputs/*spef*.$corner]

    check_timing > reports/pt_${name}_check.rpt
    report_annotated_parasitics > reports/pt_${name}_annotation.rpt
    report_timing -delay_type $corner -max_paths 5 -slack_lesser_than 100 > reports/pt_${name}.rpt
    report_constraint -all_violators > reports/pt_${name}_violators.rpt
}
exit
