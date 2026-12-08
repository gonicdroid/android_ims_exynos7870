#!/usr/bin/env bash
set -euo pipefail

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
SEC_DIR="/home/gonic/lineage_17/build/target/product/security"

mkdir -p "$REPO_DIR/build"
apktool b --use-aapt2 -q "$REPO_DIR/imsservice" -o "$REPO_DIR/build/imsservice.unsigned.apk"
zipalign -f -p 4 "$REPO_DIR/build/imsservice.unsigned.apk" "$REPO_DIR/build/imsservice.apk"
apksigner sign \
  --key "$SEC_DIR/platform.pk8" \
  --cert "$SEC_DIR/platform.x509.pem" \
  "$REPO_DIR/build/imsservice.apk"
apksigner verify "$REPO_DIR/build/imsservice.apk"
echo "[OK] Built and signed $REPO_DIR/build/imsservice.apk"
