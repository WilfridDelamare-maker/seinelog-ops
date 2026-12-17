#!/usr/bin/env bash

if [[ $# != 1 ]]; then
    echo "Usage: $1 <nb> where nb is an integer"
    exit 2
fi

if [[ ! "$1" =~ ^[0-9]+$ ]]; then
    echo "argument must be integer"
    exit 2
fi

for i in $(seq 1 10); do
    echo "$1 x $i = $(( $1 * i ))"
done