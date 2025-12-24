#!/usr/bin/env bash
set -euo pipefail

API_URL="http://localhost:3001/health"
MAX_TRIES=18
SLEEP=5
i=0

echo "Checking API health at ${API_URL}"

# Wait for API to be healthy
until curl -sSf "${API_URL}" >/dev/null 2>&1 || [ $i -ge $MAX_TRIES ]; do
  i=$((i+1))
  echo "  attempt $i/$MAX_TRIES..."
  sleep $SLEEP
done

if [ $i -ge $MAX_TRIES ]; then
  echo "ERROR: API did not become healthy in time."
  exit 1
fi

echo "API is healthy. Checking seeded data..."

# Check /attractions endpoint
resp=$(curl -s "http://localhost:3001/attractions" || true)

if echo "$resp" | grep -qi "name"; then
  echo "SUCCESS: Attractions endpoint returned data."
  exit 0
else
  echo "ERROR: Attractions endpoint did not return expected data."
  echo "Response was:"
  echo "$resp"
  exit 2
fi
