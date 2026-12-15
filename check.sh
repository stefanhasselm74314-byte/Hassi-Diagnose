#!/usr/bin/env bash
set -euo pipefail
mkdir -p dist
base64 -d release/feed.b64 >dist/update.txt
head -n1 dist/update.txt | base64 -d >dist/signature
tail -n+2 dist/update.txt >dist/body
openssl dgst -sha256 -verify public.pem -signature dist/signature dist/body
mapfile -t f <dist/body
[[ ${f[0]} == de.hassi.diagnose && ${f[1]} =~ ^[0-9]+$ && ${f[2]} =~ ^[0-9]+$ && ${f[3]} =~ ^[0-9]+(\.[0-9]+)+$ && ${f[4]} =~ ^[a-f0-9]{64}$ ]]
apk="Hassi-Diagnose-${f[3]}.apk"
base64 -d release/app.b64 >"dist/$apk"
echo "${f[4]}  dist/$apk" | sha256sum --check
echo "v${f[3]}" >dist/tag
