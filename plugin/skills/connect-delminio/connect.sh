#!/usr/bin/env bash
# Connects the project in the current folder to Delminio.
#
#   bash connect.sh https://app.delminio.com      (or the address of your own Delminio)
#
# 1. It downloads the connection script from that address, and the manifest of the release.
# 2. It checks the manifest's signature with Delminio's release key, written below, and that
#    the script is the one in the manifest. The key's private half is not on the server.
# 3. Only then does it run the script. If a check fails, it runs nothing.
#
# The script it runs is public: kit/en/aggancia.sh in github.com/delminio-dev/delminio-client
set -euo pipefail

KEY='ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIOpJpAP6o9ATpruI8Stf85bQMwgmrVlsmY3JSvkDDwl0'

stop() { printf '❌ %s\n' "$*" >&2; exit 1; }

address=${1:-}
address=${address%/}
[[ "$address" =~ ^https?://[A-Za-z0-9._-]+(:[0-9]+)?(/[A-Za-z0-9._/-]*)?$ ]] \
  || stop 'Give the address of your Delminio, for example: bash connect.sh https://app.delminio.com'
for c in curl python3 ssh-keygen; do
  command -v "$c" >/dev/null || stop "«$c» is missing: install it and run this again."
done

d=$(mktemp -d)
trap 'rm -rf "$d"' EXIT
curl -fsS -m 60 "$address/static/kit/FIRMA" -o "$d/manifest" \
  && curl -fsS -m 60 "$address/static/kit/FIRMA.sig" -o "$d/manifest.sig" \
  && curl -fsS -m 60 "$address/connect.sh?segnaposto=1" -o "$d/connection.sh" \
  || stop "Delminio doesn't answer at $address, or isn't up to date: check the address, then ask whoever runs it."

printf 'rilasci@delminio.com %s\n' "$KEY" > "$d/signers"
ssh-keygen -Y verify -f "$d/signers" -I rilasci@delminio.com -n delminio-kit \
  -s "$d/manifest.sig" < "$d/manifest" >/dev/null 2>&1 \
  || stop "The release at $address is not signed by Delminio: nothing was run."
python3 - "$d/manifest" "$d/connection.sh" <<'PY' || stop "The script at $address is not the one Delminio signed: nothing was run."
import hashlib, sys
lines = open(sys.argv[1], encoding="utf-8").read().splitlines()
digest = hashlib.sha256(open(sys.argv[2], "rb").read()).hexdigest()
sys.exit(0 if lines[:1] and lines[0].startswith("delminio-kit ") and f"{digest} aggancia.sh" in lines[1:] else 1)
PY

echo "✅ $(head -1 "$d/manifest"): signed by Delminio."
DELMINIO_URL="$address" bash "$d/connection.sh"
