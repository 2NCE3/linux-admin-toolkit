#!/bin/bash

mkdir -p reports

report="reports/health_report_$(date +%Y%m%d_%H%M%S).txt"

echo "LINUX SYSTEM HEALTH REPORT" > "$report"

echo "" >> "$report"
echo "Date and Time:" >> "$report"
date >> "$report"

echo "" >> "$report"
echo "Hostname:" >> "$report"
hostname >> "$report"

echo "" >> "$report"
echo "Operating System:" >> "$report"
grep PRETTY_NAME /etc/os-release >> "$report"

echo "" >> "$report"
echo "CPU Information:" >> "$report"
lscpu | grep "Model name" >> "$report"

echo "" >> "$report"
echo "RAM Information:" >> "$report"
free -h >> "$report"

echo "" >> "$report"
echo "Disk Information:" >> "$report"
df -h >> "$report"

echo "" >> "$report"
echo "System Uptime:" >> "$report"
uptime -p >> "$report"

echo "" >> "$report"
echo "Current User:" >> "$report"
whoami >> "$report"

echo "================================"
echo "Report Created Successfully!"
echo "Report Location: $report"
echo "================================"

cat "$report"

read -p "Press Enter to return..."
