// Run Bulk File & Image Downloader with the Apify JavaScript client (apify-client 3.x, Node.js 22.15+).
// npm install apify-client@^3
// export APIFY_TOKEN=...   (never hard-code the token)
import { ApifyClient } from 'apify-client';

const ACTOR_ID = 'inkset-labs~bulk-file-downloader';
const client = new ApifyClient({ token: process.env.APIFY_TOKEN });

const input = {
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
};

const run = await client.actor(ACTOR_ID).call(input);

const { items } = await client.dataset(run.defaultDatasetId).listItems();
for (const item of items) {
    if (item.status === 'error') {
        console.error(item.url ?? item.query, item.error.code, item.error.message);
        continue;
    }
    console.log(JSON.stringify(item).slice(0, 300));
}
