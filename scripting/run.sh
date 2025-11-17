#!/usr/bin/bash


REPORT="timing_report.txt"
CLEAN="clean_report.txt"
TEMP="violations.txt"
CMDS="buffer_commands.txt"
TH=0.10

echo "===================================="
echo "     SIGNAL INTEGRITY ANALYSIS      "
echo "===================================="
echo "Threshold Noise: $TH ns"
echo ""

# STEP 1: Extract only lines with Crosstalk using grep & pipes
echo "[1] Extracting Crosstalk lines..."
grep "Crosstalk" $REPORT > raw.txt
cat raw.txt

# STEP 2: Clean unwanted text using sed script
echo ""
echo "[2] Cleaning report using SED..."
sed -f clean.sed raw.txt > $CLEAN
cat $CLEAN

# STEP 3: Detect violations using AWK
echo ""
echo "[3] Running AWK to detect violations..."
awk -v th=$TH -f parse.awk $CLEAN | tee $TEMP

# STEP 4: Generate buffer commands using PERL
echo ""
echo "[4] Generating buffer insertion commands..."
perl generate.pl $TEMP > $CMDS
cat $CMDS

# STEP 5: Final report
echo ""
echo "===================================="
echo "            FINAL REPORT            "
echo "===================================="
violations=$(wc -l < $TEMP)
echo "Total Violations Detected: $violations"
echo ""
echo "Nets Requiring Buffer Insertion:"
awk '{print $1}' $TEMP
echo ""
echo "Generated Commands:"
cat $CMDS
echo ""
echo "=========== PROCESS COMPLETE =========="


