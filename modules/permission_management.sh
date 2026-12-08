
#!/bin/bash

# PERMISSION MANAGEMENT MODULE

mkdir -p reports

while true
do
    echo ""
    echo "=========================================="
    echo "          PERMISSION MANAGEMENT"
    echo "=========================================="

    echo "1. View File Permission"
    echo "2. View Detailed File Information"
    echo "3. Change Permission to 644"
    echo "4. Change Permission to 755"
    echo "5. Change Permission to 600"
    echo "6. Save Permission Report"
    echo "0. Back to Main Menu"

    echo "=========================================="

    read -p "Enter your choice: " choice

    case "$choice" in

        1)
            read -p "Enter file or folder path: " file

            if [ -e "$file" ]
            then
                echo ""
                echo "File Permission:"
                ls -ld "$file"
            else
                echo "File or folder not found!"
            fi
            ;;

        2)
            read -p "Enter file or folder path: " file

            if [ -e "$file" ]
            then
                echo ""
                echo "Detailed File Information:"
                stat "$file"
            else
                echo "File or folder not found!"
            fi
            ;;

        3)
            read -p "Enter file path: " file

            if [ -f "$file" ]
            then
                ls -l "$file"
                read -p "Apply permission 644? (y/n): " confirm

                if [ "$confirm" = "y" ] || [ "$confirm" = "Y" ]
                then
                    chmod 644 "$file"
                    echo "Permission changed to 644."
                    ls -l "$file"
                else
                    echo "Permission change cancelled."
                fi
            else
                echo "File not found!"
            fi
            ;;

        4)
            read -p "Enter file or folder path: " file

            if [ -e "$file" ]
            then
                ls -ld "$file"
                read -p "Apply permission 755? (y/n): " confirm

                if [ "$confirm" = "y" ] || [ "$confirm" = "Y" ]
                then
                    chmod 755 "$file"
                    echo "Permission changed to 755."
                    ls -ld "$file"
                else
                    echo "Permission change cancelled."
                fi
            else
                echo "File or folder not found!"
            fi
            ;;

        5)
            read -p "Enter file path: " file

            if [ -f "$file" ]
            then
                ls -l "$file"
                read -p "Apply permission 600? (y/n): " confirm

                if [ "$confirm" = "y" ] || [ "$confirm" = "Y" ]
                then
                    chmod 600 "$file"
                    echo "Permission changed to 600."
                    ls -l "$file"
                else
                    echo "Permission change cancelled."
                fi
            else
                echo "File not found!"
            fi
            ;;

        6)
            report="reports/permission_report_$(date +%Y%m%d_%H%M%S).txt"

            {
                echo "PERMISSION MANAGEMENT REPORT"
                echo "Date: $(date)"
                echo ""
                echo "Current User:"
                whoami
                echo ""
                echo "Project Folder Permissions:"
                ls -ld .
                echo ""
                echo "Files and Folders:"
                ls -l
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
