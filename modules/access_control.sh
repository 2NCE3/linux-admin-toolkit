
#!/bin/bash

# USER ACCESS CONTROL MODULE

mkdir -p reports

while true
do
    echo ""
    echo "=========================================="
    echo "           USER ACCESS CONTROL"
    echo "=========================================="

    echo "1. View Current User Information"
    echo "2. Check Another User Information"
    echo "3. View File Owner and Permission"
    echo "4. Check Read Permission"
    echo "5. Check Write Permission"
    echo "6. Check Execute Permission"
    echo "7. Save Access Control Report"
    echo "0. Back to Main Menu"

    echo "=========================================="

    read -p "Enter your choice: " choice

    case "$choice" in

        1)
            echo ""
            echo "Current User Information:"
            echo "Username: $(whoami)"
            echo "User ID: $(id -u)"
            echo "Groups: $(groups)"
            ;;

        2)
            read -p "Enter username: " username

            if id "$username" >/dev/null 2>&1
            then
                echo ""
                echo "User Information:"
                id "$username"
            else
                echo "User not found!"
            fi
            ;;

        3)
            read -p "Enter file or folder path: " file

            if [ -e "$file" ]
            then
                echo ""
                echo "Owner and Permission:"
                ls -ld "$file"
            else
                echo "File or folder not found!"
            fi
            ;;

        4)
            read -p "Enter file path: " file

            if [ -f "$file" ]
            then
                if [ -r "$file" ]
                then
                    echo "Read Permission: Allowed"
                else
                    echo "Read Permission: Denied"
                fi
            else
                echo "File not found!"
            fi
            ;;

        5)
            read -p "Enter file path: " file

            if [ -f "$file" ]
            then
                if [ -w "$file" ]
                then
                    echo "Write Permission: Allowed"
                else
                    echo "Write Permission: Denied"
                fi
            else
                echo "File not found!"
            fi
            ;;

        6)
            read -p "Enter file path: " file

            if [ -f "$file" ]
            then
                if [ -x "$file" ]
                then
                    echo "Execute Permission: Allowed"
                else
                    echo "Execute Permission: Denied"
                fi
            else
                echo "File not found!"
            fi
            ;;

        7)
            report="reports/access_control_report_$(date +%Y%m%d_%H%M%S).txt"

            {
                echo "USER ACCESS CONTROL REPORT"
                echo "Date: $(date)"
                echo ""
                echo "Current User:"
                whoami
                echo ""
                echo "User ID:"
                id -u
                echo ""
                echo "User Groups:"
                groups
                echo ""
                echo "Project Folder Permission:"
                ls -ld .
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
