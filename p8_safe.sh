#!/bin/bash
read -p "Enter a file name: " fname
if [ -d "$fname" ]; then
    echo "That is a folder, not a file."
elif [ -f "$fname" ]; then
    cp "$fname" "$fname.bak"
    echo "Backup created"
else
    echo "File not found."
fi
