#!/usr/bin/env tclsh
puts {Project flow will be executed as follows:
 1) Synthesis
 2) Formal verification ##needs internet access##
 3) Gate Level Simulation
 4) Placing and Rounting}

puts {
--------------------------
1) Starting Synthesis ...
----------------------------}
flush stdout

file delete -force ./syn/logs
file mkdir ./syn/logs
puts "Created logs folder in syn folder succesfully!"
flush stdout

puts "Opennig Design compiler and starting synthesis..."
flush stdout
exec bash -o pipefail -c {
    dc_shell -f ./syn/scripts/syn.tcl 2>&1 | tee ./syn/logs/syn.log
}

puts {----------------------------
Synthesis done successfully!
      Check syn folder
----------------------------}
flush stdout

#########################################

puts {
---------------------------------
2)Starting Formal Verification...
---------------------------------}
flush stdout

file delete -force ./formal/logs
file delete -force ./formal/reports
file mkdir ./formal/logs
file mkdir ./formal/reports
puts "Created logs and reports folder in formal folder succesfully!"
flush stdout

cd ./formal

puts "Moved current directroy to [pwd]"
flush stdout
puts "Opennig formality..."
flush stdout
exec bash -o pipefail -c {
    fm_shell -f ./scripts/fm_run.tcl 2>&1 | tee ./logs/formal.log
}

puts {---------------------------------
Formality done successfully!!
---------------------------------}
flush stdout

#####################################

puts {
---------------------------------
3)Gate Level Simulation...
---------------------------------}
flush stdout
cd ../gls
puts "Moved current directroy to [pwd]"
flush stdout

# Remove existing files before copying

foreach file {
    ./hamming_transeiver.v
    ./hamming_transeiver.sdf
    ./NangateOpenCellLibrary.v
    ./TB.v
} {
    if {[file exists $file]} {
        file delete -force $file
        puts "Deleted existing file: $file"
    }
}
file copy ../tb/TB.v ./TB.v
file copy ../syn/netlist/hamming_transeiver.v ./hamming_transeiver.v
file copy ../syn/netlist/hamming_transeiver.sdf ./hamming_transeiver.sdf
file copy /home/standard_cell_libraries/NangateOpenCellLibrary_PDKv1_3_v2010_12/lib/Front_End/Verilog/NangateOpenCellLibrary.v ./NangateOpenCellLibrary.v
puts {Successfully copied all required simulation files: 	
	hamming_transeiver.v,
	hamming_transeiver.sdf,
	NangateOpenCellLibrary.v.}
	
file delete -force ./logs
file mkdir ./logs
puts "Created logs folder in gls folder succesfully!"
flush stdout
puts "Opennig ModelSIM simulation..."
flush stdout
set status [catch {
    exec vsim -c -do run_gls.do |& tee ./logs/gls.log >@ stdout
} result]
flush stdout
if {$status != 0} {
    puts "ERROR: Gate-Level Simulation failed!"
    puts $result
    exit 1
}

puts {---------------------------------
Gate-Level Simulation completed successfully!
---------------------------------}
flush stdout
