
#!/bin/bash

# USER MANAGEMENT MODULE

mkdir -p reports

while true
do
    echo ""
    echo "=========================================="
    echo "            USER MANAGEMENT"
    echo "=========================================="

	echo "1. View Current User"
	echo "2. List All Users"
	echo "3. Search User Information"
	echo "4. View User Groups"
	echo "5. Create New User"
	echo "6. Delete User"
	echo "7. Save User Report"
	echo "0. Back to Main Menu"

    echo "=========================================="

    read -p "Enter your choice: " choice

    case "$choice" in

        1)
            echo ""
            echo "Current Username:"
            whoami

            echo ""
            echo "User ID:"
            id -u
            ;;

        2)
            echo ""
            echo "System User List:"
            cut -d: -f1 /etc/passwd
            ;;

        3)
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

        4)
            read -p "Enter username: " username

            if id "$username" >/dev/null 2>&1
            then
                echo ""
                echo "Groups:"
                groups "$username"
            else
                echo "User not found!"
            fi
            ;;

        5)
            read -p "Enter new username: " username

            if [[ ! "$username" =~ ^[a-z_][a-z0-9_-]*[$]?$ ]]
            then
                echo "Invalid username!"
            elif id "$username" >/dev/null 2>&1
            then
                echo "Username already exists!"
            else
                echo ""
                echo "Creating new user..."
                sudo adduser "$username"
            fi
            ;;

 
        6)
            read -p "Enter username to delete: " username

            if [ "$username" = "root" ] || [ "$username" = "$(whoami)" ]
            then
                echo "This user cannot be deleted!"

            elif id "$username" >/dev/null 2>&1
            then
                echo ""
                echo "User found: $username"
                read -p "Are you sure you want to delete this user? (y/n): " confirm

                if [ "$confirm" = "y" ] || [ "$confirm" = "Y" ]
                then
                    sudo deluser "$username"
                    echo "User deletion command completed."
                else
                    echo "User deletion cancelled."
                fi
            else
                echo "User not found!"
            fi
            ;;
       
	7)
            report="reports/user_report_$(date +%Y%m%d_%H%M%S).txt"

            {
                echo "USER MANAGEMENT REPORT"
                echo "Date: $(date)"
                echo ""
                echo "Current User:"
                whoami
                echo ""
                echo "System User List:"
                cut -d: -f1 /etc/passwd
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
