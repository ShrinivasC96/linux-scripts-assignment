# Write a script that creates a new directory, then creates three empty files
# inside it, and finally lists the contents of the directory.

#!/bin/bash

current_dir=$(pwd)

# echo "The current directory is $current_dir"

# read -p "Enter new directory name:- " dirname

# new_dir=mkdir $dirname


# files=cd $new_dir | touch file{1..3}.txt

read -p "Enter new directory name:- " dirname
# Create the directory
mkdir "$dirname"

# Navigate into it
cd "$dirname" || exit 1

# Create three empty files
touch file1.txt file2.txt file3.txt

# List the contents
echo "Contents of $dirname:"
ls