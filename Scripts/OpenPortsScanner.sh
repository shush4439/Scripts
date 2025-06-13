#!/bin/bash
IP=$(hostname -I | awk '{print $1}')
echo "Scanning open ports on $IP"

for port in {1..1024}; do
  nc -z -w1 $IP $port &>/dev/null && echo "Port $port open"
done

