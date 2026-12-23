#!/usr/bin/env bash
# Build G'Okeyboard lokal dari tree smali ini.
# Pemakaian:
#   scripts/build.sh [keystore] [alias]
# Tanpa keystore: hasil APK unsigned di dist/.
# Dengan keystore: apksigner meminta password secara interaktif
# (password tidak disimpan di mana pun).
# Alat yang dibutuhkan: apktool, zipalign, apksigner, aapt2 (opsional,
# untuk badging). Lokasinya bisa diatur lewat APKTOOL, ZIPALIGN,
# APKSIGNER, AAPT2.
set -euo pipefail

cd "$(dirname "$0")/.."

APKTOOL="${APKTOOL:-apktool}"
ZIPALIGN="${ZIPALIGN:-zipalign}"
APKSIGNER="${APKSIGNER:-apksigner}"
AAPT2="${AAPT2:-aapt2}"

KEYSTORE="${1:-}"
ALIAS="${2:-GREO27}"

mkdir -p dist
UNSIGNED="dist/G_Okeyboard_unsigned.apk"
ALIGNED="dist/G_Okeyboard_aligned.apk"

echo "==> apktool b"
"$APKTOOL" b . -o "$UNSIGNED"

echo "==> zipalign 16 KB"
"$ZIPALIGN" -f -P 16 4 "$UNSIGNED" "$ALIGNED"
"$ZIPALIGN" -c -P 16 4 "$ALIGNED"

if command -v "$AAPT2" >/dev/null 2>&1; then
  "$AAPT2" dump badging "$ALIGNED" | head -5
fi

if [ -n "$KEYSTORE" ]; then
  SIGNED="dist/G_Okeyboard_signed.apk"
  echo "==> apksigner sign (alias $ALIAS)"
  "$APKSIGNER" sign --ks "$KEYSTORE" --ks-key-alias "$ALIAS" \
    --out "$SIGNED" "$ALIGNED"
  "$APKSIGNER" verify --verbose --print-certs "$SIGNED"
  echo "Selesai: $SIGNED"
else
  echo "Selesai (unsigned): $ALIGNED"
fi
