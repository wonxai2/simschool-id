#!/usr/bin/env bash
set -euo pipefail

if (( $# != 1 )) || [[ $1 != api && $1 != web ]]; then
  echo "Penggunaan: $0 api|web" >&2
  exit 2
fi
exec "$(dirname "${BASH_SOURCE[0]}")/build-deploy-docker.sh" "$1"
