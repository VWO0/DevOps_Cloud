#!/bin/bash
set -euo pipefail

ROUTER="${1:?Вкажіть IP MikroTik}"
SERVER="${2:?Вкажіть IP iperf3 сервера}"
DURATION="${3:-30}"
OUT="results"

mkdir -p "$OUT"
STAMP=$(date +%Y%m%d_%H%M%S)

echo "===== ДАТА І ЧАС ====="
date

echo "===== PING ====="
ping -c 10 "$SERVER" | tee "$OUT/ping_$STAMP.txt"

echo "===== ROUTER RESOURCE ====="
ssh -o ConnectTimeout=5 "admin@$ROUTER" \
  "/system resource print; /system health print" \
  | tee "$OUT/router_$STAMP.txt"

echo "===== IPERF3 ====="
iperf3 -c "$SERVER" -t "$DURATION" -J \
  --logfile "$OUT/iperf_$STAMP.json"

echo "===== РЕЗУЛЬТАТ ====="
echo "$OUT/iperf_$STAMP.json"
