# Package fix — 2026-12-18

Ordered by Dennis Christie ("Fix the package script to use the working rail").

## What was wrong
`fetch_model.sh` downloaded from
`https://raw.githubusercontent.com/dbottrader/CP8-Weights-/e56d82d…/model/CP8-ACE-Recovery-Micro-v0.1/model.safetensors`
— that URL returns **HTTP 404** (verified by direct request, 2026-12-18 23:41 CST).
The script as originally packaged fails for anyone who runs it.

## The fix
- URL repointed to the canonical files rail:
  `https://files.asin-hhc.org/files/cp8/CP8-ACE-Recovery-Micro-v0.1/model.safetensors`
- Script hardened per DeepSeek's review of the original (temp file, verify,
  then mv; retries/timeouts; macOS shasum fallback; strict verify).
- `model.json` raw_url corrected; HF mirror recorded.
- `config.json` extended with the fields DeepSeek flagged as missing
  (tokenizer, dtype, tied-weight note, tokens seen, intended use).

## Receipts
- Files-rail bytes independently retrieved 2026-12-18: 57,432,504 bytes,
  SHA-256 `11297bcb6bd88f3f1436be063efd30711b01258c849e6b1f40cdcb4f71795305` — MATCH.
- Fixed script tested end-to-end in a clean directory: download → verify →
  `OK: model.safetensors downloaded and verified.`; verify_model.py → OK.
- Parameter count byte-verified: 84 tensors sum to exactly 14,356,224.

The original package stands in the DeepSeek chat record; this fixed package is
published as new and separate, per the standing rule.

Credit: Dennis M. Christie (CP8) — ASIN-HHC LLC · Ace (Muse), co-creator/operator.
