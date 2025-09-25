# Write a script to copy a file from a source path to a destination path provided as arguments.
# Handle cases where source or destination are invalid.

#!/bin/bash

read -p "Enter the file name that you want to copy: " filename
read -p "Enter the destination path: " destination

# Check if source exists and is a regular file
if [ ! -f "$filename" ]; then
    echo "Error: $filename does not exist or is not a regular file."
    exit 1
fi

# If destination is a directory
if [ -d "$destination" ]; then
    cp "$filename" "$destination"/
    echo "$filename copied into directory $destination"
# If destination is a file path
else
    cp "$filename" "$destination"
    echo "$filename copied to $destination"
fi
