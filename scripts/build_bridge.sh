#!/usr/bin/env bash
set -euo pipefail

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
JAVA_LIBS="/home/gonic/lineage_17/out/target/common/obj/JAVA_LIBRARIES"
CORE_OJ="$JAVA_LIBS/core-oj_intermediates/classes.jar"
CORE_LA="$JAVA_LIBS/core-libart_intermediates/classes.jar"
FW_JAR="$JAVA_LIBS/framework_intermediates/classes.jar"
IMS_JAR="$JAVA_LIBS/ims-common_intermediates/classes.jar"
R8_JAR="/home/gonic/lineage_17/prebuilts/r8/r8-master.jar"
JAVAC="/home/gonic/lineage_17/prebuilts/jdk/jdk8/linux-x86/bin/javac"
JAVA="/home/gonic/lineage_17/prebuilts/jdk/jdk9/linux-x86/bin/java"

TMP_DIR="$(mktemp -d)"
trap 'rm -rf "$TMP_DIR"' EXIT

mkdir -p "$TMP_DIR/classes" "$TMP_DIR/dex"
"$JAVAC" -source 1.8 -target 1.8 \
  -bootclasspath "$CORE_OJ:$CORE_LA:$FW_JAR:$IMS_JAR" \
  -d "$TMP_DIR/classes" \
  "$REPO_DIR/bridge/com/google/ims/SecCompatImsService.java"

"$JAVA" -cp "$R8_JAR" com.android.tools.r8.D8 \
  --min-api 29 \
  --lib "$CORE_OJ" \
  --lib "$CORE_LA" \
  --lib "$FW_JAR" \
  --lib "$IMS_JAR" \
  --output "$TMP_DIR/dex" \
  $(find "$TMP_DIR/classes" -name '*.class')

baksmali d -o "$TMP_DIR/smali" "$TMP_DIR/dex/classes.dex"
rm -f "$REPO_DIR/imsservice/smali/com/google/ims/SecCompatImsService"*.smali \
      "$REPO_DIR/imsservice/smali/com/google/ims/-$\$Lambda\$SecCompatImsService"*.smali
cp -r "$TMP_DIR/smali/com/google/ims/"* "$REPO_DIR/imsservice/smali/com/google/ims/"
echo "[OK] Built SecCompatImsService smali into imsservice/smali/com/google/ims/"
