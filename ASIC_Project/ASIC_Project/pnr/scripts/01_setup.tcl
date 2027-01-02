set P /home/ahesham/Desktop/Teaching/ref_flow_test/standard_cell_libraries/NangateOpenCellLibrary_PDKv1_3_v2010_12
set DB $P/lib/Front_End/Liberty/NLDM
set TOP hamming_transeiver   ;# set to the top module from step 1

set_app_var search_path [list . $DB]
set_app_var target_library NangateOpenCellLibrary_ss0p95vn40c.db
set_app_var link_library [list * NangateOpenCellLibrary_ss0p95vn40c.db]
set_min_library NangateOpenCellLibrary_ss0p95vn40c.db -min_version NangateOpenCellLibrary_ff1p25v0c.db

file delete -force outputs/hamming_lib
create_mw_lib outputs/hamming_lib -open \
    -technology $P/tech/techfile/milkyway/FreePDK45_10m.tf \
    -mw_reference_library $P/lib/Back_End/mdb

import_designs inputs/hamming_transeiver.v -format verilog -top $TOP -cel $TOP

set_tlu_plus_files -max_tluplus $P/tech/rcxt/FreePDK45_10m_Cmax.tlup \
    -min_tluplus $P/tech/rcxt/FreePDK45_10m_Cmin.tlup \
    -tech2itf_map $P/tech/rcxt/FreePDK45_10m.map
check_tlu_plus_files

derive_pg_connection -power_net VDD -power_pin VDD -ground_net VSS -ground_pin VSS -create_ports top
read_sdc inputs/hamming_transeiver.sdc
save_mw_cel -as setup_done
