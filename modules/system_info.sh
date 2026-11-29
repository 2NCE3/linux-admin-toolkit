#!/bin/bash

echo "================================"
echo "       SYSTEM INFORMATION"
echo "================================"

echo "Operating System:"
grep PRETTY_NAME /etc/os-release

echo ""
echo "Hostname:"
hostname

echo ""
echo "Current User:"
whoami

echo ""
echo "Kernel Version:"
uname -r

echo ""
echo "System Architecture:"
uname -m

echo ""
echo "Date and Time:"
date

echo "================================"

read -p "Press Enter to return..."
