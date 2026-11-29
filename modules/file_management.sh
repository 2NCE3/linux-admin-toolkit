#!/bin/bash

echo "================================"
echo "     FILE MANAGEMENT"
echo "================================"

echo "1. Show Files"
echo "2. Create Folder"
echo "3. Create File"
echo "4. Search File"
echo "5. Show File Information"
echo "0. Back"

read -p "Enter your choice: " choice

case "$choice" in

    1)
        ls -lah
        ;;

    2)
        read -p "Enter folder name: " folder
        mkdir -p "$folder"
        echo "Folder Created."
        ;;

    3)
        read -p "Enter file name: " file
        touch "$file"
        echo "File Created."
        ;;

    4)
        read -p "Enter file name: " file
        find . -name "$file"
        ;;

    5)
        read -p "Enter file path: " file

        if [ -e "$file" ]
        then
            stat "$file"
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
