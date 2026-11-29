#!/usr/bin/env bash
# Author: Vaibhav Rai (Roll No: 2601730412)
# Description: System information report script

echo "Name: Vaibhav Rai | Roll No: 2601730412 | Date: $(date '+%Y-%m-%d %H:%M:%S')"
echo "CPU Model: $(awk -F': ' '/model name/ {print $2; exit}' /proc/cpuinfo)"
echo "CPU Cores: $(lscpu | awk -F': ' '/^CPU\(s\):/ {print $2; exit}')"
free -h | awk 'NR==2 {print "Memory Total: " $2 " | Used: " $3}'
echo "Top 3 Processes by CPU:"
ps -eo pid,comm,%cpu --no-headers | sort -k3 -nr | head -n 3
echo "Report generated successfully."
