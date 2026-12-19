# Gate-level simulation with SDFMAX
onerror {resume}

set project_dir "C:/Users/$::env(USERNAME)/Desktop/ASIC_Project/gls"
cd $project_dir


if {[file exists /gls/work]} { file delete -force gls/work }
vlib gls/work

vlog -timescale 1ns/1ps +define+TETRAMAX pdk/NangateOpenCellLibrary.v
vlog -timescale 1ns/1ps syn/netlist/hamming_transeiver.v
vlog -timescale 1ns/1ps tb/TB.v

vsim -voptargs="+acc" -sdfmax /tb_hamming_project/top_dut=hamming_transeiver.sdf work.tb_hamming_project -do "add wave -r /*; run -all"