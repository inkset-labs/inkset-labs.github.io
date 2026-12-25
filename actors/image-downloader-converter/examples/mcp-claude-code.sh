#!/usr/bin/env sh
# Add the official Apify MCP server to Claude Code, exposing only this Actor as a tool.
# Option A: OAuth (a browser window opens on first use; no token stored by you).
claude mcp add --transport http apify "https://mcp.apify.com?tools=inkset-labs/image-downloader-converter"

# Option B: token from the environment (export APIFY_TOKEN=... first).
# claude mcp add --transport http apify "https://mcp.apify.com?tools=inkset-labs/image-downloader-converter" \
#   --header "Authorization: Bearer ${APIFY_TOKEN}"
