#!/bin/bash

echo "================================"
echo "        DISK USAGE MONITOR"
echo "================================"

echo "Disk Space:"
df -h

echo ""
echo "Disk Partition:"
lsblk

echo ""
read -p "Enter folder path to check size: " folder

if [ -d "$folder" ]
then
    du -sh "$folder"
else
    echo "Folder not found."
fi

echo "================================"

read -p "Press Enter to return..."
