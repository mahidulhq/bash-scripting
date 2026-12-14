#!/bin/bash
sum=0
for ((i=1; i<=20; i++)); do
    if [ $((i % 2)) -eq 0 ]; then
        echo "$i"
        sum=$((sum + i))
    fi
done
echo "Sum of even numbers: $sum"
