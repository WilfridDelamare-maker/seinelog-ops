#!/usr/bin/env bash

if [[ $# != 1 ]]; then
    echo "Usage: $0 <mot de passe>"
    exit 2
fi

MDP="$1"
nb_regles=0

if (( ${#MDP} >= 12 )); then
    echo "[OK] 12 caractères minimum"
    ((nb_regles++))
else
    echo "[KO] 12 caractères minimum"
fi

if [[ "$MDP" =~ [[:digit:]] ]]; then
    echo "[OK] au moins un chiffre"
    (( nb_regles++ ))
else
    echo "[KO] au moins un chiffre"
fi

if [[ "$MDP" =~ [[:upper:]] ]]; then
    echo "[OK] au moins une majuscule"
    (( nb_regles++ ))
else
    echo "[KO] au moins une majuscule"
fi

if [[ "$MDP" =~ [[:lower:]] ]]; then
    echo "[OK] au moins une minuscule"
    (( nb_regles++ ))
else
    echo "[KO] au moins une minuscule"
fi

if [[ "$MDP" =~ [^[:alnum:]] ]]; then
    echo "[OK] au moins un caractère spécial"
    (( nb_regles++ ))
else
    echo "[KO] au moins un caractère spécial"
fi

if (( nb_regles == 5 )); then
    echo "Verdict : mot de passe conforme"
    exit 0
else
    echo "Verdict : mot de passe refusé ($nb_regles/5 règles respectées)"
    exit 1
fi