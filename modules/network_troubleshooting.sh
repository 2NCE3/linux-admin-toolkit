
#!/bin/bash

# NETWORK TROUBLESHOOTING MODULE

mkdir -p reports

check_internet()
{
    echo "Checking Internet Connectivity..."

    if ping -c 4 -W 2 8.8.8.8 > /dev/null 2>&1
    then
        echo "Internet Connection: Available"
    else
        echo "Internet Connection: Not Responding"
    fi
}

check_dns()
{
    read -p "Enter website name (example: google.com): " website

    echo ""
    echo "Checking DNS Resolution..."

    if getent hosts "$website" > /dev/null 2>&1
    then
        echo "DNS Resolution: Successful"
        getent hosts "$website"
    else
        echo "DNS Resolution: Failed"
    fi
}

check_gateway()
{
    gateway=$(ip route | awk '/default/ {print $3; exit}')

    echo "Checking Gateway Availability..."

    if [ -z "$gateway" ]
    then
        echo "Default Gateway: Not Found"
    elif ping -c 4 -W 2 "$gateway" > /dev/null 2>&1
    then
        echo "Gateway: Available ($gateway)"
    else
        echo "Gateway: Not Responding ($gateway)"
    fi
}

check_website()
{
    read -p "Enter website name (example: google.com): " website

    echo ""
    echo "Checking Website Connectivity..."

    if ping -c 4 -W 2 "$website"
    then
        echo "Website Ping: Successful"
    else
        echo "Website Ping: Failed"
    fi
}

while true
do
    echo ""
    echo "=========================================="
    echo "        NETWORK TROUBLESHOOTING"
    echo "=========================================="

    echo "1. Check Internet Connectivity"
    echo "2. Check DNS Resolution"
    echo "3. Check Gateway Availability"
    echo "4. Test Website Connectivity"
    echo "5. Save Troubleshooting Report"
    echo "0. Back to Main Menu"

    echo "=========================================="

    read -p "Enter your choice: " choice

    case "$choice" in

        1)
            echo ""
            check_internet
            ;;

        2)
            echo ""
            check_dns
            ;;

        3)
            echo ""
            check_gateway
            ;;

        4)
            echo ""
            check_website
            ;;

        5)
            report="reports/network_troubleshooting_$(date +%Y%m%d_%H%M%S).txt"

            {
                echo "NETWORK TROUBLESHOOTING REPORT"
                echo "Date: $(date)"
                echo ""

                echo "1. Internet Connectivity:"
                if ping -c 4 -W 2 8.8.8.8
                then
                    echo "Internet Connection: Available"
                else
                    echo "Internet Connection: Not Responding"
                fi

                echo ""
                echo "2. Gateway Availability:"
                check_gateway

                echo ""
                echo "3. DNS Resolution:"
                getent hosts google.com

                echo ""
                echo "4. Website Connectivity:"
                ping -c 4 -W 2 google.com
            } > "$report" 2>&1

            echo ""
            echo "Troubleshooting Report saved successfully!"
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
