# Create a script that searches for a specific string within a file or directory recursively.

#!/bin/bash

# read -p "Enter the string that you want to search = " searchstr
# read -p "Enter file or diractory name = " filename

# if [ -z $searchstr ] || [ -z $filename ]; then
#     echo "Both or one of value is missing plz check and provide"
#     exit 1
# fi

# grep -iwr --colour=always "$searchstr" "$filename" 


# By command args

echo "Strinput: $1"
echo "Filename: $2"


if [ -z $1 ] || [ -z $2 ]; then
    echo "Both or one of value is missing plz check and provide"
    exit 1
fi

grep -iwr --colour=always "$1" "$2" 




