#!/bin/bash

dir="."

echo "Count files by extension in a folder: $dir"
echo "-----------------------------"

find "$dir" -maxdepth 1 -type f | sed -n 's/.*\.\([^.]*\)$/\1/p' | sort | uniq -c | while read count ext; do
  echo "$ext: $count"
done
