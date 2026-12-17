#!/usr/bin/env bash

if [[ ! "$1" =~ ^[0-9]+$ ]]; then
    echo "Usage: $0 NOMBRE entier positif"
    exit 2
fi

if (( $1 % 2 == 0 )); then
    echo "$1 est pair"
else
    echo "$1 est impair"
fi
