#!/bin/bash

read -p "Enter a path to the folder: " input_dir

if [[ "$input_dir" == ~* ]]; then
  input_dir="${input_dir/#\~/$HOME}"
fi

input_dir=$(echo "$input_dir" | xargs)

if [ ! -d "$input_dir" ]; then
  echo "Error: '$input_dir' invalid path or doesn't exist."
  exit 1
fi

echo "Counting files by extension in a folder: $input_dir"
echo "--------------------------------------------"

find "$input_dir" -type f | sed -n 's/.*\.//p' | awk '
{
  count[$1]++
}
END {
  for (ext in count) {
    printf "%-10s : %d files\n", ext, count[ext]
  }
}'

