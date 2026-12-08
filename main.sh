
#!/bin/bash

# LINUX SYSTEM ADMINISTRATION TOOLKIT
# MAIN MENU

mkdir -p modules backups reports logs screenshots

LOG_FILE="logs/toolkit.log"

while true
do
    clear

    echo "=================================================="
    echo "       LINUX SYSTEM ADMINISTRATION TOOLKIT"
    echo "=================================================="
    echo ""
    echo "              MAIN MENU"
    echo "--------------------------------------------------"

    echo " 1. System Information"
    echo " 2. CPU and RAM Monitoring"
    echo " 3. Disk Usage Monitoring"
    echo " 4. User Management"
    echo " 5. Process Management"
    echo " 6. File and Directory Management"
    echo " 7. Backup and Restore"
    echo " 8. Log Monitoring"
    echo " 9. Network Information"
    echo "10. System Health Report"
    echo "11. Permission Management"
    echo "12. User Access Control"
    echo "13. Basic Security Check"
    echo "14. Network Troubleshooting"

    echo "--------------------------------------------------"
    echo "15. View Activity Log"
    echo "16. About Project"
    echo " 0. Exit"
    echo "=================================================="

    read -p "Enter your choice: " choice

    case "$choice" in

        1)
            bash modules/system_info.sh
            ;;

        2)
            bash modules/cpu_ram.sh
            ;;

        3)
            bash modules/disk_usage.sh
            ;;

        4)
            bash modules/user_management.sh
            ;;

        5)
            bash modules/process_management.sh
            ;;

        6)
            bash modules/file_management.sh
            ;;

        7)
            bash modules/backup_restore.sh
            ;;

        8)
            bash modules/log_monitoring.sh
            ;;

        9)
            bash modules/network_info.sh
            ;;

        10)
            bash modules/health_report.sh
            ;;

        11)
            bash modules/permission_management.sh
            ;;

        12)
            bash modules/access_control.sh
            ;;

        13)
            bash modules/security_check.sh
            ;;

        14)
            bash modules/network_troubleshooting.sh
            ;;

        15)
            echo ""
            echo "=========================================="
            echo "         TOOLKIT ACTIVITY LOG"
            echo "=========================================="

            if [ -f "$LOG_FILE" ]
            then
                cat "$LOG_FILE"
            else
                echo "No activity recorded yet."
            fi

            echo ""
            read -p "Press Enter to continue..."
            ;;

        16)
            echo ""
            echo "=========================================="
            echo "         ABOUT THIS PROJECT"
            echo "=========================================="
            echo ""
            echo "Project Title:"
            echo "Linux System Administration Toolkit"
            echo ""
            echo "Developed Using:"
            echo "Bash Shell Scripting"
            echo ""
            echo "Platform:"
            echo "Linux Ubuntu"
            echo ""
            echo "Project Purpose:"
            echo "To perform basic Linux system administration"
            echo "tasks using a menu-driven shell script."
            echo ""
            echo "Total Modules: 14"
            echo ""
            read -p "Press Enter to continue..."
            ;;

        0)
            echo ""
            echo "Thank you for using the toolkit."
            echo "Exiting..."
            exit 0
            ;;

        *)
            echo ""
            echo "Invalid Choice! Please try again."
            sleep 2
            continue
            ;;
    esac

    echo "$(date) - Selected option: $choice" >> "$LOG_FILE"

    echo ""
    read -p "Press Enter to return to Main Menu..."

done
