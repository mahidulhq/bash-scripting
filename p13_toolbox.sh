#!/bin/bash
while true; do
    echo "===== Toolbox ====="
    echo "1) Date  2) Check name  3) Count .sh files  4) Times table  5) Quit"
    read -p "Choose: " choice
    case $choice in
        1)
            date
            ;;
        2)
            read -p "Enter a file or folder name: " name
            if [ -f "$name" ]; then
                echo "It is a file."
            elif [ -d "$name" ]; then
                echo "It is a folder."
            else
                echo "It does not exist."
            fi
            ;;
        3)
            sh_count=0
            for file in *.sh; do
                if [ -f "$file" ]; then
                    sh_count=$((sh_count + 1))
                fi
            done
            echo "You have $sh_count script files."
            ;;
        4)
            read -p "Enter a number: " num
            for ((i=1; i<=10; i++)); do
                echo "$num x $i = $((num * i))"
            done
            ;;
        5)
            echo "Goodbye"
            break
            ;;
        *)
            echo "Invalid choice"
            ;;
    esac
done
