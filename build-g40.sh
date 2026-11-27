#!/usr/bin/env bash
# build-g40.sh - Moto G40 Fusion build wrapper for this fork.
#
# Usage:
#   bash build-g40.sh            # standard release, dist/antigravity.apk
#   bash build-g40.sh --fast     # fast uncompressed-assets iteration
#
# This fork deliberately has NO region-bypass build. Any --bypass /
# --region-bypass flag is rejected. The standard build keeps Google's
# original account eligibility checks.
#
# Device: Moto G40 Fusion - Snapdragon 732G, 6GB RAM / 128GB, 1080x2460 120Hz

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

for arg in "$@"; do
  case "$arg" in
    --region-bypass|--bypass)
      echo "[G40] region-bypass is disabled in this fork - use the standard build." >&2
      echo "[G40] See MOTO-G40-FUSION.md for why." >&2
      exit 1
      ;;
  esac
done

echo "[G40] Moto G40 Fusion - Snapdragon 732G, 6GB RAM, standard only, no bypass"
echo "[G40] LSE is native on 732G; liblse_compat is fallback only."
echo "[G40] Building: bash modules/builder/build_apk.sh --no-bypass $*"

exec bash "$SCRIPT_DIR/modules/builder/build_apk.sh" --no-bypass "$@"
