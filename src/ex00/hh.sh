#!/bin/sh

if [ -z "$1" ]; then
  echo "Usage: ./hh.sh \"vacancy name\""
  exit 1
fi

curl -s -G "https://api.hh.ru/vacancies" \
  --data-urlencode "text=$1" \
  --data "per_page=20" \
  | jq '.' > hh.json
