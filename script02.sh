# Create a script that prompts the user for a filename, then checks if the file
# exists and whether it is a regular file or a directory.

#!/bin/bash

read -p "Enter the file name that you want to check:- " filename

# find . $filename || exit 1

# if [ $filename -eq -type f ]; then
#     echo "$filename is a requalr file"
# else
#     echo "$filename is a directory"
# fi


# script to check is file present in the dir or not if yes then type of a file
# Used -e to check existence.
# if [ ! -e $filename ]; then   
#     echo "Error: File name does not exist...!"
#     exit 1
# fi

# if [ -f $filename ]; then
#     echo "$filename is a requalr file"
# elif [ -d $filename ]; then
#     echo "$filename is a directory"
# else
#     echo "$filename exists but is not a regular file nor directory"
# fi

# script to auto search in subdir
# -z "$filepath" → test if the variable is an empty string.

filepath=$(find . -type f -name "$filename" -o -type d -name "$filename" 2>/dev/null | head -n 1 )

if [ -z $filename ]; then   
    echo "Error: File name does not exist...!"
    exit 1
fi

if [ -f $filename ]; then
    echo "$filename is a requalr file"
elif [ -d $filename ]; then
    echo "$filename is a directory"
else
    echo "$filename exists but is not a regular file nor directory"
fi