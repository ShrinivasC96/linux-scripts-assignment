# Create a script that checks if a given file has read, write, and execute permissions for the owner.

read -p "Enter the file name:- " filename

if [ ! -e $filename ]; then
    echo "$filename does not exist...! try with another file name"
fi

# ls -l | "$filename"
# output:
# Enter the file name:- script1resp
# total 0
# -rw-r--r-- 1 shree shree 0 Sep 24 14:49 file1.txt
# -rw-r--r-- 1 shree shree 0 Sep 24 14:49 file2.txt
# -rw-r--r-- 1 shree shree 0 Sep 24 14:49 file3.txt

ls -l | grep "$filename"

if [ -r "$filename" ] && [ -w "$filename" ] && [ -x "$filename" ]; then
    echo "$filename Owner has read, write and execute permission"
else
    echo "$filename Owner does NOT have read, write and execute permission"
fi

# Get the group permission
group_per=$(ls -l | grep "$filename"| awk '{print $1}' | cut -c5-7)
echo "Group permissions for $filename: $group_per"

if [[ $group_per == "rwx" ]]; then
    echo "Group has read, write and execute permission"
else
    echo "Group does NOT have read, write and execute permission"
fi