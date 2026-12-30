
#!/bin/bash

# Stop if a command fails
set -Eeuo pipefail

# Find the folders
PNR_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_DIR="$(dirname "$PNR_DIR")"

SOURCE_DIR="$PROJECT_DIR/syn/netlist"
INPUT_DIR="$PNR_DIR/inputs"
SCRIPT_DIR="$PNR_DIR/scripts"
OUTPUT_DIR="$PNR_DIR/outputs"
REPORT_DIR="$PNR_DIR/reports"

echo "======================================"
echo "       HAMMING TRANSCEIVER PnR"
echo "======================================"

# 1. Check that the input files exist
if [[ ! -f "$SOURCE_DIR/hamming_transeiver.v" ]]; then
    echo "ERROR: Verilog netlist not found!"
    exit 1
fi

if [[ ! -f "$SOURCE_DIR/hamming_transeiver.sdc" ]]; then
    echo "ERROR: SDC file not found!"
    exit 1
fi

# 2. Check that the main Tcl script exists
if [[ ! -f "$SCRIPT_DIR/run_all.tcl" ]]; then
    echo "ERROR: scripts/run_all.tcl not found!"
    exit 1
fi

# 3. Create the required directories
mkdir -p "$INPUT_DIR" "$OUTPUT_DIR" "$REPORT_DIR"

# 4. Copy the input files
echo "[1/3] Copying input files..."

cp "$SOURCE_DIR/hamming_transeiver.v" "$INPUT_DIR/"
cp "$SOURCE_DIR/hamming_transeiver.sdc" "$INPUT_DIR/"

echo "Input files copied successfully."

# 5. Move to the PnR directory
cd "$PNR_DIR"

# 6. Run IC Compiler
echo "[2/3] Starting IC Compiler..."

if ! command -v icc_shell >/dev/null 2>&1; then
    echo "ERROR: icc_shell was not found."
    exit 1
fi

icc_shell -f scripts/run_all.tcl 2>&1 | tee reports/icc.log

echo "IC Compiler finished."

# 7. Run PrimeTime STA
echo "[3/3] Starting PrimeTime..."

if [[ -f scripts/pt_sta.tcl ]]; then

    if ! command -v pt_shell >/dev/null 2>&1; then
        echo "ERROR: pt_shell was not found."
        exit 1
    fi

    pt_shell -f scripts/pt_sta.tcl 2>&1 | tee reports/pt.log

    echo "PrimeTime finished."

else
    echo "WARNING: pt_sta.tcl not found."
    echo "PnR completed, but PrimeTime was skipped."
fi

echo "======================================"
echo "          PnR PROCESS FINISHED"
echo "======================================"

echo "Outputs are in: $OUTPUT_DIR"
echo "Reports are in: $REPORT_DIR"
