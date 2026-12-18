#!/bin/sh
# BlockZero (BLOZ) - algo rx/blockzero
# Edit WALLET below. The miner automatically connects to the nearest working
# stratum region (Europe / Asia / North America) - you only give the port.
WALLET=YOUR_WALLET.worker

FOLDER=$( cd -- "$( dirname -- "$0" )" >/dev/null 2>&1 && pwd )
while :; do
    "$FOLDER"/cpuminer-rplant -a rx/blockzero -o 7170 -u "$WALLET"
    echo "restarting in 5s..."; sleep 5
done
