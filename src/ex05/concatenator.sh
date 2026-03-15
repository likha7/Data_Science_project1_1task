#!/bin/sh

FIRST_FILE=$(ls *-*-*.csv | head -n 1)
head -n 1 "$FIRST_FILE" > result.csv

for FILE in *-*-*.csv; do
    tail -n +2 "$FILE" >> result.csv
done