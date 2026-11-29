#!/bin/bash

echo "================================"
echo "        USER ACCESS CONTROL"
echo "================================"

echo "1. Show Current User ID"
echo "2. Show Current User Groups"
echo "3. Check Another User"
echo "4. Show File Owner"
echo "0. Back"

read -p "Enter your choice: " choice

case "$choice" in

    1)
        id
        ;;

    2)
        groups
        ;;

    3)
        read -p "Enter username: " username

        if id "$username"
        then
            groups "$username"
        else
            echo "User not found."
        fi
        ;;

    4)
        read -p "Enter file path: " file

        if [ -e "$file" ]
        then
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
