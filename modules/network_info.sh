
#!/bin/bash

# NETWORK INFORMATION MODULE

mkdir -p reports

while true
do
    echo ""
    echo "=========================================="
    echo "           NETWORK INFORMATION"
    echo "=========================================="

    echo "1. View IP Address"
    echo "2. View Network Interfaces"
    echo "3. View Default Gateway"
    echo "4. View DNS Information"
    echo "5. View Open Network Ports"
    echo "6. View Network Routing Table"
    echo "7. Save Network Report"
    echo "0. Back to Main Menu"

    echo "=========================================="

    read -p "Enter your choice: " choice

    case "$choice" in

        1)
            echo ""
            echo "IP Address Information:"
            ip -brief address
            ;;

        2)
            echo ""
            echo "Network Interfaces:"
            ip link show
            ;;

        3)
            echo ""
            echo "Default Gateway:"
            ip route | grep default
            ;;

        4)
            echo ""
            echo "DNS Information:"
            cat /etc/resolv.conf
            ;;

        5)
            echo ""
            echo "Open Network Ports:"
            ss -tuln
            ;;

        6)
            echo ""
            echo "Network Routing Table:"
            ip route
            ;;

        7)
            report="reports/network_report_$(date +%Y%m%d_%H%M%S).txt"

            {
                echo "NETWORK INFORMATION REPORT"
                echo "Date: $(date)"
                echo ""
                echo "IP Address:"
                ip -brief address
                echo ""
                echo "Network Interfaces:"
                ip link show
                echo ""
                echo "Default Gateway:"
                ip route | grep default
                echo ""
                echo "DNS Information:"
                cat /etc/resolv.conf
                echo ""
                echo "Open Network Ports:"
                ss -tuln
                echo ""
                echo "Routing Table:"
                ip route
            } > "$report" 2>&1

            echo ""
            echo "Network Report saved successfully!"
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
