#!/usr/bin/env bash
# GNOME Extensions Scraper - curl examples
# Replace YOUR_TOKEN with an Apify API token (https://console.apify.com/account/integrations).

set -euo pipefail

ACTOR="Turboextract~gnome-extensions"
TOKEN="${APIFY_TOKEN:-YOUR_TOKEN}"

# 1. Most downloaded extensions for GNOME 49 (start a run)
curl -sS -X POST "https://api.apify.com/v2/acts/${ACTOR}/runs?token=${TOKEN}" \n  -H "Content-Type: application/json" \n  -d '{
    "searchQueries": [],
    "sort": "downloads",
    "gnomeVersion": "49",
    "maxResults": 100
  }'

# 2. Search dock extensions (start a run)
curl -sS -X POST "https://api.apify.com/v2/acts/${ACTOR}/runs?token=${TOKEN}" \n  -H "Content-Type: application/json" \n  -d '{
    "searchQueries": [
      "dock"
    ],
    "maxResults": 50
  }'

# 3. Extensions approved in the last 30 days (wait and get the dataset items in one call)
curl -sS -X POST "https://api.apify.com/v2/acts/${ACTOR}/run-sync-get-dataset-items?token=${TOKEN}" \n  -H "Content-Type: application/json" \n  -d '{
    "searchQueries": [],
    "sort": "newest",
    "createdWithinDays": 30,
    "maxResults": 100
  }'
