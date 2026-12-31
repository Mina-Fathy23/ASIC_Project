
# ==========================================
# HAMMING TRANSCEIVER - AUTOMATED PnR
# ==========================================

# Get the PnR directory
set PNR_DIR [file normalize [file dirname [info script]]]

# Get project directories
set PROJECT_DIR [file dirname $PNR_DIR]
set SOURCE_DIR "$PROJECT_DIR/syn/netlist"
set INPUT_DIR "$PNR_DIR/inputs"
set OUTPUT_DIR "$PNR_DIR/outputs"
set REPORT_DIR "$PNR_DIR/reports"
set SCRIPT_DIR "$PNR_DIR/scripts"

puts "======================================"
puts "HAMMING TRANSCEIVER PnR"
puts "======================================"

# 1. Check input files
if {![file exists "$SOURCE_DIR/hamming_transeiver.v"]} {
    error "Verilog netlist not found!"
}

if {![file exists "$SOURCE_DIR/hamming_transeiver.sdc"]} {
    error "SDC file not found!"
}

if {![file exists "$SCRIPT_DIR/run_all.tcl"]} {
    error "run_all.tcl not found!"
}

# 2. Create folders
file mkdir $INPUT_DIR
file mkdir $OUTPUT_DIR
file mkdir $REPORT_DIR

# 3. Copy input files
puts "Copying input files..."

file copy -force \
    "$SOURCE_DIR/hamming_transeiver.v" \
    "$INPUT_DIR/hamming_transeiver.v"

file copy -force \
    "$SOURCE_DIR/hamming_transeiver.sdc" \
    "$INPUT_DIR/hamming_transeiver.sdc"

puts "Input files copied."

# 4. Run IC Compiler
puts "Starting IC Compiler..."

cd $PNR_DIR

if {[catch {
    exec icc_shell -f scripts/run_all.tcl >@ stdout 2>@ stderr
} result]} {
    error "IC Compiler failed: $result"
}

puts "IC Compiler finished."

# 5. Run PrimeTime
if {[file exists "$SCRIPT_DIR/pt_sta.tcl"]} {

    puts "Starting PrimeTime..."

    if {[catch {
        exec pt_shell -f scripts/pt_sta.tcl >@ stdout 2>@ stderr
    } result]} {
        error "PrimeTime failed: $result"
    }

    puts "PrimeTime finished."

} else {
    puts "WARNING: pt_sta.tcl not found. PrimeTime skipped."
}

puts "======================================"
puts "PnR PROCESS FINISHED"
puts "======================================"
puts "Outputs: $OUTPUT_DIR"
puts "Reports: $REPORT_DIR"
