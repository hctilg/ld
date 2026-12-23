#!/usr/bin/env bash

milliseconds() {
    date +%s%3N
}

rand() {
    local seed=$1
    local min=$2
    local max=$3

    echo $(( (seed % (max - min + 1)) + min ))
}

read -rp "Number of participants: " max

# dice=$(shuf -i 1-6 -n 1)
read -rp "Number on the dice: " dice

hash=$(printf '%s:%s' "$(milliseconds)" "$dice" | sha256sum | cut -d' ' -f1)

decimal=$(printf 'ibase=16; %s\n' "${hash^^}" | bc | tr -d '\\\n')

random=$(rand "$decimal" 1 "$max")

echo "Winner: $random"
