<p align="center">
  <a href="https://www.piloterr.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=iaai-scraper"><img src="images/banner.png" alt="IAAI Scraper API by Piloterr – scrape IAAI data as JSON" width="100%"></a>
</p>

# IAAI Scraper API

[![Discord](https://img.shields.io/badge/Discord-Join%20the%20community-5865F2?logo=discord&logoColor=white)](https://discord.gg/CFj3ph8aHU) [![Get API key](https://img.shields.io/badge/Piloterr-Get%20a%20free%20API%20key-111827)](https://app.piloterr.com/register?utm_source=github&utm_medium=referral&utm_campaign=iaai-scraper) [![API docs](https://img.shields.io/badge/Docs-OpenAPI-0EA5E9)](https://app.piloterr.com/openapi) [![License: MIT](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)

The **Piloterr IAAI Scraper API** lets you extract public data from IAAI as **clean, structured JSON** — no proxies, headless browsers or HTML parsing to maintain. Endpoints available in production:

- **IAAI Lot API** — Read one IAAI auction vehicle from its lot number or URL: damage, odometer, title status, engine, branch, auction date and minimum bid as JSON.
- **IAAI Search API** — Search IAAI vehicle auctions by keyword or search URL and get each lot with damage, odometer, location, actual cash value and auction date.

Use it for listing monitoring, price benchmarks, stock sourcing or market analytics on second-hand and vehicle marketplaces.

| Endpoint | Path | Credits | What you get |
|---|---|---|---|
| [IAAI Lot API](#iaai-lot-api) | `/v2/iaai/lot` | 100 | Read one IAAI auction vehicle from its lot number or URL |
| [IAAI Search API](#iaai-search-api) | `/v2/iaai/search` | 200 | Search IAAI vehicle auctions by keyword or search URL and get each lot with damage, odometer, location, actual cash value and auction date. |

## Table of contents

- [How it works](#how-it-works)
- [IAAI Lot API](#iaai-lot-api)
- [IAAI Search API](#iaai-search-api)
- [Code examples in other languages](#code-examples-in-other-languages)
- [Practical use cases](#practical-use-cases)
- [Why Piloterr?](#why-piloterr)
- [FAQ](#faq)
- [Official SDKs](#official-sdks)
- [Related scrapers](#related-scrapers)
- [Support](#support)

## How it works

1. **Create a free Piloterr account** and copy your API key from the [dashboard](https://app.piloterr.com/register?utm_source=github&utm_medium=referral&utm_campaign=iaai-scraper).
2. **Send a `GET` (or `POST`) request** to `https://api.piloterr.com/v2/...` with the header `x-api-key: YOUR_API_KEY`.
3. **Receive structured JSON** — Piloterr handles rendering, proxies, retries and parsing.

```bash
export PILOTERR_API_KEY="your-api-key"
pip install requests        # Python
# TypeScript: Node.js 18+ (native fetch), run with `npx tsx file.ts`
```

> Every endpoint accepts both `GET` (query string) and `POST` (JSON body with the same fields).

## IAAI Lot API

Read one IAAI auction vehicle from its lot number or URL: damage, odometer, title status, engine, branch, auction date and minimum bid as JSON.

`GET | POST https://api.piloterr.com/v2/iaai/lot` · **100 credits per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `query` | string | ✅ | IAAI lot number or lot URL. |

### Python example

```python
import json
import os
import requests

response = requests.get(
    "https://api.piloterr.com/v2/iaai/lot",
    headers={"x-api-key": os.environ["PILOTERR_API_KEY"]},
    params={
        "query": "47442814",
    },
    timeout=120,
)
response.raise_for_status()
data = response.json()

print(json.dumps(data, indent=2, ensure_ascii=False)[:2000])
```

### TypeScript example

```typescript
type IaaiLot = {
  id?: string;
  url?: string;
  vin?: string;
  city?: string;
  fuel?: string;
  keys?: string;
  loss?: string;
  make?: string;
  year?: number;
  color?: string;
  drive?: string;
  image?: string;
  model?: string;
  state?: string;
  title?: string;
  branch?: string;
  engine?: string;
  currency?: string;
  odometer?: number;
  start_code?: string;
  minimum_bid?: number;
  auction_date?: string;
  stock_number?: string;
  title_status?: string;
  transmission?: string;
  [key: string]: unknown;
};

const params = new URLSearchParams({
  "query": "47442814",
});

const response = await fetch(`https://api.piloterr.com/v2/iaai/lot?${params}`, {
  headers: { "x-api-key": process.env.PILOTERR_API_KEY! },
});
if (!response.ok) throw new Error(`Piloterr error ${response.status}: ${await response.text()}`);

const data = (await response.json()) as IaaiLot;

console.log(JSON.stringify(data, null, 2).slice(0, 2000));
```

<details>
<summary><b>POST variant</b></summary>

```http
POST https://api.piloterr.com/v2/iaai/lot
x-api-key: YOUR_API_KEY
Content-Type: application/json

{"query": "47442814"}
```
</details>

### Output example

Example response from the API reference, abridged — real values depend on the page you scrape.

```json
{
  "id": "47442814",
  "url": "https://www.iaai.com/VehicleDetail/47442814~US",
  "vin": "3N1AB7AP2HL******",
  "city": "Avenel",
  "fuel": "Gasoline",
  "keys": "Present",
  "loss": "Other",
  "make": "NISSAN",
  "year": 2017,
  "color": "BLACK",
  "drive": "FWD",
  "image": "https://vis.iaai.com/dimensions?imageKeys=47442814~SID",
  "model": "SENTRA",
  "state": "NJ",
  "title": "2017 NISSAN SENTRA SV",
  "branch": "Avenel New Jersey (NJ)",
  "engine": "1.8L I-4 DOHC, VVT, regular , 124HP",
  "currency": "USD",
  "odometer": 75339,
  "start_code": "Run & Drive",
  "minimum_bid": 0,
  "auction_date": "12/28/2026 2:30:00 PM +00:00",
  "stock_number": "46941726",
  "title_status": "CLEAR (New Jersey)",
  "transmission": "Automatic"
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `id` | string | Lot number. |
| `url` | string | URL of the lot page. |
| `vin` | string | VIN as shown publicly, partly masked. |
| `city` | string | City of the vehicle. |
| `fuel` | string | Fuel type. |
| `keys` | string | Key or fob availability. |
| `loss` | string | Type of loss. |
| `make` | string | Vehicle make. |
| `year` | integer | Model year. |
| `color` | string | Exterior color. |
| `drive` | string | Drive line. |
| `image` | string | URL of the main image. |
| `model` | string | Vehicle model. |
| `state` | string | State code. |
| `title` | string | Year, make, model and series. |
| `branch` | string | Selling branch. |
| `engine` | string | Engine description. |
| `currency` | string | Currency code of the bid. |
| `odometer` | integer | Odometer reading in miles. |
| `start_code` | string | Start condition published for the lot. |
| `minimum_bid` | integer | Minimum bid of the lot, or its buy-now amount when none is published. |
| `auction_date` | string | Auction date and time, as published. |
| `stock_number` | string | IAAI stock number. |
| `title_status` | string | Title or sale document. |
| `transmission` | string | Transmission. |

## IAAI Search API

Search IAAI vehicle auctions by keyword or search URL and get each lot with damage, odometer, location, actual cash value and auction date.

`GET | POST https://api.piloterr.com/v2/iaai/search` · **200 credits per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `query` | string | ✅ | Keyword or an IAAI search URL. |

### Python example

```python
import json
import os
import requests

response = requests.get(
    "https://api.piloterr.com/v2/iaai/search",
    headers={"x-api-key": os.environ["PILOTERR_API_KEY"]},
    params={
        "query": "nissan",
    },
    timeout=120,
)
response.raise_for_status()
data = response.json()

print(json.dumps(data, indent=2, ensure_ascii=False)[:2000])
```

### TypeScript example

```typescript
type IaaiSearch = {
  results?: {
    id?: string;
    acv?: number;
    url?: string;
    vin?: string;
    image?: string;
    title?: string;
    currency?: string;
    location?: string;
    odometer?: number;
    body_style?: string;
    acv_display?: string;
    auction_date?: string;
    stock_number?: string;
    title_status?: string;
    primary_damage?: string;
    odometer_display?: string;
    secondary_damage?: unknown;
  }[];
  pagination?: {
    next?: unknown;
    page?: number;
    per_page?: number;
    total_pages?: number;
    total_results?: number;
  };
};

const params = new URLSearchParams({
  "query": "nissan",
});

const response = await fetch(`https://api.piloterr.com/v2/iaai/search?${params}`, {
  headers: { "x-api-key": process.env.PILOTERR_API_KEY! },
});
if (!response.ok) throw new Error(`Piloterr error ${response.status}: ${await response.text()}`);

const data = (await response.json()) as IaaiSearch;

console.log(JSON.stringify(data, null, 2).slice(0, 2000));
```

<details>
<summary><b>POST variant</b></summary>

```http
POST https://api.piloterr.com/v2/iaai/search
x-api-key: YOUR_API_KEY
Content-Type: application/json

{"query": "nissan"}
```
</details>

### Output example

Example response from the API reference, abridged — real values depend on the page you scrape.

```json
{
  "results": [
    {
      "id": "47442814",
      "acv": 1600,
      "url": "https://www.iaai.com/VehicleDetail/47442814~US",
      "vin": "3N1AB7AP2HL******",
      "image": "https://vis.iaai.com/resizer?imageKeys=47442814~SID~I1&width=400&height=300",
      "title": "2017 NISSAN SENTRA SV",
      "currency": "USD",
      "location": "Avenel New Jersey (New Jersey)",
      "odometer": 75339,
      "body_style": "Automobiles",
      "acv_display": "$1,600 USD",
      "auction_date": "Mon Dec 28, 8:30am CST",
      "stock_number": "46941726",
      "title_status": "Clear",
      "primary_damage": "Normal Wear & Tear",
      "odometer_display": "75,339 mi",
      "secondary_damage": null
    },
    {
      "id": "47433297",
      "acv": 2550,
      "url": "https://www.iaai.com/VehicleDetail/47433297~US",
      "vin": "5N1AR2MM4EC******",
      "image": "https://vis.iaai.com/resizer?imageKeys=47433297~SID~I1&width=400&height=300",
      "title": "2014 NISSAN PATHFINDER S",
      "currency": "USD",
      "location": "Northern Virginia (Virginia)",
      "odometer": 146452,
      "body_style": "SUVs",
      "acv_display": "$2,550 USD",
      "auction_date": "Mon Dec 28, 8:30am CST",
      "stock_number": "46932209",
      "title_status": "Clear",
      "primary_damage": "Normal Wear & Tear",
      "odometer_display": "146,452 mi",
      "secondary_damage": null
    }
  ],
  "pagination": {
    "next": null,
    "page": 1,
    "per_page": 100,
    "total_pages": 308,
    "total_results": 30708
  }
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `results[]` | object[] | Lots of the page: id, stock_number, title, url, image, title_status, damages, body_style, odometer, vin, location, acv, currency and auction_date. |
| `results[].id` | string |  |
| `results[].acv` | integer |  |
| `results[].url` | string |  |
| `results[].vin` | string |  |
| `results[].image` | string |  |
| `results[].title` | string |  |
| `results[].currency` | string |  |
| `results[].location` | string |  |
| `results[].odometer` | integer |  |
| `results[].body_style` | string |  |
| `results[].acv_display` | string |  |
| `results[].auction_date` | string |  |
| `results[].stock_number` | string |  |
| `results[].title_status` | string |  |
| `results[].primary_damage` | string |  |
| `results[].odometer_display` | string |  |
| `results[].secondary_damage` | null |  |
| `pagination` | object | page, per_page (lots returned), total_results and total_pages as counted by IAAI, and next (null). |
| `pagination.next` | null |  |
| `pagination.page` | integer |  |
| `pagination.per_page` | integer |  |
| `pagination.total_pages` | integer |  |
| `pagination.total_results` | integer |  |

## Code examples in other languages

Ready-to-run examples live in the [`examples/`](examples) folder. Each one reads your key from the `PILOTERR_API_KEY` environment variable.

| Language | Lot | Search |
|---|---|---|
| cURL (Bash) | [`lot`](examples/curl/lot.sh) | [`search`](examples/curl/search.sh) |
| PHP | [`lot`](examples/php/lot.php) | [`search`](examples/php/search.php) |
| C# | [`lot`](examples/csharp/Lot.cs) | [`search`](examples/csharp/Search.cs) |
| Go | [`lot`](examples/go/lot.go) | [`search`](examples/go/search.go) |
| Java | [`lot`](examples/java/LotExample.java) | [`search`](examples/java/SearchExample.java) |
| Ruby | [`lot`](examples/ruby/lot.rb) | [`search`](examples/ruby/search.rb) |
| Node.js | [`lot`](examples/nodejs/lot.mjs) | [`search`](examples/nodejs/search.mjs) |

## Practical use cases

- **Listing monitoring** — Get alerted when new ads matching your criteria are published.
- **Price benchmarks** — Compute market prices per model, category or location.
- **Sourcing** — Find stock, vehicles, parts or equipment faster than manual browsing.
- **Market analytics** — Measure supply, turnover and pricing trends over time.
- **Data products** — Feed valuation models and dashboards with structured listings.

## Why Piloterr?

- **No infrastructure** — no proxies, headless browsers or CAPTCHA solving to run yourself.
- **Structured JSON** — stable, documented fields instead of brittle HTML selectors.
- **Pay per request** — transparent credit cost per endpoint, failed requests are retried for you.
- **One API key, hundreds of sources** — IAAI plus many other e-commerce, search and company data endpoints in the [Piloterr library](https://www.piloterr.com/library?utm_source=github&utm_medium=referral&utm_campaign=iaai-scraper).
- **Any language** — plain HTTPS + JSON, with examples for Python, TypeScript, cURL, PHP, C#, Go, Java, Ruby and Node.js.
- **Run it over a list** — [Piloterr Dataflow](https://github.com/piloterr/dataflow) calls this API for every row of a CSV or a list, once or on a schedule, and returns the results as a file, an alert or a webhook.

## FAQ

### Is it legal to scrape IAAI?

Collecting publicly available data is generally allowed in many jurisdictions, but rules depend on your country, the data you collect and how you use it. Avoid personal data unless you have a lawful basis, respect the website's terms where they apply, and get legal advice for your specific use case. This is not legal advice.

### Do I need proxies or a headless browser?

No. Piloterr handles rendering, proxy rotation and retries on its side. You only send an HTTPS request with your `x-api-key` header and receive JSON.

### How much does a request cost?

Credits per call: `/v2/iaai/lot` **100**, `/v2/iaai/search` **200**. See the [Piloterr website](https://www.piloterr.com?utm_source=github&utm_medium=referral&utm_campaign=iaai-scraper) for plans.

### What data does the IAAI API return?

Each endpoint returns structured JSON: **IAAI Lot** — `id`, `url`, `vin`, `city`, `fuel`, `keys`; **IAAI Search** — `results[]`, `results[].id`, `results[].acv`, `results[].url`, `results[].vin`, `results[].image`.

### Which languages are supported?

Any language that can make an HTTP request. This README shows Python and TypeScript; the [`examples/`](examples) folder contains cURL, PHP, C#, Go, Java, Ruby and Node.js.

## Official SDKs

Use Piloterr from your own language with a typed client:

| SDK | Package | Install |
| --- | --- | --- |
| Node.js | [`@piloterr/sdk`](https://www.npmjs.com/package/@piloterr/sdk) | `npm install @piloterr/sdk` |
| Python | [`piloterr`](https://pypi.org/project/piloterr/) | `pip install piloterr` |
| Go | [`piloterr-go`](https://pkg.go.dev/github.com/piloterr/piloterr-go) | `go get github.com/piloterr/piloterr-go` |
| .NET | [`Piloterr`](https://www.nuget.org/packages/Piloterr) | `dotnet add package Piloterr` |
| Ruby | [`piloterr`](https://rubygems.org/gems/piloterr) | `gem install piloterr` |
| PHP | [`piloterr/sdk`](https://packagist.org/packages/piloterr/sdk) | `composer require piloterr/sdk` |
| Java | [`piloterr-java`](https://github.com/piloterr/piloterr-java) | build from source, see its README |
| CLI | [`@piloterr/cli`](https://www.npmjs.com/package/@piloterr/cli) | `npm install -g @piloterr/cli` |
| MCP server | [`@piloterr/mcp`](https://www.npmjs.com/package/@piloterr/mcp) | `npx -y @piloterr/mcp` |

## Related scrapers

- [Agriaffaires Scraper API](https://github.com/piloterr/agriaffaires-scraper)
- [AllKeyShop Scraper API](https://github.com/piloterr/allkeyshop-scraper)
- [Amber Scraper API](https://github.com/piloterr/amberstudent-scraper)
- [Aqar Scraper API](https://github.com/piloterr/aqar-scraper)
- [Arabam Scraper API](https://github.com/piloterr/arabam-scraper)
- [Artnet Scraper API](https://github.com/piloterr/artnet-scraper)
- [All Piloterr scrapers on GitHub](https://github.com/piloterr)

## Support

- 💬 Join the [Piloterr Discord](https://discord.gg/CFj3ph8aHU) to ask questions and share what you build.
- 📚 Browse the [API reference (OpenAPI)](https://app.piloterr.com/openapi) and the [Piloterr library](https://www.piloterr.com/library?utm_source=github&utm_medium=referral&utm_campaign=iaai-scraper).
- 🔑 [Get your API key](https://app.piloterr.com/register?utm_source=github&utm_medium=referral&utm_campaign=iaai-scraper).

---

<p align="center">
  <a href="https://www.piloterr.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=iaai-scraper">
    <picture>
      <source media="(prefers-color-scheme: dark)" srcset="images/logo-dark.svg">
      <img src="images/logo.svg" alt="Piloterr" height="32">
    </picture>
  </a>
  <br>
  <sub>Built by <a href="https://www.piloterr.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=iaai-scraper">Piloterr</a> — web scraping APIs for e-commerce, search, real estate and more, one API key.</sub>
</p>

<sub>IAAI is a trademark of its respective owner. This repository is not affiliated with or endorsed by IAAI. Examples are released under the MIT license.</sub>
