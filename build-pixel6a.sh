#!/usr/bin/env bash
# build-pixel6a.sh - Pixel 6a build wrapper for this fork.
# Usage: bash build-pixel6a.sh
# Standard release only, no region bypass. See MOTO-G40-FUSION.md / DEVICES.md.
# Device: Pixel 6a - Google Tensor, 6GB RAM / 128GB, 6.1in 1080x2400 60Hz
set -euo pipefail
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
for arg in "$@"; do
  case "$arg" in
    --region-bypass|--bypass)
      echo "[Pixel 6a] region-bypass is disabled in this fork." >&2
      exit 1
      ;;
  esac
done
echo "[Pixel 6a] Google Tensor, 6GB RAM, standard only, no bypass"
exec bash "$SCRIPT_DIR/modules/builder/build_apk.sh" --no-bypass "$@"
