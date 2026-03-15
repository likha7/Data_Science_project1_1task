#!/bin/sh

cat ../ex00/hh.json | jq -r -f filter.jq > hh.csv