#!/usr/bin/env tclsh
puts {Project flow will be executed as follows:
 1) RTL Verification
 1b) RTL check against MATLAB results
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
# 1b) RTL check against the MATLAB results (bonus)
#     Runs tb/TB_matlab.v with the packets made by MATLAB
#     and compares the RTL output with the MATLAB expected output.
#     To make new vectors, run matlab/verify_rtl.m (see matlab/README.md)
#########################################

puts {
---------------------------------
1b) RTL check against MATLAB results...
---------------------------------}
flush stdout

set exp_file ./vectors/expected/expected.txt
set rtl_file ./vectors/rtl_output/rtl_output.txt
file delete -force $rtl_file
file mkdir ./sim/logs

set status [catch {
    if {![file exists ./sim/work]} { exec vlib ./sim/work }
    exec vlog -work ./sim/work ./rtl/transmitter.v ./rtl/receiver.v ./tb/TB_matlab.v |& tee ./sim/logs/matlab_check.log >@ stdout
    exec vsim -c -lib ./sim/work TB_matlab -do "run -all; quit -f" |& tee -a ./sim/logs/matlab_check.log >@ stdout
} result]
flush stdout
if {$status != 0 || ![file exists $rtl_file]} {
    puts "ERROR: TB_matlab simulation failed! See sim/logs/matlab_check.log"
    puts $result
    exit 1
}

# Read both files, one packet per line
set f [open $exp_file]; set expected [split [string trim [read $f]] "\n"]; close $f
set f [open $rtl_file]; set rtl      [split [string trim [read $f]] "\n"]; close $f
if {[llength $rtl] != [llength $expected]} {
    puts "ERROR: expected [llength $expected] packets, RTL gave [llength $rtl]"
    exit 1
}

# Compare every character, except '-' (not compared, see matlab/README.md)
set names {"Clean packets (all payloads)" "Header 1-bit errors" "Header 2-bit errors" \
           "Payload 1-bit errors" "Payload 2-bit errors"}
set sizes {2048 15 105 30 210}
set i 0
set total_fail 0

set log [open ./sim/logs/matlab_check.log a]     

foreach name $names size $sizes {
    set pass 0
    for {set n 0} {$n < $size} {incr n; incr i} {
        set e [string trim [lindex $expected $i]]
        set r [string trim [lindex $rtl $i]]
        set ok [expr {[string length $e] == [string length $r]}]
        for {set c 0} {$ok && $c < [string length $e]} {incr c} {
            set ch [string index $e $c]
            if {$ch ne "-" && $ch ne [string index $r $c]} { set ok 0 }
        }
        if {$ok} { incr pass } elseif {$total_fail < 5} {
            puts "Packet [expr {$i + 1}] ($name)\n  expected $e\n  RTL      $r"
        }
        if {!$ok} { incr total_fail }
    }
    puts [format "%-30s %4d / %4d passed" $name $pass $size]
    puts $log [format "%-30s %4d / %4d passed" $name $pass $size]
}
if {$total_fail > 0} {
    puts "ERROR: $total_fail packets do not match the MATLAB results!"
    puts $log "ERROR: $total_fail packets do not match the MATLAB results!"  
    close $log
    exit 1
}

set msg {---------------------------------
RTL matches the MATLAB results!
---------------------------------}
puts $msg
puts $log $msg                                                    
close $log     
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

cd ../
puts "Moved current directroy to [pwd]"
flush stdout

puts {---------------------------------
Gate-Level Simulation completed successfully!
---------------------------------}
flush stdout

#########################################

puts {
---------------------------------
5)Placing and Routing ...
---------------------------------}
flush stdout

cd ./pnr
puts "Moved current directroy to [pwd]"
flush stdout

source ./run_pnr.tcl


puts {---------------------------------
Placing and Routing completed successfully!
---------------------------------}
flush stdout



