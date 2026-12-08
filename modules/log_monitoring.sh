
#!/bin/bash

# LOG MONITORING MODULE

mkdir -p reports

while true
do
    echo ""
    echo "=========================================="
    echo "             LOG MONITORING"
    echo "=========================================="

    echo "1. View Recent System Logs"
    echo "2. View Error Messages"
    echo "3. View Warning Messages"
    echo "4. Search Logs by Keyword"
    echo "5. View Authentication Logs"
    echo "6. Save Log Report"
    echo "0. Back to Main Menu"

    echo "=========================================="

    read -p "Enter your choice: " choice

    case "$choice" in

        1)
            echo ""
            echo "Recent System Logs:"
            journalctl -n 20 --no-pager
            ;;

        2)
            echo ""
            echo "System Error Messages:"
            journalctl -p err -n 20 --no-pager
            ;;

        3)
            echo ""
            echo "System Warning Messages:"
            journalctl -p warning -n 20 --no-pager
            ;;

        4)
            read -p "Enter keyword to search: " keyword

            echo ""
            echo "Search Results:"
            journalctl --no-pager | grep -i "$keyword" | tail -20
            ;;

        5)
            echo ""
            echo "Authentication Logs:"

            if [ -f /var/log/auth.log ]
            then
                sudo tail -20 /var/log/auth.log
            else
                echo "Authentication log file not found!"
                echo "Showing authentication journal entries:"
                journalctl -t sudo -n 20 --no-pager
            fi
            ;;

        6)
            report="reports/log_report_$(date +%Y%m%d_%H%M%S).txt"

            {
                echo "LOG MONITORING REPORT"
                echo "Date: $(date)"
                echo ""
                echo "Recent System Logs:"
                journalctl -n 20 --no-pager
                echo ""
                echo "Error Messages:"
                journalctl -p err -n 20 --no-pager
                echo ""
                echo "Warning Messages:"
                journalctl -p warning -n 20 --no-pager
            } > "$report" 2>&1

            echo ""
            echo "Log Report saved successfully!"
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
