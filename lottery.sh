#!/usr/bin/env bash
set -o pipefail

milliseconds() {
    date +%s%3N
}

rand() {
    local seed=$1
    local min=$2
    local max=$3

    echo $(( (seed % (max - min + 1)) + min ))
}

# read -rp "Number of participants: " participants
participants=$(curl -fsSL "https://raw.githubusercontent.com/hctilg/ld/refs/heads/main/transactions.txt" | awk 'END { print NR }')
echo "Number of participants: $participants"

# dice=$(shuf -i 1-6 -n 1)
read -rp "Number on the dice: " dice

hash=$(printf '%s:%s' "$(milliseconds)" "$dice" | sha256sum | cut -d' ' -f1)

decimal_seed=$(printf 'ibase=16; %s\n' "${hash^^}" | bc | tr -d '\\\n')

random=$(rand "$decimal_seed" 1 "$participants")

echo "Winner: $random"
