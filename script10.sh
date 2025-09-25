# Write a script that counts the number of words, lines, and characters in a given text file.

filename="linux_command_list.txt"

# cat $filename | wc

echo "Lines: $(wc -l < $filename)"
echo "Words: $(wc -w < $filename)"
echo "Characters: $(wc -c < $filename)"