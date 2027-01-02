# make names consistent between the netlist and the SPEF
change_names -rules verilog -hierarchy

write_verilog -no_core_filler_cells outputs/hamming_transeiver_pnr.v

extract_rc -coupling_cap
write_parasitics -format SPEF -output outputs/hamming_transeiver.spef

write_sdc outputs/hamming_transeiver_pnr.sdc
write_sdf outputs/hamming_transeiver_pnr.sdf

# extra numbers for your report
report_area > reports/final_area.rpt
report_power > reports/final_power.rpt

save_mw_cel -as export_done
set_write_stream_options -map_layer /home/ahesham/Desktop/Teaching/ref_flow_test/standard_cell_libraries/NangateOpenCellLibrary_PDKv1_3_v2010_12/tech/strmout/FreePDK45_10m_gdsout.map
write_stream -format gds -cells hamming_transeiver outputs/hamming_transeiver.gds
