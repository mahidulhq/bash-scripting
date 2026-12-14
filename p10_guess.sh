#!/bin/bash
secret=7
attempts=0
while true; do
    read -p "Guess: " guess
    attempts=$((attempts + 1))
    if [ "$guess" -gt "$secret" ]; then
        echo "Too high"
    elif [ "$guess" -lt "$secret" ]; then
        echo "Too low"
    else
        echo "Correct! You took $attempts attempts."
        break
    fi
done
