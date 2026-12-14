#!/bin/bash
read -p "Enter your name: " name
read -p "Enter your department: " dept
echo "===================="
echo "Welcome, $name from $dept!"
echo "Date: $(date +%Y-%m-%d)"
echo "===================="
