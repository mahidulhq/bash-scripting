#!/bin/bash
read -p "Enter your age: " age
if [ "$age" -ge 0 ] && [ "$age" -le 4 ]; then
    price=0
elif [ "$age" -ge 5 ] && [ "$age" -le 17 ]; then
    price=100
elif [ "$age" -ge 18 ] && [ "$age" -le 59 ]; then
    price=200
elif [ "$age" -ge 60 ]; then
    price=100
fi
echo "Your ticket price is $price taka."
