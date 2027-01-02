# Gate-level simulation with SDFMAX
onerror {resume}

#On Windows and the project folder is on desktop
#set project_dir "C:/Users/$::env(USERNAME)/Desktop/ASIC_Project"

#On linux machine and running the project.tcl file
set project_dir "[pwd]"
cd $project_dir


if {[file exists work]} { file delete -force work }
vlib work

vlog -timescale 1ns/1ps +define+TETRAMAX NangateOpenCellLibrary.v
vlog -timescale 1ns/1ps hamming_transeiver.v
vlog -timescale 1ns/1ps TB.v


#GUI verison
#vsim -voptargs="+acc" -sdfmax /tb_hamming_project/top_dut=hamming_transeiver.sdf work.tb_hamming_project -do "add wave -r /*; run -all"
#add wave -r /*; run -all; quit -f;

vsim -onfinish exit -voptargs="+acc" -sdfmax /tb_hamming_project/top_dut=hamming_transeiver.sdf work.tb_hamming_project
add wave -r /*
run -all
quit -f