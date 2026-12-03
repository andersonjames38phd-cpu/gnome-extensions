"""GNOME Extensions Scraper - Python example.

pip install apify-client
export APIFY_TOKEN=your_token
"""
import os

from apify_client import ApifyClient

client = ApifyClient(os.environ["APIFY_TOKEN"])

# Most downloaded extensions for GNOME 49
run = client.actor("Turboextract/gnome-extensions").call(run_input={
    "searchQueries": [],
    "sort": "downloads",
    "gnomeVersion": "49",
    "maxResults": 100
})

# Stream every item
for item in client.dataset(run["defaultDatasetId"]).iterate_items():
    print(item.get("name"), item.get("downloads"), item.get("latestGnomeVersion"))

# Or fetch one page of items
page = client.dataset(run["defaultDatasetId"]).list_items(limit=100)
print(f"{page.total} items in dataset")
