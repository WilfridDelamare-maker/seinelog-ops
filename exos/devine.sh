#!/usr/bin/env bash

secret=$(( RANDOM % 100 + 1 ))
essais=0

while true; do
    read -r -p "Votre proposition : " proposition

    if [[ ! "$proposition" =~ ^[1-9][0-9]*$ ]] || (( proposition > 100 )); then
        echo "Entrez un entier entre 1 et 100."
        continue
    fi

    (( essais++ ))

    if (( proposition < secret )); then
        echo "C'est plus !"
    elif (( proposition > secret )); then
        echo "C'est moins !"
    else
        echo "Bravo, trouvé en $essais essais !"
        break
    fi
done