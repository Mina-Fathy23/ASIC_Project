# RTL Verification on Modelsim

#onerror {quit -f -code 1}
#onbreak {resume}
#onerror {resume}


set project_dir "[pwd]"
cd $project_dir

if {[file exists work]} { file delete -force work }
vlib work

vlog -timescale 1ns/1ps transmitter.v
vlog -timescale 1ns/1ps receiver.v
vlog -timescale 1ns/1ps hamming_transeiver.v
vlog -timescale 1ns/1ps TB.v


# GUI version - RTL simulation
vsim -gui -onfinish exit -voptargs="+acc" work.tb_hamming_project
add wave -r /*; run -all;
# quit -f;

#vsim -onfinish exit -voptargs="+acc" -sdfmax /tb_hamming_project/top_dut=hamming_transeiver.sdf work.tb_hamming_project
#add wave -r /*
#run -all
#quit -f