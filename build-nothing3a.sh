#!/usr/bin/env bash
# build-nothing3a.sh - Nothing Phone 3a build wrapper for this fork.
# Usage: bash build-nothing3a.sh
# Standard release only, no region bypass. See DEVICES.md.
# Device: Nothing Phone 3a - Snapdragon 7s Gen 3, 8GB RAM, 6.77in 1080x2392 120Hz
set -euo pipefail
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
for arg in "$@"; do
  case "$arg" in
    --region-bypass|--bypass)
      echo "[Nothing 3a] region-bypass is disabled in this fork." >&2
      exit 1
      ;;
  esac
done
echo "[Nothing 3a] Snapdragon 7s Gen 3, 8GB RAM, standard only, no bypass"
exec bash "$SCRIPT_DIR/modules/builder/build_apk.sh" --no-bypass "$@"
