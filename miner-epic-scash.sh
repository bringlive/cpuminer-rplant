#!/bin/sh
# Epic Cash (EPIC) + SatoshiCash (SCASH) dual - algos rx/epic + rx/scash
# The CPU mines Epic on its RandomX heights and the dual coin on the rest.
# Edit the two wallets below. The miner automatically connects to the nearest
# working stratum region (Europe / Asia / North America) - you only give the ports.
WALLET_EPIC=YOUR_EPIC_ADDRESS.worker
WALLET_DUAL=YOUR_SCASH_WALLET.worker

FOLDER=$( cd -- "$( dirname -- "$0" )" >/dev/null 2>&1 && pwd )
while :; do
    "$FOLDER"/cpuminer-rplant -a rx/epic -o 7050 -u "$WALLET_EPIC" -a rx/scash -o 7019 -u "$WALLET_DUAL"
    echo "restarting in 5s..."; sleep 5
done
