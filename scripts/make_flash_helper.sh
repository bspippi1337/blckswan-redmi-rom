#!/usr/bin/env bash
set -euo pipefail

OUT="${1:-out/blckswan_flash_helper.sh}"
mkdir -p "$(dirname "$OUT")"

cat > "$OUT" <<'SH'
#!/usr/bin/env bash
set -euo pipefail

echo "== BLCKSWAN FLASH HELPER =="
echo "This script refuses to flash blindly."

adb get-state >/dev/null

echo "[*] device:"
adb shell getprop ro.product.model
adb shell getprop ro.product.device
adb shell getprop ro.boot.flash.locked
adb shell getprop ro.boot.vbmeta.device_state

LOCKED="$(adb shell getprop ro.boot.flash.locked | tr -d "\r")"
if [ "$LOCKED" = "1" ]; then
  echo "[!] bootloader locked. Stop."
  exit 2
fi

echo
echo "Next safe step:"
echo "  fastboot reboot fastboot"
echo "  fastboot devices"
echo
echo "Actual flashing intentionally not automated until image/codename is verified."
SH

chmod +x "$OUT"
echo "[+] wrote $OUT"
