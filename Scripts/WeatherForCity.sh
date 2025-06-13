#!/bin/bash

read -p "Enter city name: " city
curl "wttr.in/${city}"

