#!/usr/bin/env sh
# Run Image Downloader & Converter and get its results in a single HTTP call.
# Needs: export APIFY_TOKEN=...   (never paste the token in the script)
# The call waits for the run to finish (up to 300 s). For bigger batches, start a run
# with POST /v2/acts/<id>/runs and read the dataset when it finishes.
set -eu

curl -sS -X POST \
  "https://api.apify.com/v2/acts/inkset-labs~image-downloader-converter/run-sync-get-dataset-items" \
  -H "Authorization: Bearer ${APIFY_TOKEN}" \
  -H "Content-Type: application/json" \
  -d '{
  "urls": [
    {
      "url": "https://inkset-labs.github.io/guides/download-images-from-csv.html"
    }
  ]
}'
