#!/bin/bash
read -p "First number: " num1
read -p "Second number: " num2
echo "1) Add  2) Subtract  3) Multiply  4) Divide"
read -p "Choose: " choice
case $choice in
    1)
        ans=$((num1 + num2))
        echo "$num1 + $num2 = $ans"
        ;;
    2)
        ans=$((num1 - num2))
        echo "$num1 - $num2 = $ans"
        ;;
    3)
        ans=$((num1 * num2))
        echo "$num1 * $num2 = $ans"
        ;;
    4)
        if [ "$num2" -eq 0 ]; then
            echo "Cannot divide by zero"
        else
            ans=$((num1 / num2))
            echo "$num1 / $num2 = $ans"
        fi
        ;;
    *)
        echo "Invalid choice"
        ;;
esac
