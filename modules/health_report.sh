
#!/bin/bash

# SYSTEM HEALTH REPORT MODULE

mkdir -p reports

generate_health_report()
{
    echo "=========================================="
    echo "          SYSTEM HEALTH REPORT"
    echo "=========================================="

    echo ""
    echo "1. System Overview:"
    echo "Hostname: $(hostname)"
    echo "Username: $(whoami)"
    echo "Kernel: $(uname -r)"
    echo "Date: $(date)"

    echo ""
    echo "2. CPU Information:"
    lscpu | grep "Model name" | head -1
    echo "CPU Cores: $(nproc)"

    echo ""
    echo "3. RAM Usage:"
    free -h

    echo ""
    echo "4. Disk Usage:"
    df -h /

    echo ""
    echo "5. System Uptime:"
    uptime -p

    echo ""
    echo "6. Network Information:"
    ip -brief address

    echo ""
    echo "7. System Health Status:"

    ram_usage=$(free | awk '/Mem:/ {printf "%.0f", $3/$2*100}')
    disk_usage=$(df / | awk 'NR==2 {print $5}' | tr -d '%')

    if [ "$ram_usage" -ge 90 ] || [ "$disk_usage" -ge 90 ]
    then
        echo "WARNING: High resource usage detected!"
    else
        echo "System resource usage is in a normal range."
    fi

    echo ""
    echo "=========================================="
    echo "          REPORT COMPLETED"
    echo "=========================================="
}

while true
do
    echo ""
    echo "=========================================="
    echo "           SYSTEM HEALTH REPORT"
    echo "=========================================="

    echo "1. View System Health"
    echo "2. Generate & Save Health Report"
    echo "0. Back to Main Menu"

    echo "=========================================="

    read -p "Enter your choice: " choice

    case "$choice" in

        1)
            generate_health_report
            ;;

        2)
            report="reports/health_report_$(date +%Y%m%d_%H%M%S).txt"

            generate_health_report > "$report"

            echo ""
            echo "Health Report generated successfully!"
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
