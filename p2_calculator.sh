#!/bin/bash
read -p "Length: " length
read -p "Width: " width
area=$((length * width))
perimeter=$((2 * (length + width)))
echo "Area: $area"
echo "Perimeter: $perimeter"
