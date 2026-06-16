#!/bin/bash

while true; do
    echo "=============================="
    echo "   SYSTEM ADMIN MENU"
    echo "=============================="
    echo "1) Show disk usage"
    echo "2) Show top 5 CPU-using processes"
    echo "3) List users currently logged in"
    echo "4) Show failed login attempts"
    echo "5) Exit"
    echo "=============================="
    
    read -p "Enter your choice [1-5]: " choice

    case "$choice" in
        1)
            echo "----- Disk Usage -----"
            df -h
            ;;
        2)
            echo "----- Top 5 CPU Processes -----"
            ps aux --sort=-%cpu | head -6
            ;;
        3)
            echo "----- Logged-in Users -----"
            who
            ;;
        4)
            echo "----- Failed Login Attempts -----"
            if [ -f /var/log/auth.log ]; then
                grep "Failed" /var/log/auth.log
            else
                echo "Log file not found: /var/log/auth.log"
            fi
            ;;
        5)
            echo "Exiting... Goodbye!"
            exit 0
            ;;
        *)
            echo "Invalid option. Please choose 1-5."
            ;;
    esac

    echo ""
done
