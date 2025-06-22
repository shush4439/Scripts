
#!/bin/bash
echo "The Time will Display for 10 seconds"
echo "You can always exit by pressing- crl+c"
for i in {1..10}; do
    printf "\rTime: %s | Date: %s" "$(date +%H:%M:%S)" "$(date +%Y-%m-%d)"
    sleep 1
done
echo

