#!/bin/bash

echo "================================"
echo "         BASIC SECURITY CHECK"
echo "================================"

echo "1. Check Firewall Status"
echo "2. Show Current User Information"
echo "3. Show Failed Login Messages"
echo "0. Back"

read -p "Enter your choice: " choice

case "$choice" in

    1)
        if command -v ufw >/dev/null 2>&1
        then
            sudo ufw status
        else
            echo "UFW is not installed."
        fi
        ;;

    2)
        whoami
        id
        ;;

    3)
        if [ -f /var/log/auth.log ]
        then
            sudo grep -i "failed" /var/log/auth.log | tail -n 15
        else
            echo "Authentication log not found."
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
