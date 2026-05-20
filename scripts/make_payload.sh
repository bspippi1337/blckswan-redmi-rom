#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
OUT="$ROOT/out"
PAYLOAD="$OUT/blckswan_payload"

rm -rf "$PAYLOAD"
mkdir -p "$PAYLOAD"/{system_ext/etc,product/etc,branding,scripts}

cp "$ROOT/debloat-packages.txt" "$PAYLOAD/product/etc/blckswan-debloat.txt"
cp "$ROOT/rom.config" "$PAYLOAD/system_ext/etc/blckswan.conf"

cat > "$PAYLOAD/scripts/debloat_no_root.sh" <<'SH'
#!/system/bin/sh
LIST="/product/etc/blckswan-debloat.txt"
[ -f "$LIST" ] || LIST="/sdcard/blckswan-debloat.txt"

echo "== BLCKSWAN USER-0 DEBLOAT =="
while read -r p; do
  [ -z "$p" ] && continue
  case "$p" in \#*) continue ;; esac
  if pm path "$p" >/dev/null 2>&1; then
    echo "[PURGE] $p"
    pm uninstall --user 0 "$p" >/dev/null 2>&1 || pm disable-user --user 0 "$p" >/dev/null 2>&1 || true
  fi
done < "$LIST"
SH

chmod +x "$PAYLOAD/scripts/debloat_no_root.sh"

cat > "$PAYLOAD/branding/README.txt" <<'TXT'
Drop BLCKSWAN wallpapers, bootanimation.zip and icons here.
The build workflow packages them into release artifacts.
TXT

cd "$OUT"
zip -qr "BLCKSWAN-payload.zip" "blckswan_payload"
sha256sum "BLCKSWAN-payload.zip" > "BLCKSWAN-payload.zip.sha256"

echo "[+] built $OUT/BLCKSWAN-payload.zip"
