# Print only the lines from data.txt where the second field is a number greater than 10.

#!/bin/bash

filename="data.txt"

awk '$2 > 10' $filename