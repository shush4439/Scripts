#!/bin/bash

API_KEY="9126065bb4bf735b4668826db4552e2a"

read -p "Enter city name: " CITY

if echo "$RESPONSE" | grep -q; then
	echo "City not found. Please run again with a fixed or different city name."
	exit 1
fi 


weather_data="$(curl -s "api.openweathermap.org/data/2.5/weather?q=$CITY&units=metric&appid=$API_KEY")"

condition="$(echo "$weather_data" | jq -r '.weather[0].description')"
temperature="$(echo "$weather_data" | jq -r '.main.temp')"

echo "The weather in $CITY :The condition is $condition with a temperature of $temperature Celsius Degrees"
