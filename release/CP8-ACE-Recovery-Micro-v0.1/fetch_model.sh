#!/bin/sh
# CP8-ACE-Recovery-Micro-v0.1 — fetch + verify the checkpoint.
# FIXED 2026-12-18: the original URL pointed at a GitHub raw path that
# returns HTTP 404 (verified by direct request). Repointed to the
# canonical files rail, whose bytes were independently retrieved and
# SHA-256-verified against the published manifest the same day.
# Mirror: https://huggingface.co/Denniscp8222/CP8-ACE-Recovery-Micro-v0.1
# Hardened per DeepSeek's script review (temp file, verify, then mv).
set -eu

URL='https://files.asin-hhc.org/files/cp8/CP8-ACE-Recovery-Micro-v0.1/model.safetensors'
OUT='model.safetensors'
EXPECTED_SHA='11297bcb6bd88f3f1436be063efd30711b01258c849e6b1f40cdcb4f71795305'
TMP="${OUT}.part"

trap 'rm -f "$TMP"' EXIT INT TERM

echo "Downloading $OUT ..."
curl -sS -L --fail \
  --retry 3 --retry-delay 2 --retry-connrefused \
  --connect-timeout 30 --max-time 600 \
  -o "$TMP" "$URL"

echo "Verifying SHA-256 ..."
if command -v sha256sum >/dev/null 2>&1; then
  printf '%s  %s\n' "$EXPECTED_SHA" "$TMP" | sha256sum -c --status - || {
    echo "ERROR: SHA-256 mismatch for $OUT" >&2; exit 1; }
else
  printf '%s  %s\n' "$EXPECTED_SHA" "$TMP" | shasum -a 256 -c --status - || {
    echo "ERROR: SHA-256 mismatch for $OUT" >&2; exit 1; }
fi

mv -- "$TMP" "$OUT"
trap - EXIT INT TERM
echo "OK: $OUT downloaded and verified."
