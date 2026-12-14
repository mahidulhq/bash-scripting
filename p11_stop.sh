#!/bin/bash
read -p "Enter n: " n
for ((i=1; i<=100; i++)); do
    if [ $((i % n)) -eq 0 ] && [ $((i % 7)) -eq 0 ]; then
        echo "First number divisible by $n and 7: $i"
        break
    fi
done
