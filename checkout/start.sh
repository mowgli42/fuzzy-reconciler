#!/usr/bin/env bash
# Start FastAPI + Vite on checkout-assigned loopback ports.
set -euo pipefail
: "${CHECKOUT_ARTIFACTS:?}"
: "${PORT:?}"
: "${API_PORT:?}"
: "${LOOP_ROOT:?}"

# shellcheck source=/dev/null
source "${LOOP_ROOT}/scripts/checkout/_lib.sh"

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
cd "$ROOT"

PIDS="${CHECKOUT_ARTIFACTS}/pids.txt"
: >"$PIDS"

if [[ ! -x .venv/bin/uvicorn ]]; then
  make install
fi

export PYTHONPATH=src
.venv/bin/uvicorn fuzzy_reconciler.api.app:app --host 127.0.0.1 --port "$API_PORT" \
  >>"${CHECKOUT_ARTIFACTS}/backend.log" 2>&1 &
echo $! >>"$PIDS"
wait_for_port "$API_PORT" 45

cd frontend
npm run dev -- --host 127.0.0.1 --port "$PORT" \
  >>"${CHECKOUT_ARTIFACTS}/frontend.log" 2>&1 &
echo $! >>"$PIDS"
cd "$ROOT"
wait_for_port "$PORT" 45