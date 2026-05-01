#!/bin/bash

while true; do
    echo " 1) Search a file for a pattern"
    echo " 2) Line / word / character count"
    echo " 3) Line differences between two files"
    echo " 4) Quit - Return to main menu"

    echo -n "Enter your choice: "
    read choice

    case $choice in
        1)
            echo -n "File name: "
            read fname
            echo -n "Pattern to search for: "
            read pattern
            grep "$pattern" "$fname"
            ;;
        2)
            echo -n "File name: "
            read fname
            wc "$fname"
            ;;
        3)
            echo -n "First file name: "
            read f1
            echo -n "Second file name: "
            read f2
            diff "$f1" "$f2"
            ;;
        4)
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
