#!/bin/sh
# Tidecoin (TDC) - algo yespowertide
# Edit WALLET below. The miner automatically connects to the nearest working
# stratum region (Europe / Asia / North America) - you only give the port.
WALLET=YOUR_WALLET.worker

FOLDER=$( cd -- "$( dirname -- "$0" )" >/dev/null 2>&1 && pwd )
while :; do
    "$FOLDER"/cpuminer-rplant -a yespowertide -o 7059 -u "$WALLET"
    echo "restarting in 5s..."; sleep 5
done
