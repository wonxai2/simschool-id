#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "${BASH_SOURCE[0]}")"

if (( $# > 1 )) || [[ $# == 1 && $1 != api && $1 != web ]]; then
  echo "Penggunaan: $0 [api|web]" >&2
  exit 2
fi

if [[ ! -r .env ]]; then
  echo "Siapkan .env dari .env.example dan sesuaikan kredensial produksi terlebih dahulu." >&2
  exit 1
fi

# Biarkan Compose membaca kombinasi file produksi yang dibuat install.sh.
compose=(docker compose --env-file .env)
if [[ -z ${COMPOSE_FILE:-} ]] && ! grep -Eq '^[[:space:]]*COMPOSE_FILE[[:space:]]*=' .env; then
  compose+=(-f docker-compose.prod.yml)
fi

"${compose[@]}" config --quiet
if (( $# )); then
  "${compose[@]}" build "$1"
  "${compose[@]}" up -d --no-build --no-deps --force-recreate --wait "$1"
else
  "${compose[@]}" build api web
  "${compose[@]}" up -d --no-build --wait
fi
"${compose[@]}" ps "$@"
