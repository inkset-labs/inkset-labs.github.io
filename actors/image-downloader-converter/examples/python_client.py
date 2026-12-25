"""Run Image Downloader & Converter with the Apify Python client (apify-client 3.x).

pip install "apify-client>=3"
export APIFY_TOKEN=...   # never hard-code the token

In apify-client 3.x, call() returns a Run object (or None if the run could not be read):
read its fields as attributes (run.default_dataset_id), not as dict keys.
"""

import os

from apify_client import ApifyClient

ACTOR_ID = "inkset-labs~image-downloader-converter"

client = ApifyClient(os.environ["APIFY_TOKEN"])

run_input = {
    "urls": [
        {
            "url": "https://inkset-labs.github.io/guides/download-images-from-csv.html",
        },
    ],
}

run = client.actor(ACTOR_ID).call(run_input=run_input)
if run is None:
    raise SystemExit("The Actor run could not be read.")

for item in client.dataset(run.default_dataset_id).iterate_items():
    if item.get("status") == "error":
        print(item.get("url") or item.get("query"), "->", item["error"]["code"], item["error"]["message"])
        continue
    print({key: item[key] for key in list(item)[:8]})
