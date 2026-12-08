
#!/bin/bash

# PROCESS MANAGEMENT MODULE

mkdir -p reports

while true
do
    echo ""
    echo "=========================================="
    echo "           PROCESS MANAGEMENT"
    echo "=========================================="

    echo "1. View All Running Processes"
    echo "2. Top 5 CPU Consuming Processes"
    echo "3. Top 5 RAM Consuming Processes"
    echo "4. Search Process by Name"
    echo "5. View Process Details by PID"
    echo "6. Save Process Report"
    echo "0. Back to Main Menu"

    echo "=========================================="

    read -p "Enter your choice: " choice

    case "$choice" in

        1)
            echo ""
            echo "Running Processes:"
            ps -eo pid,comm,stat
            ;;

        2)
            echo ""
            echo "Top 5 CPU Consuming Processes:"
            ps -eo pid,comm,%cpu --sort=-%cpu | grep -v "ps" | head -6
            ;;

        3)
            echo ""
            echo "Top 5 RAM Consuming Processes:"
            ps -eo pid,comm,%mem --sort=-%mem | head -6
            ;;

        4)
            read -p "Enter process name: " process

            echo ""
            echo "Search Results:"
            ps -eo pid,comm,%cpu,%mem | grep -i "$process"
            ;;

        5)
            read -p "Enter Process ID (PID): " pid

            if ps -p "$pid" > /dev/null
            then
                echo ""
                echo "Process Details:"
                ps -p "$pid" -o pid,ppid,user,comm,%cpu,%mem,stat
            else
                echo "Process not found!"
            fi
            ;;

        6)
            report="reports/process_report_$(date +%Y%m%d_%H%M%S).txt"

            {
                echo "PROCESS MANAGEMENT REPORT"
                echo "Date: $(date)"
                echo ""
                echo "Running Processes:"
                ps -eo pid,comm,stat
                echo ""
                echo "Top CPU Processes:"
                ps -eo pid,comm,%cpu --sort=-%cpu | head -6
                echo ""
                echo "Top RAM Processes:"
                ps -eo pid,comm,%mem --sort=-%mem | head -6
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
