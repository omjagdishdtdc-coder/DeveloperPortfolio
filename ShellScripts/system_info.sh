#!/bin/bash

echo "===== SYSTEM INFORMATION ====="
echo "Username: $(whoami)"
echo "Hostname: $(hostname)"
echo "Date and Time: $(date)"
echo "Operating System:"
cat /etc/os-release | grep PRETTY_NAME
echo "Kernel Version: $(uname -r)"
echo "CPU Information:"
lscpu | grep "Model name"
echo "Memory Information:"
free -h
echo "===== END ====="
