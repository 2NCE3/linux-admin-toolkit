
#!/bin/bash

# CPU AND RAM MONITORING MODULE

mkdir -p reports

show_cpu_ram()
{
    echo "=========================================="
    echo "          CPU AND RAM MONITORING"
    echo "=========================================="

    echo ""
    echo "1. CPU Model:"
    lscpu | grep "Model name" | head -1

    echo ""
    echo "2. CPU Core Count:"
    nproc

    echo ""
    echo "3. RAM Information:"
    free -h

    echo ""
    echo "4. RAM Usage Percentage:"
    free | awk '/Mem:/ {printf "%.2f%%\n", $3/$2*100}'

    echo ""
    echo "5. Top 5 CPU Consuming Processes:"
    ps -eo pid,comm,%cpu --sort=-%cpu | head -6

    echo ""
    echo "6. Top 5 RAM Consuming Processes:"
    ps -eo pid,comm,%mem --sort=-%mem | head -6

    echo ""
    echo "=========================================="
}

while true
do
    echo ""
    echo "=========================================="
    echo "          CPU AND RAM MENU"
    echo "=========================================="

    echo "1. View CPU and RAM Information"
    echo "2. Save CPU and RAM Report"
    echo "0. Back to Main Menu"

    echo "=========================================="

    read -p "Enter your choice: " choice

    case "$choice" in

        1)
            show_cpu_ram
            ;;

        2)
            report="reports/cpu_ram_$(date +%Y%m%d_%H%M%S).txt"

            show_cpu_ram > "$report"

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
