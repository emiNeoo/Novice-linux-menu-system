#!/bin/bash

if [ "$1" == "file" ]; then
    ./file_menu.sh flag
    exit 0
elif [ "$1" == "text" ]; then
    ./text_menu.sh flag
    exit 0
elif [ "$1" == "status" ]; then
    ./status_menu.sh flag
    exit 0
fi

while true; do
    echo "1) File and Directory Management Commands"
    echo "2) Text Processing Commands"
    echo "3) System Status Commands"
    echo "4) Exit"

    echo -n "Enter your choice: "
    read choice

    case $choice in
        1)
            ./file_menu.sh
            ;;
        2)
            ./text_menu.sh
            ;;
        3)
            ./status_menu.sh
            ;;
        4)
            echo "Quitting."
            exit 0
            ;;
        *)
            ;;
    esac
done
