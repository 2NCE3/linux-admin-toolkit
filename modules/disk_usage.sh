
#!/bin/bash

# DISK USAGE MONITORING MODULE

mkdir -p reports

show_disk_info()
{
    echo "=========================================="
    echo "          DISK USAGE MONITORING"
    echo "=========================================="

    echo ""
    echo "1. Disk Usage Overview:"
    df -h

    echo ""
    echo "2. Partition Information:"
    lsblk

    echo ""
    echo "3. Available Disk Space:"
    df -h --output=source,avail,pcent,target

    echo ""
    echo "4. Project Folder Size:"
    du -sh .

    echo ""
    echo "5. Largest Folders in Project:"
    du -h --max-depth=1 . 2>/dev/null | sort -hr | head -6

    echo ""
    echo "6. Disk Usage Warning:"

    usage=$(df / | awk 'NR==2 {print $5}' | tr -d '%')

    if [ "$usage" -ge 80 ]
    then
        echo "Warning: Disk usage is high!"
    else
        echo "Disk space is in a normal range."
    fi

    echo ""
    echo "=========================================="
}

while true
do
    echo ""
    echo "=========================================="
    echo "          DISK USAGE MENU"
    echo "=========================================="

    echo "1. View Disk Information"
    echo "2. Save Disk Report"
    echo "0. Back to Main Menu"

    echo "=========================================="

    read -p "Enter your choice: " choice

    case "$choice" in

        1)
            show_disk_info
            ;;

        2)
            report="reports/disk_usage_$(date +%Y%m%d_%H%M%S).txt"

            show_disk_info > "$report"

            echo ""
            echo "Disk Report saved successfully!"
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
