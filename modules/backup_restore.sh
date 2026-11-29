#!/bin/bash

mkdir -p backups

echo "================================"
echo "       BACKUP AND RESTORE"
echo "================================"

echo "1. Create Backup"
echo "2. Show Backup Files"
echo "3. Restore Backup"
echo "0. Back"

read -p "Enter your choice: " choice

case "$choice" in

    1)
        read -p "Enter folder path: " folder

        if [ -d "$folder" ]
        then
            name=$(basename "$folder")
            backup="backup_$(date +%Y%m%d_%H%M%S).tar.gz"

            tar -czf "backups/$backup" -C "$(dirname "$folder")" "$name"

            echo "Backup Created Successfully!"
        else
            echo "Folder Not Found!"
        fi
        ;;

    2)
        ls -lh backups
        ;;

    3)
        echo "Available Backup Files:"
        ls backups/*.tar.gz 2>/dev/null

        read -p "Enter backup file name: " archive

        if [ -f "backups/$archive" ]
        then
            if [ -d "restored_files" ]
            then
                echo "restored_files folder already exists."
            else
                mkdir restored_files
                tar -xzf "backups/$archive" -C restored_files
                echo "Restore Completed!"
            fi
        else
            echo "Backup File Not Found!"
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
