#!/bin/bash

while true; do
  password=$(head -c 16 /dev/urandom | base64 | tr -d '\n' | tr -d '/+=' | cut -c1-10)
  if [[ "$password" =~ [A-Z] ]] && [[ "$password" =~ [a-z] ]] && [[ "$password" =~ [0-9] ]]; then
    echo "$password"
    break
  fi
done

