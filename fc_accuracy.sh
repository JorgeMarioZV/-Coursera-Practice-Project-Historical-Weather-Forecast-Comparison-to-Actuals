#! /bin/bash

# touch historical_fc_accuracy.tsv
# echo -e "year\tmonth\tday\thour\tmin\tobs_temp\tfc_temp\taccuracy\taccuracy_range" >> historical_fc_accuracy.tsv

# Store the current day, month, and year in corresponding shell variables
PROJECT_DIRECTORY="/home/project/"

row=$(tail -1 "${PROJECT_DIRECTORY}rx_poc.log")
year=$( echo $row | cut -d " " -f1)
month=$( echo $row | cut -d " " -f2)
day=$( echo $row | cut -d " " -f3)
hour=$( echo $row | cut -d " " -f4)
min=$( echo $row | cut -d " " -f5)

today_temp=$(tail -1 "${PROJECT_DIRECTORY}rx_poc.log" | cut -f6) # esta es una manera alternativa de escribir el cut debido a que al concatenar no se pierde el tab
yesterday_fc=$(tail -2 "${PROJECT_DIRECTORY}rx_poc.log" | head -1 | cut -f7)
# yesterday_fc=$(tail -2 rx_poc.log | head -1 | cut -d " " -f5)
accuracy=$((yesterday_fc - today_temp))
# accuracy=$(( accuracy < 0 ? -accuracy : accuracy ))

# declare -a accuracy_labels=(
#     1 "excellent"
#     2 "good"
#     3 "fair"
#     4 "poor"
# )

if [ -1 -le $accuracy ] && [ $accuracy -le 1 ]
then
   accuracy_range=Excellent
elif [ -2 -le $accuracy ] && [ $accuracy -le 2 ]
then
    accuracy_range=Good
elif [ -3 -le $accuracy ] && [ $accuracy -le 3 ]
then
    accuracy_range=Fair
else
    accuracy_range=Poor
fi

echo "Forecast accuracy is: $accuracy ($accuracy_range)"

record=$(echo -e "$year\t$month\t$day\t$hour\t$min\t$yesterday_fc\t$accuracy\t$accuracy_range\tF")
echo "$record" >> /home/project/historical_fc_accuracy.tsv
