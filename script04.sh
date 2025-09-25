# Develop a script that displays the current date, time, and your username.

#!/bin/bash

user_name=$USER 
FORMAT="+%Y-%m-%d %H:%M:%S"
datetime=$(TZ='Asia/Kolkata' date "$FORMAT")

echo "The user name is $user_name and the current date time is $datetime"