# GNOME Extensions Scraper: Shell Extensions, Downloads and Ratings

[![Apify Actor](https://img.shields.io/badge/Apify-Actor-blue?logo=apify)](https://apify.com/Turboextract/gnome-extensions)
[![License: MIT](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)
[![Pricing](https://img.shields.io/badge/pricing-%240.0005%20per%20extension-brightgreen)](#pricing)

**Export GNOME Shell extensions from extensions.gnome.org with downloads, popularity, rating, number of ratings, creator, supported GNOME versions, extension version, created and updated dates, homepage and screenshot.** Search by keyword or list the most downloaded, newest or trending extensions. No API key.

extensions.gnome.org lists about 3,500 approved extensions. Dash to Dock has 12.5 million downloads and Clipboard Indicator 2.7 million.

**Try it now →** [apify.com/Turboextract/gnome-extensions](https://apify.com/Turboextract/gnome-extensions)

---

## Why this exists

- extensions.gnome.org shows a few extensions per page.
- Checking which extensions support your GNOME version means opening each one.
- There is no export for a search or the full list.
- Linux teams and writers need extension data in one sheet.

---

## Who this is for

- **Extension developers** checking what already exists before they build
- **Linux distributions** choosing extensions to ship or recommend
- **IT teams** checking support for the GNOME version they run
- **Researchers** studying the Linux desktop ecosystem
- **Writers and creators** making top extension lists

---

## What you get

```json
{
  "name": "Clipboard Indicator",
  "uuid": "clipboard-indicator@tudmotu.com",
  "creator": "Tudmotu",
  "downloads": 2689365,
  "rating": 4.16,
  "ratingsCount": 569,
  "created": "2014-02-13",
  "gnomeVersions": ["51", "50", "49", "48", "47"],
  "latestGnomeVersion": "51",
  "extensionVersion": 74,
  "homepage": "https://github.com/Tudmotu/gnome-shell-extension-clipboard-indicator",
  "url": "https://extensions.gnome.org/extension/779/clipboard-indicator/"
}
```

The sample is shortened. Rows also include the description, popularity score, updated date, donation links, screenshot and icon.

---

## How it works

```mermaid
flowchart LR
    A[Keywords or full list] --> B[extensions.gnome.org search]
    B --> C[Extension details]
    C --> D[Filters: GNOME version, downloads, date]
    D --> E[Rows]
```

---

## Quick start

1. Click **Try for free**.
2. Add **Search keywords**, like `dock` or `weather`.
3. Leave it empty and pick **Most downloaded**, **Newest** or **Trending** for the full list.
4. Click **Start**, then export to CSV, JSON, Excel or Google Sheets.

### API

```bash
curl -X POST "https://api.apify.com/v2/acts/Turboextract~gnome-extensions/run-sync-get-dataset-items?token=YOUR_TOKEN" \
  -H "Content-Type: application/json" \
  -d '{"searchQueries": [], "sort": "downloads", "gnomeVersion": "49", "maxResults": 100}'
```

### Python

```python
from apify_client import ApifyClient

client = ApifyClient("YOUR_TOKEN")
run = client.actor("Turboextract/gnome-extensions").call(run_input={"searchQueries": ["workspace"]})
for row in client.dataset(run["defaultDatasetId"]).iterate_items():
    print(row["name"], row["downloads"], row["latestGnomeVersion"])
```

---

## Input fields

| Field | Default | What it does |
|---|---|---|
| `searchQueries` | clipboard | Words to search extensions |
| `sort` | downloads | Most downloaded, newest, trending or name |
| `gnomeVersion` | – | Only extensions for this GNOME Shell version |
| `minDownloads` | 0 | Skip extensions with fewer downloads |
| `createdWithinDays` | 0 | Only extensions first published in the last N days |
| `includeDetails` | true | Rating, popularity, created and updated dates |
| `maxResults` | 50 | Total cap per run |

---

## Pricing

**$0.0005 per extension delivered.** 1,000 extensions cost $0.50.

| Option | 1,000 extensions |
|---|---|
| **GNOME Extensions Scraper** | **$0.50** |
| Writing your own scripts | hours |
| Copying from extensions.gnome.org by hand | days |

---

## Common use cases

- **Compatibility checks**: which extensions support the GNOME version you ship
- **Market research**: the most downloaded and trending extensions
- **New release tracking**: extensions approved in the last month
- **Top lists**: ready data for articles and videos
- **Datasets**: Linux desktop ecosystem data for research or AI

---

## Tips for best results

- Set **GNOME version** to the version your users run, like `49`, before you recommend extensions.
- Pick **Newest** with **Created within days** set to 30 for recent approvals.
- Turn off **Include details** for a faster list without ratings and dates.

---

## Pairs well with

- [Flathub Apps](https://apify.com/Turboextract/flathub-apps): Linux desktop apps with installs
- [Snap Store Apps](https://apify.com/Turboextract/snap-store-apps): Snap packages for Linux
- [AUR Scraper](https://apify.com/Turboextract/aur-packages): Arch Linux user packages with votes

---

## FAQ

**Do I need a key?** No. The actor uses the public extensions.gnome.org API.

**Does it include extensions waiting for review?** No. It lists approved extensions you can install.

**Does it include creator emails?** No. Rows never include email addresses.

**What do the GNOME versions mean?** The GNOME Shell versions the extension supports, newest first.

**How fresh is the data?** Live. New approvals show up right away.

---

## SEO keywords

GNOME extensions scraper, GNOME Shell extensions list, extensions.gnome.org API, GNOME extension downloads, Linux desktop extensions dataset, GNOME 49 extensions, best GNOME extensions export

---

## Support

- Actor page: https://apify.com/Turboextract/gnome-extensions
- Issues and questions: open an issue in this repo
- Community Discord: https://discord.gg/8SrXSCpvgj

Built and maintained by [Turboextract](https://apify.com/Turboextract) on the Apify platform.

---

## License

The documentation and examples in this repository are MIT licensed. The actor itself runs on the Apify platform.
