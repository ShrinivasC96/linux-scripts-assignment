# Write a script to replace all occurrences of one word with another throughout dummy_data.txt

#!/bin/bash

read -p "Enter the word you want to replace= " old_word
read -p "Enter the replacement word= " new_word

filename="backup_data/dummy_data.txt"

if [ -e $filename ]; then
    echo "File exists: $filename"

    if grep -q "$old_word" $filename; then
        echo "The word $old_word exists in the file."
        sed -i "s/$old_word/$new_word/g" "$filename"
    else
        echo "The word $old_word does not exist in the file."
    fi

else
    echo "File does not exist."
fi