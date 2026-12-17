#!/usr/bin/env bash

x=1
while (( x <= 30 )); do
    if (( x % 3 == 0 && x % 5 == 0 )); then
        echo "FizzBuzz"
    elif (( x % 3 == 0 )); then
        echo "Fizz"
    elif (( x % 5 == 0 )); then
        echo "Buzz"
    else 
        echo $x
    fi

    ((x += 1))
done
