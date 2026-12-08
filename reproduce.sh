#!/usr/bin/env bash
set -euo pipefail

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
DUMP_ROOT="/home/gonic/lineage_17"
SYNC_VENDOR=""

usage() {
  cat <<EOF
Usage: $0 [--dump-root <dir>] [--sync-vendor <vendor_dir>]

Rebuilds all VoLTE / IMS binaries, framework JARs, and imsservice.apk from
virgin SM-M105M (M105MUBUACWC2) system/vendor dumps verified against
SHA256SUMS.base.
EOF
}

while [[ $# -gt 0 ]]; do
  case "$1" in
    --dump-root)
      DUMP_ROOT="$2"
      shift 2
      ;;
    --sync-vendor)
      SYNC_VENDOR="$2"
      shift 2
      ;;
    -h|--help)
      usage
      exit 0
      ;;
    *)
      echo "Unknown option: $1" >&2
      usage
      exit 1
      ;;
  esac
done

echo "[1/6] Verifying virgin stock blobs in $DUMP_ROOT against SHA256SUMS.base..."
(cd "$DUMP_ROOT" && sha256sum -c "$REPO_DIR/SHA256SUMS.base")

OUT_DIR="$REPO_DIR/build/out"
rm -rf "$OUT_DIR"
mkdir -p \
  "$OUT_DIR/system/bin" \
  "$OUT_DIR/system/etc/init" \
  "$OUT_DIR/system/etc/permissions" \
  "$OUT_DIR/system/framework" \
  "$OUT_DIR/system/lib" \
  "$OUT_DIR/system/priv-app/imsservice" \
  "$OUT_DIR/vendor/lib"

echo "[2/6] Patching vendor RIL libraries (libsec-ril.so, libsec-ril-dsds.so)..."
python3 "$REPO_DIR/scripts/patch_ril.py" \
  "$DUMP_ROOT/m10lte_q_vendor/lib/libsec-ril.so" \
  "$OUT_DIR/vendor/lib/libsec-ril.so"
python3 "$REPO_DIR/scripts/patch_ril.py" \
  "$DUMP_ROOT/m10lte_q_vendor/lib/libsec-ril-dsds.so" \
  "$OUT_DIR/vendor/lib/libsec-ril-dsds.so"

echo "[3/6] Patching native IMS stack (libsec-ims.so)..."
python3 "$REPO_DIR/scripts/patch_sec_ims.py" \
  "$DUMP_ROOT/m10lte_q_system/system/lib/libsec-ims.so" \
  "$OUT_DIR/system/lib/libsec-ims.so"

echo "[4/6] Patching imsmanager.jar (SystemProperties + minimal OneUI shims)..."
python3 "$REPO_DIR/scripts/patch_imsmanager.py" \
  "$DUMP_ROOT/m10lte_q_system/system/framework/imsmanager.jar" \
  "$OUT_DIR/system/framework/imsmanager.jar"

echo "[5/6] Patching globalsettings.json, building SecCompatImsService bridge and imsservice.apk..."
python3 "$REPO_DIR/scripts/patch_ims_json.py" \
  "$REPO_DIR/imsservice/res/raw/globalsettings.json"
"$REPO_DIR/scripts/build_bridge.sh"
"$REPO_DIR/scripts/build_ims_apk.sh"
cp "$REPO_DIR/build/imsservice.apk" "$OUT_DIR/system/priv-app/imsservice/imsservice.apk"

echo "[6/6] Copying unmodified virgin IMS blobs and generating SHA256SUMS.out..."
SYS_SRC="$DUMP_ROOT/m10lte_q_system/system"
for jar in EpdgManager.jar rcsopenapi.jar svemanager.jar vsimmanager.jar; do
  cp "$SYS_SRC/framework/$jar" "$OUT_DIR/system/framework/$jar"
done
for xml in \
  epdgmanager_library.xml \
  imsmanager_library.xml \
  rcsopenapi_library.xml \
  svemanager_library.xml \
  vsimservice_library.xml \
  privapp-permissions-com.sec.imsservice.xml; do
  cp "$SYS_SRC/etc/permissions/$xml" "$OUT_DIR/system/etc/permissions/$xml"
done
cp "$SYS_SRC/bin/imsd" "$OUT_DIR/system/bin/imsd"
cp "$SYS_SRC/etc/init/imsd.rc" "$OUT_DIR/system/etc/init/imsd.rc"
for lib in \
  libAudioTranscoder.so \
  libSRTP.so \
  libaresdns.so \
  libcurl2.so \
  libevs_float.so \
  libmediarelayengine.so \
  libresampler_ims.so; do
  cp "$SYS_SRC/lib/$lib" "$OUT_DIR/system/lib/$lib"
done

(cd "$OUT_DIR" && find system vendor -type f | sort | xargs sha256sum > "$OUT_DIR/SHA256SUMS.out")
echo "[OK] Staged $(wc -l < "$OUT_DIR/SHA256SUMS.out") artifacts in $OUT_DIR"

if [[ -n "$SYNC_VENDOR" ]]; then
  echo "[SYNC] Copying staged artifacts to $SYNC_VENDOR/proprietary/..."
  mkdir -p "$SYNC_VENDOR/proprietary"
  cp -a "$OUT_DIR/system" "$SYNC_VENDOR/proprietary/"
  cp -a "$OUT_DIR/vendor/lib/." "$SYNC_VENDOR/proprietary/vendor/lib/"
  echo "[OK] Synced into $SYNC_VENDOR/proprietary/"
fi
