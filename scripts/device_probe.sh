#!/usr/bin/env bash
set -euo pipefail

OUT="${1:-device_probe.txt}"

adb shell '
echo "=== BLCKSWAN DEVICE PROBE ==="
echo
getprop ro.product.brand
getprop ro.product.manufacturer
getprop ro.product.model
getprop ro.product.device
getprop ro.product.name
getprop ro.build.fingerprint
getprop ro.boot.verifiedbootstate
getprop ro.boot.flash.locked
getprop ro.boot.vbmeta.device_state
getprop ro.boot.slot_suffix
getprop ro.boot.dynamic_partitions
getprop ro.treble.enabled
getprop ro.vendor.build.security_patch
getprop ro.build.version.release
getprop ro.build.version.sdk
' | tee "$OUT"

echo
echo "[+] saved: $OUT"
