// Run Public Tenders Spain & Brazil with the Apify JavaScript client (apify-client 3.x, Node.js 22.15+).
// npm install apify-client@^3
// export APIFY_TOKEN=...   (never hard-code the token)
import { ApifyClient } from 'apify-client';

const ACTOR_ID = 'inkset-labs~public-tenders-es-pt';
const client = new ApifyClient({ token: process.env.APIFY_TOKEN });

const input = {
  "countries": [
    "ES",
    "BR"
  ],
  "keywords": [
    "limpieza",
    "limpeza"
  ],
  "statuses": [
    "open"
  ],
  "maxItems": 20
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
