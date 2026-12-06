#!/bin/bash

echo $(tail -7 synthetic_historical_fc_accuracy.tsv  | cut -f6) > scratch.txt

week_fc=($(echo $(cat scratch.txt)))

# validate result:
for i in {0..6}; do
    echo ${week_fc[$i]}
done

for i in {0..6}; do
  if [[ ${week_fc[$i]} -lt 0 ]]
  then
    week_fc[$i]=$(((-1)*week_fc[$i]))
  fi
  # validate result:
  echo ${week_fc[$i]}
done

minimum=${week_fc[1]}
maximum=${week_fc[1]}
for item in ${week_fc[@]}; do
   if [[ $minimum -gt $item ]]
   then
     minimum=$item
   fi
   if [[ $maximum -lt $item ]]
   then
     maximum=$item
   fi
done

echo "minimum ebsolute error = $minimum"
echo "maximum absolute error = $maximum"








# declare -a weekly_dataset
# N=8; M=8

# PROJECT_DIRECTORY="/home/project/"



# for (( i=0; i<=$N; i++ )) ; do
#     for (( j=0; j<=$M; j++ )) ; do

#         weekly_dataset+=()
#     done
# done

# record_extraction() {
#     row=$(tail -1 "${PROJECT_DIRECTORY}rx_poc.log")
#     year=$( echo $row | cut -d " " -f1)
#     month=$( echo $row | cut -d " " -f2)
#     day=$( echo $row | cut -d " " -f3)
#     hour=$( echo $row | cut -d " " -f4)
#     min=$( echo $row | cut -d " " -f5)
#     nombre=$1
#     echo "Hola, $nombre"
# }

# saludar "Carlos"
