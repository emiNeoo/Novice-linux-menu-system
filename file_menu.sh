#!/bin/bash

while true; do
    echo " 1) Display the contents of a file"
    echo " 2) Remove a file"
    echo " 3) Copy a file"
    echo " 4) List a directory"
    echo " 5) Size of a file"
    echo " 6) Quit - Return to main menu"

    echo -n "Enter your choice: "
    read choice

    case $choice in
        1)
            echo -n "File name: "
            read fname
            cat "$fname"
            ;;
        2)
            echo -n "File name: "
            read fname
            rm "$fname"
            ;;
        3)
            echo -n "Source file: "
            read src
            echo -n "Destination file: "
            read dest
            cp "$src" "$dest"
            ;;
        4)
            echo -n "Directory name: "
            read dname
            ls "$dname"
            ;;
        5)
            echo -n "File name: "
            read fname
            du -sh "$fname"
            ;;
        6)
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
