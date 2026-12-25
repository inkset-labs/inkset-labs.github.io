#!/usr/bin/env sh
# Convert one document through the Actor's standby HTTP endpoint (low latency, no run setup).
# Needs: export APIFY_TOKEN=...   (sent as a header, never in the URL)
set -eu

# 1) From a public URL
curl -sS -X POST "https://inkset-labs--document-to-markdown.apify.actor/convert" \
  -H "Authorization: Bearer ${APIFY_TOKEN}" \
  -H "Content-Type: application/json" \
  -d '{ "url": "https://inkset-labs.github.io/samples/nota-fiscal-pt.pdf", "outputProfile": "agent" }'

# 2) From a local file, sent as base64 (keep it under the size limit)
FILE="contrato.pdf"
printf '{"fileName":"%s","base64":"%s","languages":"spa+por"}' \
  "$(basename "$FILE")" "$(base64 < "$FILE" | tr -d '\n')" > /tmp/convert-request.json
curl -sS -X POST "https://inkset-labs--document-to-markdown.apify.actor/convert" \
  -H "Authorization: Bearer ${APIFY_TOKEN}" \
  -H "Content-Type: application/json" \
  --data-binary @/tmp/convert-request.json
