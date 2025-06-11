#!/bin/bash

read -p "Enter a path to the folder to test: " dir

if [ ! -d "$dir" ]; then
  echo "Error: '$dir' invalid path."
  exit 1
fi

read -p "Enter a threshold size in megabytes (MB): " size_mb

if ! [[ "$size_mb" =~ ^[0-9]+$ ]]; then
  echo "Error: You must enter an integer."
  exit 1
fi

size_bytes=$((size_mb * 1024 * 1024))

echo "Files larger than $size_mb MB in the folder $dir: "
echo "------------------------------------------"

find "$dir" -type f -size +"${size_bytes}c" -exec ls -lh {} \; | awk '{print $9 ": " $5}'
