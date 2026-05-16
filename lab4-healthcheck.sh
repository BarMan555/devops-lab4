#!/usr/bin/env bash
set -euo pipefail

URL="http://127.0.0.1:8000/"
STATUS=$(curl -o /dev/null -s -w "%{http_code}\n" "$URL" || true)

if [ "$STATUS" -eq 200 ]; then
    echo "OK: Service is running (200)"
    exit 0
else
    echo "FAIL: Status code $STATUS"
    exit 1
fi
