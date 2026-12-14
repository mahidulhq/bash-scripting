#!/bin/bash
read -p "How many students? " n
count=1
total=0
highest=0
lowest=100
passed=0
failed=0

while [ "$count" -le "$n" ]; do
    read -p "Marks of student $count: " marks
    if [ "$marks" -lt 0 ] || [ "$marks" -gt 100 ]; then
        echo "Invalid marks, try again"
        continue
    fi
    total=$((total + marks))
    if [ "$marks" -gt "$highest" ]; then
        highest=$marks
    fi
    if [ "$marks" -lt "$lowest" ]; then
        lowest=$marks
    fi
    if [ "$marks" -ge 40 ]; then
        passed=$((passed + 1))
    else
        failed=$((failed + 1))
    fi
    count=$((count + 1))
done

avg=$((total / n))
echo "Total: $total"
echo "Average: $avg"
echo "Highest: $highest"
echo "Lowest: $lowest"
echo "Passed: $passed"
echo "Failed: $failed"
