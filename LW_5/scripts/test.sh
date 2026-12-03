#!/usr/bin/env bash
set -euo pipefail

IMAGE="lw5-web:ci"
CONTAINER="lw5-ci-test"
PORT="18080"

cleanup() {
    docker rm -f "$CONTAINER" >/dev/null 2>&1 || true
}
trap cleanup EXIT

echo "===== ЗАПУСК КОНТЕЙНЕРА ====="
cleanup
docker run -d \
    --name "$CONTAINER" \
    -p "127.0.0.1:${PORT}:5000" \
    -e APP_VERSION=2.0 \
    "$IMAGE"

echo "===== ОЧІКУВАННЯ ГОТОВНОСТІ ====="
for i in $(seq 1 20); do
    if curl -fsS "http://127.0.0.1:${PORT}/health" >/dev/null; then
        break
    fi
    sleep 1
done

echo "===== TEST 1: HEALTH ====="
curl -fsS "http://127.0.0.1:${PORT}/health"
echo

echo "===== TEST 2: HOME ====="
curl -fsS "http://127.0.0.1:${PORT}/" | tee /tmp/lw5-home.json
grep -q '"status":"running"' /tmp/lw5-home.json
grep -q '"version":"2.0"' /tmp/lw5-home.json

echo "===== TEST 3: VISIT ====="
curl -fsS "http://127.0.0.1:${PORT}/visit"
echo

echo "===== ALL TESTS PASSED ====="
