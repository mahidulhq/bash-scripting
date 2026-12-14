#!/bin/bash
read -p "Enter n: " n
if [ "$n" -lt 2 ]; then
    echo "Enter a number that is 2 or more"
    exit 1
fi

is_prime=1
divisor=2
while [ "$divisor" -lt "$n" ]; do
    if [ $((n % divisor)) -eq 0 ]; then
        is_prime=0
        break
    fi
    divisor=$((divisor + 1))
done

if [ "$is_prime" -eq 1 ]; then
    echo "$n is prime"
else
    echo "$n is not prime"
fi

printf "Primes up to %d: " "$n"
num=2
while [ "$num" -le "$n" ]; do
    p_check=1
    d=2
    while [ "$d" -lt "$num" ]; do
        if [ $((num % d)) -eq 0 ]; then
            p_check=0
            break
        fi
        d=$((d + 1))
    done
    if [ "$p_check" -eq 1 ]; then
        printf "%d " "$num"
    fi
    num=$((num + 1))
done
echo
