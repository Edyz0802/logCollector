#!/usr/bin/env bash
set -euo pipefail

TS="$(date +%F_%H%M%S)"
BASE="/opt/observability"
OUT="$BASE/backups"

mkdir -p "$OUT"
tar -czf "$OUT/obs-config-$TS.tar.gz" "$BASE/config" "$BASE/compose"
tar -czf "$OUT/obs-data-$TS.tar.gz" "$BASE/data"

echo "Backup completato in $OUT"
