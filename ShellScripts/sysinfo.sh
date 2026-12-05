#!/bin/bash
# Author: Om Jagdish Behera

echo "=========================================="
echo "       SYSTEM INFORMATION REPORT"
echo "=========================================="
echo "Name: Om Jagdish Behera"
echo "Roll Number: 2601410009"
echo "Date: $(date)"
echo

echo "----- CPU INFORMATION -----"
CPU_MODEL=$(lscpu | awk -F: '/Model name/ {gsub(/^[ \t]+/, "", $2); print $2; exit}')
CPU_CORES=$(lscpu | awk -F: '/Core\(s\) per socket/ {cores=$2} /Socket\(s\)/ {sockets=$2} END {gsub(/[[:space:]]/, "", cores); gsub(/[[:space:]]/, "", sockets); print cores*sockets}')
echo "CPU Model: $CPU_MODEL"
echo "CPU Cores: $CPU_CORES"
echo

echo "----- MEMORY INFORMATION -----"
free -h | awk '/^Mem:/ {print "Total Memory: " $2 "\nUsed Memory: " $3}'
echo

echo "----- TOP 3 PROCESSES BY CPU USAGE -----"
ps -eo pid,comm,%cpu --sort=-%cpu | head -n 4
echo
echo "Report generated successfully."
