#!/bin/bash 

read -p "The message you want : " Message
read -p  "Time(seconds) ?: " Time
if (( Time>0)); then
echo "ctrl C to end the function"
while true ; do
	sleep "$Time"
	notify-send "REMINDER:'$Message'"
done
 
else
	echo "the time cant be below 0"
fi
