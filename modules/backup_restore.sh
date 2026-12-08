
#!/bin/bash

# BACKUP AND RESTORE MODULE

mkdir -p backups reports

while true
do
    echo ""
    echo "=========================================="
    echo "           BACKUP AND RESTORE"
    echo "=========================================="

    echo "1. Create Backup"
    echo "2. View Available Backups"
    echo "3. View Backup Contents"
    echo "4. Restore Backup"
    echo "5. Save Backup Report"
    echo "0. Back to Main Menu"

    echo "=========================================="

    read -p "Enter your choice: " choice

    case "$choice" in

        1)
            read -p "Enter folder path to backup: " folder

            if [ -d "$folder" ]
            then
                backup="backups/backup_$(date +%Y%m%d_%H%M%S).tar.gz"

                tar -czf "$backup" -C "$(dirname "$folder")" "$(basename "$folder")"

                if [ $? -eq 0 ]
                then
                    echo "Backup created successfully!"
                    echo "Location: $backup"
                else
                    echo "Backup failed!"
                fi
            else
                echo "Folder not found!"
            fi
            ;;

        2)
            echo ""
            echo "Available Backups:"
            ls -lh backups/*.tar.gz 2>/dev/null

            if [ $? -ne 0 ]
            then
                echo "No backup available."
            fi
            ;;

        3)
            read -p "Enter backup file name: " backup

            if [ -f "backups/$backup" ]
            then
                echo ""
                echo "Backup Contents:"
                tar -tzf "backups/$backup"
            else
                echo "Backup file not found!"
            fi
            ;;

        4)
            read -p "Enter backup file name: " backup
            read -p "Enter restore destination folder: " destination

            if [ -f "backups/$backup" ]
            then
                if [ -e "$destination" ]
                then
                    echo "Destination already exists!"
                else
                    mkdir -p "$destination"

                    tar -xzf "backups/$backup" -C "$destination"

                    echo "Backup restored successfully!"
                    echo "Restored location: $destination"
                fi
            else
                echo "Backup file not found!"
            fi
            ;;

        5)
            report="reports/backup_report_$(date +%Y%m%d_%H%M%S).txt"

            {
                echo "BACKUP MANAGEMENT REPORT"
                echo "Date: $(date)"
                echo ""
                echo "Available Backups:"
                ls -lh backups/*.tar.gz 2>/dev/null
            } > "$report"

            echo ""
            echo "Report saved successfully!"
            echo "Location: $report"
            ;;

        0)
            echo "Returning to Main Menu..."
            break
            ;;

        *)
            echo "Invalid Choice! Please try again."
            ;;

    esac
done
