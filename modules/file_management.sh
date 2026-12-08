
#!/bin/bash

# FILE AND DIRECTORY MANAGEMENT MODULE

mkdir -p reports

while true
do
    echo ""
    echo "=========================================="
    echo "       FILE AND DIRECTORY MANAGEMENT"
    echo "=========================================="

    echo "1. List Files and Directories"
    echo "2. Create New File"
    echo "3. Create New Directory"
    echo "4. Copy File"
    echo "5. Move File"
    echo "6. Rename File"
    echo "7. Search File"
    echo "8. View File Information"
    echo "9. Save File Management Report"
    echo "0. Back to Main Menu"

    echo "=========================================="

    read -p "Enter your choice: " choice

    case "$choice" in

        1)
            read -p "Enter directory path: " path

            if [ -d "$path" ]
            then
                echo ""
                ls -lh "$path"
            else
                echo "Directory not found!"
            fi
            ;;

        2)
            read -p "Enter new file name: " filename

            if [ -e "$filename" ]
            then
                echo "File already exists!"
            else
                touch "$filename"
                echo "File created successfully!"
            fi
            ;;

        3)
            read -p "Enter new directory name: " dirname

            if [ -d "$dirname" ]
            then
                echo "Directory already exists!"
            else
                mkdir -p "$dirname"
                echo "Directory created successfully!"
            fi
            ;;

        4)
            read -p "Enter source file path: " source
            read -p "Enter destination path: " destination

            if [ -f "$source" ]
            then
                if [ -e "$destination" ]
                then
                    echo "Destination already exists!"
                else
                    cp "$source" "$destination"
                    echo "File copied successfully!"
                fi
            else
                echo "Source file not found!"
            fi
            ;;

        5)
            read -p "Enter source file path: " source
            read -p "Enter destination path: " destination

            if [ -f "$source" ]
            then
                if [ -e "$destination" ]
                then
                    echo "Destination already exists!"
                else
                    mv "$source" "$destination"
                    echo "File moved successfully!"
                fi
            else
                echo "Source file not found!"
            fi
            ;;

        6)
            read -p "Enter current file name: " oldname
            read -p "Enter new file name: " newname

            if [ -f "$oldname" ]
            then
                if [ -e "$newname" ]
                then
                    echo "New file name already exists!"
                else
                    mv "$oldname" "$newname"
                    echo "File renamed successfully!"
                fi
            else
                echo "File not found!"
            fi
            ;;

        7)
            read -p "Enter file name to search: " filename

            echo ""
            find . -type f -name "*$filename*" 2>/dev/null
            ;;

        8)
            read -p "Enter file path: " filepath

            if [ -e "$filepath" ]
            then
                echo ""
                stat "$filepath"
            else
                echo "File or directory not found!"
            fi
            ;;

        9)
            report="reports/file_management_$(date +%Y%m%d_%H%M%S).txt"

            {
                echo "FILE MANAGEMENT REPORT"
                echo "Date: $(date)"
                echo ""
                echo "Current Directory:"
                pwd
                echo ""
                echo "Files and Directories:"
                ls -lh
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

