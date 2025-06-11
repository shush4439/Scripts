!#/bin/bash

read -p "Enter File Name: " File_name

if [[ -f "$File_name" ]]; then
	read -p "Enter Word:" Word
	Lower_word=$(echo "$Word" | tr '[:upper:]' '[:lower:]')
	File_Text=$(cat "$File_name" | \
                tr -s '[:punct:]' ' ' | \
                tr -s '[:space:]' '\n' | \
                tr '[:upper:]' '[:lower:]')
	COUNT=$(echo "$File_Text" | grep -c -w "$Lower_word")
	echo "the word \"$Word\" found \"$COUNT\" times"
else
	echo "file not found"
fi
