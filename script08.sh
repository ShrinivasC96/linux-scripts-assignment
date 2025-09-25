# Create a script that takes a process ID as an argument and attempts to terminate that process.

#!/bin/bash

# all_run_process=$(ps aux)
# echo "$all_run_process"

echo "PID: $1"

if [ -z "$1" ]; then
    echo "Error: The PID is not provided...!"
    exit 1
fi

PID=$1

# Check if the process exists
if ps -p $PID > /dev/null 2>&1; then
    echo "Process $PID is running. Attempting to terminate..."
    # Attempt to terminate the process
    kill -9 $PID 2>/dev/null

    sleep 1

    if ps -p $PID > /dev/null 2>&1; then
        echo "Failed to terminate process $PID. You might need sudo privileges."
    else
        echo "The process with PID $PID has been terminated successfully!"
    fi
else
    echo "No process found with PID $PID."
fi