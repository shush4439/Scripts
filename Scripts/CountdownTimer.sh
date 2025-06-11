#!/bin/bash

read -p "enter time to countdown in the format HH:MM:SS : " time_input

if ! [[ "$time_input" =~ ^[0-9]{2}:[0-9]{2}:[0-9]{2}$ ]]; then
  echo "error. invalid format. use format HH:MM:SS."
  exit 1
fi

IFS=':' read -r hours minutes seconds <<< "$time_input"


total_seconds=$((10#$hours * 3600 + 10#$minutes * 60 + 10#$seconds))


while [ $total_seconds -gt 0 ]; do
  h=$(printf "%02d" $((total_seconds / 3600)))
  m=$(printf "%02d" $(((total_seconds % 3600) / 60)))
  s=$(printf "%02d" $((total_seconds % 60)))

  echo -ne "$h:$m:$s\r"
  sleep 1
  ((total_seconds--))
done

echo -e "\ntime is up!"
