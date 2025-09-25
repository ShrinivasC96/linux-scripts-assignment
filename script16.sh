# Print lines from data.txt that contain a specific pattern, and then print a
# custom message for each matched line.

#!/bin/bash

read -p "Enter the pattern to search: " pattern
filename="data.txt"

if [ ! -f "$filename" ]; then
    echo "Error: File $filename does not exist."
    exit 1
fi

awk -v pat="$pattern" '$0 ~ pat { print $0 " --> Matched pattern: " pat }' "$filename"

