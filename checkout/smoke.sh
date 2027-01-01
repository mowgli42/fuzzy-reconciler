#!/usr/bin/env bash
# Fast liveness: API health, UI shell, proxied presets, pytest suite.
set -euo pipefail
: "${PORT:?}"
: "${API_PORT:?}"

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
cd "$ROOT"

health="$(curl -fsS "http://127.0.0.1:${API_PORT}/api/health")"
grep -q '"status"[[:space:]]*:[[:space:]]*"ok"' <<<"$health"
grep -q 'fuzzy-reconciler' <<<"$health"

curl -fsS "http://127.0.0.1:${PORT}/" | grep -q 'Fuzzy Reconciler'

curl -fsS "http://127.0.0.1:${PORT}/api/presets" | grep -q '\['

make test