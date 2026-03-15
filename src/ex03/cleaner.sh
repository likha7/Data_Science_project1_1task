#!/bin/sh

head -n 1 ../ex02/hh_sorted.csv > hh_positions.csv

tail -n +2 ../ex02/hh_sorted.csv | awk -F '",' 'BEGIN {OFS="\","} {
    n = ""
    if ($3 ~ /[Jj]unior/) n = "Junior"
    if ($3 ~ /[Mm]iddle/) { if (n != "") n = n "/Middle"; else n = "Middle" }
    if ($3 ~ /[Ss]enior/) { if (n != "") n = n "/Senior"; else n = "Senior" }
    
    if (n == "") n = "-"
    
    $3 = n
    print $0
}' >> hh_positions.csv