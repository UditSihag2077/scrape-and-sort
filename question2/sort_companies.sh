#!/bin/bash

url="https://raw.githubusercontent.com/datasets/s-and-p-500-companies/refs/heads/main/data/constituents.csv"

curl -s "$url" | awk -v FPAT='([^,]*)|("[^"]*")' 'NR>1 {
    name=$2
    loc=$5
    year=$8
    
    gsub(/"/, "", name)
    gsub(/"/, "", loc)
    gsub(/"/, "", year)
    
    print name " | " loc " | " year
}' | sort -t'|' -k3,3n
