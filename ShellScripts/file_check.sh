#!/bin/bash

echo "===== FILE AND DIRECTORY CHECKER ====="

read -p "Enter a file or directory path: " path

if [ -f "$path" ]; then
    echo "The path exists and is a file."
elif [ -d "$path" ]; then
    echo "The path exists and is a directory."
else
    echo "The path does not exist."
fi

echo "===== CHECK COMPLETED ====="
