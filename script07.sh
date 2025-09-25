# Write a script that lists all currently running processes and their PIDs.

#!/bin/bash

# First show all running process and select only user and pid column
# ps aux | awk '{print $1, $2}' 


# ps -e → shows all processes
# -o user,pid → only outputs the USER and PID columns
ps -eo user,pid