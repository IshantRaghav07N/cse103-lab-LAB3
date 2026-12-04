
#!/bin/bash

echo "===== SYSTEM REPORT ====="

echo ""
echo "Date and Time:"
date

echo ""
echo "System Uptime:"
uptime

echo ""
echo "CPU Information:"
lscpu | grep "Model name" | head -1

echo ""
echo "Memory Usage:"
free -h

echo ""
echo "Disk Usage:"
df -h /

echo ""
echo "Top 5 Processes:"
ps -eo pid,comm,%cpu,%mem --sort=-%cpu | head -6

echo ""
echo "===== REPORT COMPLETE ====="
