# Develop a script that backs up a specific directory to a compressed archive, including a timestamp in the filename.

#!/bin/bash

read -p "Enter directory name you want to compressed:- " dirname

if [ ! -d $dirname ] || [ -z $dirname ]; then
    echo "Error: The provided file name is not a directory or falied to get file name. Please try again"
    exit 1
fi

datetime=$(date +"%Y%m%d_%H%M%S")

back_file_name="${dirname}_backup_${datetime}.tar.gz"

tar -czvf "$back_file_name" "$dirname"

echo "Backup completed: $back_file_name"

mnt\wslg\distro\home\shree\linux-scripts-assignment