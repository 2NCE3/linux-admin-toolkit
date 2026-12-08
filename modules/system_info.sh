
#!/bin/bash

# SYSTEM INFORMATION MODULE

mkdir -p reports

show_information()
{
    echo "=========================================="
    echo "          SYSTEM INFORMATION"
    echo "=========================================="

    echo ""
    echo "1. Operating System:"
    grep PRETTY_NAME /etc/os-release

    echo ""
    echo "2. OS Version:"
    grep VERSION_ID /etc/os-release

    echo ""
    echo "3. Hostname:"
    hostname

    echo ""
    echo "4. Current User:"
    whoami

    echo ""
    echo "5. User ID:"
    id

    echo ""
    echo "6. Kernel Version:"
    uname -r

    echo ""
    echo "7. System Architecture:"
    uname -m

    echo ""
    echo "8. CPU Processing Units:"
    nproc

    echo ""
    echo "9. System Uptime:"
    uptime -p

    echo ""
    echo "10. Last Boot Time:"
    uptime -s

    echo ""
    echo "11. Logged-in Users:"
    who

    echo ""
    echo "12. Current Date and Time:"
    date

    echo ""
    echo "=========================================="
}

while true
do
    echo ""
    echo "=========================================="
    echo "       SYSTEM INFORMATION MENU"
    echo "=========================================="

    echo "1. View System Information"
    echo "2. Save Information to Report"
    echo "0. Back to Main Menu"

    echo "=========================================="

    read -p "Enter your choice: " choice

    case "$choice" in

        1)
            show_information
            ;;

        2)
            report="reports/system_info_$(date +%Y%m%d_%H%M%S).txt"

            show_information > "$report"

            if [ -f "$report" ]
            then
                echo ""
                echo "Report saved successfully!"
                echo "Location: $report"
                echo ""
                cat "$report"
            else
                echo "Report could not be created."
            fi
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
