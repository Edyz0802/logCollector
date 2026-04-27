#!/usr/bin/env bash
set -euo pipefail

if [[ $# -ne 2 ]]; then
  echo "Uso: $0 <config-backup.tar.gz> <data-backup.tar.gz>"
  exit 1
fi

CONFIG_BKP="$1"
DATA_BKP="$2"
BASE="/opt/observability"

cd "$BASE/compose"
docker compose down
tar -xzf "$CONFIG_BKP" -C /
tar -xzf "$DATA_BKP" -C /
docker compose up -d

echo "Restore completato."
