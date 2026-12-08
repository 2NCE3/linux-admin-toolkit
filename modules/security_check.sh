
#!/bin/bash

# BASIC SECURITY CHECK MODULE

mkdir -p reports

check_security()
{
    echo "=========================================="
    echo "            BASIC SECURITY CHECK"
    echo "=========================================="

    echo ""
    echo "1. Current User:"
    whoami

    echo ""
    echo "2. Root User Access:"
    if [ "$EUID" -eq 0 ]
    then
        echo "Running as Root User."
    else
        echo "Running as Normal User."
    fi

    echo ""
    echo "3. Firewall Status:"
    if command -v ufw >/dev/null 2>&1
    then
        sudo ufw status
    else
        echo "UFW firewall is not installed."
    fi

    echo ""
    echo "4. SSH Service Status:"
    if systemctl list-unit-files ssh.service >/dev/null 2>&1
    then
        systemctl is-active ssh
    else
        echo "SSH service information is unavailable."
    fi

    echo ""
    echo "5. Recent Failed Login Attempts:"
    if [ -f /var/log/auth.log ]
    then
        sudo grep -i "failed" /var/log/auth.log | tail -10
    else
        journalctl --no-pager -n 100 | grep -i "failed" | tail -10
    fi

    echo ""
    echo "6. World-Writable Files in Project:"
    find . -type f -perm -0002 -print 2>/dev/null

    echo ""
    echo "=========================================="
    echo "          SECURITY CHECK COMPLETED"
    echo "=========================================="
}

while true
do
    echo ""
    echo "=========================================="
    echo "           BASIC SECURITY CHECK"
    echo "=========================================="

    echo "1. Check Current User"
    echo "2. Check Root User Access"
    echo "3. Check Firewall Status"
    echo "4. Check SSH Service Status"
    echo "5. View Recent Failed Login Attempts"
    echo "6. Check World-Writable Files in Project"
    echo "7. Save Security Report"
    echo "0. Back to Main Menu"

    echo "=========================================="

    read -p "Enter your choice: " choice

    case "$choice" in

        1)
            echo ""
            echo "Current User: $(whoami)"
            ;;

        2)
            echo ""
            if [ "$EUID" -eq 0 ]
            then
                echo "Currently running as Root."
            else
                echo "Currently running as Normal User."
            fi
            ;;

        3)
            echo ""
            if command -v ufw >/dev/null 2>&1
            then
                sudo ufw status
            else
                echo "UFW firewall is not installed."
            fi
            ;;

        4)
            echo ""
            systemctl is-active ssh
            ;;

        5)
            echo ""
            echo "Recent Failed Login Attempts:"

            if [ -f /var/log/auth.log ]
            then
                sudo grep -i "failed" /var/log/auth.log | tail -10
            else
                journalctl --no-pager -n 100 | grep -i "failed" | tail -10
            fi
            ;;

        6)
            echo ""
            echo "World-Writable Files:"
            find . -type f -perm -0002 -print 2>/dev/null
            ;;

        7)
            report="reports/security_report_$(date +%Y%m%d_%H%M%S).txt"

            check_security > "$report" 2>&1

            echo ""
            echo "Security Report saved successfully!"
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
