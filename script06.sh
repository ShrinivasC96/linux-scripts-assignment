# Develop a script that compares two strings provided as arguments and indicates if they are equal or different.

#!/bin/bash

read -p "Enter first args:- " args1
read -p "Enter second args:- " args2

if [[ $args1 == $args2 ]]; then
    echo "Both $args1 and $args2 are equal...!"
else
    echo "$args1 and $args2 are not equal...!"
fi