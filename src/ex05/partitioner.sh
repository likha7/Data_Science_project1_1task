#!/bin/sh

HEADER=$(head -n 1 ../ex03/hh_positions.csv)


DATES=$(tail -n +2 ../ex03/hh_positions.csv | cut -d',' -f2 | cut -d'T' -f1 | sed 's/"//g' | sort -u)


for DATE in $DATES; do
    echo "$HEADER" > "$DATE.csv"
    grep "$DATE" ../ex03/hh_positions.csv >> "$DATE.csv"
done