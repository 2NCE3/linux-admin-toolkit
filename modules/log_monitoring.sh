#!/bin/bash

echo "================================"
echo "        LOG MONITORING"
echo "================================"

echo "1. Show Recent System Logs"
echo "2. Show Error Logs"
echo "3. Search Log"
echo "0. Back"

read -p "Enter your choice: " choice

case "$choice" in

    1)
        journalctl -n 20 --no-pager
        ;;

    2)
        journalctl -p err -n 20 --no-pager
        ;;

    3)
        read -p "Enter search word: " word

        if [ -f /var/log/syslog ]
        then
            grep -i "$word" /var/log/syslog | tail -n 20
        else
            echo "System log file not found."
        fi
        ;;

    0)
        echo "Returning..."
        ;;

    *)
        echo "Invalid Choice!"
        ;;

esac

read -p "Press Enter to return..."
