#!/usr/bin/env bash

if [[ ! $# == 3 ]]; then
    echo "Usage: $1 <nb1> <nb2> <nb3> nb integer"
    exit 2
fi

if [[ ! "$1" =~ ^-?[0-9]+$ || ! "$2" =~ ^-?[0-9]+$ || ! "$3" =~ ^-?[0-9]+$ ]]; then
    echo "arguments must be integers"
    exit 2
fi

max=$1

for nb in "$@"; do
    if (( nb > max )); then
        max=$nb
    fi
done

echo "Le plus grand est $max"