#!/usr/bin/env bash

YEAR=$1
DAY=$2

PATHNAME="$YEAR/$(printf "%02d" "$DAY")"
OUTPUT="$PATHNAME/input.txt"

mkdir -p "$PATHNAME"

curl --cookie cookie.txt "https://adventofcode.com/$YEAR/day/$DAY/input" -o "$OUTPUT"
