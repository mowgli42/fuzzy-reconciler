#!/usr/bin/env bash
# Tear down processes recorded by start.sh (idempotent).
set -euo pipefail
: "${CHECKOUT_ARTIFACTS:?}"

if [[ ! -f "${CHECKOUT_ARTIFACTS}/pids.txt" ]]; then
  exit 0
fi

while read -r pid; do
  [[ -n "$pid" ]] || continue
  kill "$pid" 2>/dev/null || true
  pkill -P "$pid" 2>/dev/null || true
done <"${CHECKOUT_ARTIFACTS}/pids.txt"