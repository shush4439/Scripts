#!/bin/bash

echo "Enter Number of Days"
read N
if [[ -z "$N" ]]; then 
	echo " cant be empty"
	exit 1
fi
if (( N > 0 )); then
find . -type f -mtime "-$N"

else
	echo "cant be negative or zero or not a number"
fi
