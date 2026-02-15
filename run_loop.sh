#!/usr/bin/env bash
set -euo pipefail

cd "$(dirname "$0")"

LOOP_SECONDS="${LOOP_SECONDS:-60}"
TRADER_ARGS="${TRADER_ARGS:---live --quiet}"

echo "Starting fastloop trader with interval ${LOOP_SECONDS}s"

while true; do
  python3 fastloop_trader.py ${TRADER_ARGS} || true
  sleep "${LOOP_SECONDS}"
done
