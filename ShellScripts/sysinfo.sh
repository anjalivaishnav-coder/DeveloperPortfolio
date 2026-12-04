#!/bin/bash
# Author: Anjali Sharma
# Description: Prints a formatted system information report

NAME="Anjali Sharma"
ROLL="2601730237"   # CHECK: must match your college ID card

echo "=============================================="
echo " Name: $NAME | Roll No: $ROLL | Date: $(date)"
echo "=============================================="
echo ""
echo "CPU Model : $(lscpu | grep 'Model name' | sed 's/Model name:[[:space:]]*//')"
echo "CPU Cores : $(nproc)"
echo ""
echo "Memory:"
free -h | awk '/^Mem:/ {print "  Total: " $2 "   Used: " $3}'
echo ""
echo "Top 3 processes by CPU usage:"
ps aux | sort -nrk 3,3 | head -3 | awk '{print "  " $11 "  (CPU: " $3 "%)"}'
echo ""
echo "Report generated successfully."
