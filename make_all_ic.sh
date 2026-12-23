#!/bin/bash

#YEAR=$1

#if [[ -z "$YEAR" ]]; then
#  echo "Usage: ./make_all_ic.sh <YEAR>"
#  exit 1
#fi

#echo "Creating IC for ${YEAR}"
#./make_ic.sh ${YEAR}

for YEAR in $(seq 1940 2021); do
    echo "Creating IC for ${YEAR}"
    ./make_ic.sh ${YEAR}
done