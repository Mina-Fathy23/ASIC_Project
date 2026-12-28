#!/usr/bin/env tclsh
puts {Project flow will be executed as follows:
 1) RTL Verification
 2) Synthesis
 3) Formal verification ##needs internet access##
 4) Gate Level Simulation
 5) Placing and Rounting}

puts {
--------------------------
1) RTL Verification ...
----------------------------}
flush stdout
cd ./tb
puts "Moved current directroy to [pwd]"
flush stdout

# Remove existing files before copying

foreach file {
    ./hamming_transeiver.v
    ./transmitter.v
    ./receiver.v
} {
    if {[file exists $file]} {
        file delete -force $file
        puts "Deleted existing file: $file"
    }
}

file copy ../rtl/hamming_transeiver.v ./hamming_transeiver.v
file copy ../rtl/transmitter.v ./transmitter.v
file copy ../rtl/receiver.v ./receiver.v


file delete -force ./logs
file mkdir ./logs
puts "Created logs folder in tb folder succesfully!"
flush stdout
puts "Opennig ModelSIM simulation..."
flush stdout
set status [catch {
    exec vsim -c -do run_sim.do |& tee ./logs/sim.log >@ stdout
} result]
flush stdout
if {$status != 0} {
    puts "ERROR: RTL-Verification Simulation failed!"
    puts $result
    exit 1
}


puts {----------------------------
Verifiction done successfully!
      Check TB folder
----------------------------}
cd ../

puts "Moved current directroy to [pwd]"
flush stdout

#########################################

puts {
--------------------------
2) Starting Synthesis ...
----------------------------}
flush stdout

file delete -force ./syn/logs
file mkdir ./syn/logs
puts "Created logs folder in syn folder succesfully!"
flush stdout

puts "Opennig Design compiler and starting synthesis..."
flush stdout

set status [catch {
     exec bash -o pipefail -c {
        dc_shell -f ./syn/scripts/syn.tcl 2>&1 | tee ./syn/logs/syn.log
    } >@stdout 2>@stderr
} result]
flush stdout

if {$status != 0} {
    puts "ERROR: Synthesis failed!"
    puts $result
    exit 1
}

puts {----------------------------
Synthesis done successfully!
      Check syn folder
----------------------------}
flush stdout

#########################################

puts {
---------------------------------
3)Starting Formal Verification...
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

set status [catch {
     exec bash -o pipefail -c {
        fm_shell -f ./scripts/fm_run.tcl 2>&1 | tee ./logs/formal.log
    } >@stdout 2>@stderr
} result]
flush stdout

if {$status != 0} {
    puts "ERROR: Formality failed!"
    puts $result
    exit 1
}


puts {---------------------------------
Formality done successfully!!
---------------------------------}

cd ../
puts "Moved current directroy to [pwd]"
flush stdout

#####################################

puts {
---------------------------------
4)Gate Level Simulation...
---------------------------------}
flush stdout
cd ./gls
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
