#!/bin/bash
# Author: Khushboo Raghav Roll No. = 2601010038

echo "=========================================="
echo "Name: Khushboo Raghav | Roll No: 2601010038 | Date: $(date)"
echo "=========================================="

echo -e "\n--- CPU Information ---"
lscpu | grep -E "Model name|CPU\(s\):"

echo -e "\n--- Memory Usage ---"
free -h | awk '/Mem:/ {print "Total RAM: " $2 " | Used RAM: " $3}'

echo -e "\n--- Top 3 Processes by CPU Usage ---"
ps -eo pid,comm,%cpu --sort=-%cpu | head -n 4

echo -e "\nReport generated successfully."
