#!/usr/bin/env bash
set -euo pipefail

bash scripts/make_payload.sh
bash scripts/make_flash_helper.sh

mkdir -p out
cat > out/manifest.txt <<MAN
BLCKSWAN ROM MANIFEST
Built: $(date -u +"%Y-%m-%dT%H:%M:%SZ")
Commit: $(git rev-parse --short HEAD 2>/dev/null || echo unknown)
Strategy: GSI overlay first
MAN

sha256sum out/* 2>/dev/null | tee out/SHA256SUMS.txt || true
echo "[+] release artifacts ready in out/"
