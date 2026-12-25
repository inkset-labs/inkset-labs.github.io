#!/usr/bin/env sh
# Run Bulk File & Image Downloader and get its results in a single HTTP call.
# Needs: export APIFY_TOKEN=...   (never paste the token in the script)
# The call waits for the run to finish (up to 300 s). For bigger batches, start a run
# with POST /v2/acts/<id>/runs and read the dataset when it finishes.
set -eu

curl -sS -X POST \
  "https://api.apify.com/v2/acts/inkset-labs~bulk-file-downloader/run-sync-get-dataset-items" \
  -H "Authorization: Bearer ${APIFY_TOKEN}" \
  -H "Content-Type: application/json" \
  -d '{
  "urls": [
    {
      "url": "https://inkset-labs.github.io/samples/factura-escaneada-es.pdf"
    },
    {
      "url": "https://inkset-labs.github.io/samples/nota-fiscal-pt.pdf"
    },
    {
      "url": "https://inkset-labs.github.io/samples/boleta-es.docx"
    }
  ]
}'
