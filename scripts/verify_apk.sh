#!/usr/bin/env bash
set -euo pipefail

APK="${1:?Usage: verify_apk.sh <path-to-apk>}"
if [[ ! -f "$APK" ]]; then
  echo "ERROR: APK not found: $APK" >&2
  exit 1
fi

SDK_ROOT="${ANDROID_HOME:-${ANDROID_SDK_ROOT:-/opt/android-sdk}}"
BT_VERSION="$(ls "$SDK_ROOT/build-tools" | sort -V | tail -n 1)"
BT="$SDK_ROOT/build-tools/$BT_VERSION"

echo "Using Android build-tools: $BT_VERSION"
echo ""

echo "=== 1. APK Badging ==="
"$BT/aapt2" dump badging "$APK" | head -n 30

echo ""
echo "=== 2. 16KB Page-Size Zip Alignment Check ==="
"$BT/zipalign" -c -v -P 16 4 "$APK" | grep -E "libjni|resources\.arsc|classes\.dex|Verification"

echo ""
echo "=== 3. Signature Status ==="
if "$BT/apksigner" verify --verbose "$APK"; then
  echo "APK is signed."
else
  echo "APK is unsigned (expected: owner signs it themselves)."
fi

echo ""
echo "=== 4. File Size ==="
ls -lh "$APK"
