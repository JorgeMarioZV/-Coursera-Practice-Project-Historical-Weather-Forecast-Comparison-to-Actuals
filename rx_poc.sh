#! /bin/bash
 
#Assign city name as Casablanca
city=Casablanca

#Obtain the weather report for Casablanca
curl -s wttr.in/$city?T --output weather_report

#To extract Current Temperature
obs_temp=$(curl -s "wttr.in/$city?T" | grep -m 1 '°.' | grep -Eo -e '[+-]?[0-9]+' | head -1)
    # obs_temp=$(curl -s "wttr.in/$city?T" | grep -m 1 '°.' | grep -Eo -- '-?[0-9]+')
    # obs_temp=$(curl -s wttr.in/$city?T | grep -m 1 '°.' | grep -Eo -e '-?[[:digit:]].*')
echo "The current Temperature of $city: $obs_temp F"

# To extract the forecast tempearature for noon tomorrow
fc_temp=$(curl -s "wttr.in/$city?T" | head -13 | tail -1 | grep -Eo -e '[0-9]+(\([0-9]+)?' | cut -c1-2 | head -n 2 | tail -n 1)
    # fc_temp=$(curl -s "wttr.in/$city?T" | head -13 | tail -1 | grep -Eo -e '[0-9]+(\([0-9]+)?' | sed 's/^\([0-9]\{2\}\).*/\1/' | sed -n '2p')
    # fc_temp=$(curl -s wttr.in/$city?T | head -23 | tail -1 | grep '°.' | cut -d 'C' -f2 | grep -Eo -e '-?[[:digit:]].*')
    # fc_temp=$(curl -s "wttr.in/$city?T" | head -23 | tail -1 | grep -Eo -- '-?[0-9]+' | head -1)
echo "The forecasted temperature for noon tomorrow for $city : $fc_temp F"

# Store the current day, month, and year in corresponding shell variables
TZ_local='Morocco/Casablanca' #Assign Country and City to variable TZ
min=$(TZ=TZ_local date -u +%M)
hour=$(TZ=TZ_local date -u +%H)
day=$(TZ=TZ_local date -u +%d)
month=$(TZ=TZ_local date +%m)
year=$(TZ=TZ_local date +%Y)

# Log the weather
record=$(echo -e "$year\t$month\t$day\t$hour\t$min\t$obs_temp\t$fc_temp \tF")
# echo "DEBUG: Llegando al registro"
# echo "DEBUG: $record"
echo "$record" >> /home/project/rx_poc.log
# printf '%s\t%s\t%s\t%s\t%s F\n' \
# "$year" "$month" "$day" "$obs_temp" "$fc_temp" >> /home/project/rx_poc.log