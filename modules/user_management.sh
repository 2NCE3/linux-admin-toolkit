#!/bin/bash

echo "================================"
echo "        USER MANAGEMENT"
echo "================================"

echo "1. Show Current User"
echo "2. Show All Users"
echo "3. Check Username"
echo "4. Create New User"
echo "0. Back"

read -p "Enter your choice: " choice

case "$choice" in

    1)
        whoami
        ;;

    2)
        cut -d: -f1 /etc/passwd
        ;;

    3)
        read -p "Enter username: " username

        if id "$username"
        then
            echo "User exists."
        else
            echo "User does not exist."
        fi
        ;;

    4)
        read -p "Enter new username: " username

        if id "$username" >/dev/null 2>&1
        then
            echo "Username already exists."
        else
            read -p "Type YES to create user: " confirm

            if [ "$confirm" = "YES" ]
            then
                sudo adduser "$username"
            else
                echo "Cancelled."
            fi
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
