#!/bin/bash

echo "================================"
echo "       PROCESS MANAGEMENT"
echo "================================"

echo "1. Show All Processes"
echo "2. Show Top CPU Processes"
echo "3. Show Current User Processes"
echo "0. Back"

read -p "Enter your choice: " choice

case "$choice" in

    1)
        ps -e
        ;;

    2)
        ps aux --sort=-%cpu | head -n 11
        ;;

    3)
        ps -u "$USER"
        ;;

    0)
        echo "Returning..."
        ;;

    *)
        echo "Invalid Choice!"
        ;;

esac

read -p "Press Enter to return..."
