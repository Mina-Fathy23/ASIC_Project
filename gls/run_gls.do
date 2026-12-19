# Gate-level simulation with SDFMAX
onerror {resume}

set project_dir "C:/Users/$::env(USERNAME)/Desktop/ASIC_Project/gls"
cd $project_dir


if {[file exists work]} { file delete -force work }
vlib work

vlog -timescale 1ns/1ps +define+TETRAMAX NangateOpenCellLibrary.v
vlog -timescale 1ns/1ps hamming_transeiver.v
vlog -timescale 1ns/1ps TB.v

vsim -voptargs="+acc" -sdfmax /tb_hamming_project/top_dut=hamming_transeiver.sdf work.tb_hamming_project -do "add wave -r /*; run -all"