<p align="center"><img src="images/banner-en.png" alt="HiTechCloud RDAP SDK"></p>

# HiTechCloud RDAP SDK: showcase

**English** · [Tiếng Việt](SHOWCASE.vi.md) · [Back to README](../../README.md)

Look up domains, nameservers and entities of HiTechCloud RDAP from 11 languages.

Download: [PowerPoint](hitechcloud-rdap-sdk-en.pptx) · [PDF](hitechcloud-rdap-sdk-en.pdf)

## Structured data instead of text parsing

| Before | With this project |
| --- | --- |
| WHOIS text is parsed with fragile patterns | RDAP returns JSON with dates, status and nameservers |
| A missing domain looks like any other error | A 404 becomes a typed not-found error |
| Each language in the company needs its own client code | One manifest generates 11 clients with the same groups and behaviour |
| Timeouts and rate limits are handled differently in every script | 30 s timeout, up to 3 retries and typed errors in every language |

## Four lookups and four legacy calls

<img src="images/features-en.png" alt="Domain; Nameserver; Entity; Legacy text; One API in 11 languages; No API key to manage">

## One lookup

<img src="images/flow-en.png" alt="Create the client → Ask → Read → Handle 404">

## What the repository contains

| Part | What it does |
| --- | --- |
| 11 language folders | Client source, README, example and unit tests for each language |
| sdk-manifest.json | The API description that all clients are generated from: 9 endpoints |
| Endpoint groups: 3 | system, rdap, legacy |
| hitechcloud-rdap-laravel | Separate Laravel package built on the PHP client |
| GitHub releases | Built packages, checksums and the changelog of each version |

## First call in a few minutes

1. Install the package for your language, see the Install table
2. Run the example in the examples folder of your language

```bash
# PHP (Packagist) and Rust (crates.io)
composer require hitechcloud/rdap-sdk
cargo add hitechcloud-rdap

# Python and Go, from the release tag
REPO=github.com/hitechcloudvn/hitechcloud-rdap-sdk
pip install "git+https://$REPO@v0.2.1#subdirectory=python"
go get $REPO/go@v0.2.1
```

## Before you go live

- **Names at HiTechCloud only.** The server answers for domains it is responsible for, not for every TLD
- **60 requests per minute per IP.** Cache answers when you check lists of names
- **Not on every registry yet.** PHP and Rust are on public registries; npm, PyPI, Maven, NuGet, RubyGems and pub.dev install from the release

## Deck preview

[<img src="images/deck-en.png" alt="Deck preview">](hitechcloud-rdap-sdk-en.pdf)
