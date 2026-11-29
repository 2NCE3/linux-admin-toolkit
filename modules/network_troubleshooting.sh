#!/bin/bash

echo "================================"
echo "      NETWORK TROUBLESHOOTING"
echo "================================"

echo "1. Check IP Address"
echo "2. Check Gateway"
echo "3. Test Internet Connection"
echo "4. Test DNS"
echo "0. Back"

read -p "Enter your choice: " choice

case "$choice" in

    1)
        ip -brief address
        ;;

    2)
        ip route
        ;;

    3)
        read -p "Enter hostname: " host

        if [ -n "$host" ]
        then
            ping -c 4 "$host"
        else
            echo "Hostname cannot be empty."
        fi
        ;;

    4)
        read -p "Enter domain name: " domain

        if [ -n "$domain" ]
        then
            getent hosts "$domain"
        else
            echo "Domain cannot be empty."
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
