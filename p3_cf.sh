#!/bin/bash
read -p "Enter temperature in C: " c
f=$((c * 9 / 5 + 32))
echo "$c C = $f F"
