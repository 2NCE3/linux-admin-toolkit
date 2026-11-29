#!/bin/bash

echo "================================"
echo "    FILE PERMISSION MANAGEMENT"
echo "================================"

echo "1. View File Permission"
echo "2. Change File Permission"
echo "0. Back"

read -p "Enter your choice: " choice

case "$choice" in

    1)
        read -p "Enter file path: " file

        if [ -e "$file" ]
        then
            ls -l "$file"
        else
            echo "File not found."
        fi
        ;;

    2)
        read -p "Enter file path: " file

        if [ -e "$file" ]
        then
            echo "1. 644"
            echo "2. 755"
            echo "3. 600"

            read -p "Choose permission: " permission

            case "$permission" in
                1) chmod 644 "$file" ;;
                2) chmod 755 "$file" ;;
                3) chmod 600 "$file" ;;
                *) echo "Invalid Choice!" ;;
            esac

            echo "Updated Permission:"
            ls -l "$file"
        else
            echo "File not found."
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
