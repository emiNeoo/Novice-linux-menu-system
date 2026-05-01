#!/bin/bash

while true; do
    echo " 1) Display the current date and time"
    echo " 2) Current disk usage"
    echo " 3) Display details of the current environment"
    echo " 4) Display process status information"
    echo " 5) Quit - Return to main menu"

    echo -n "Enter your choice: "
    read choice

    case $choice in
        1)
            date
            ;;
        2)
            df
            ;;
        3)
            printenv
            ;;
        4)
            ps
            ;;
        5)
            if [ "$1" == "flag" ]; then
                echo "Quitting."
                exit 0
            else
                echo "Returning to main menu."
                exit 0
            fi
            ;;
        *)
            ;;
    esac
done
