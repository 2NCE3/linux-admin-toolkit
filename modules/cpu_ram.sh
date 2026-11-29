#!/bin/bash

echo "================================"
echo "       CPU AND RAM MONITOR"
echo "================================"

echo "CPU Model:"
lscpu | grep "Model name"

echo ""
echo "Number of CPU Units:"
nproc

echo ""
echo "RAM Usage:"
free -h

echo ""
echo "System Uptime:"
uptime -p

echo "================================"

read -p "Press Enter to return..."
