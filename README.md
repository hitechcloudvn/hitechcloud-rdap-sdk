> **English** | [Tiếng Việt](README.vi.md)

# HiTechCloud RDAP SDK

[![CI](https://github.com/hitechcloudvn/hitechcloud-rdap-sdk/actions/workflows/ci.yml/badge.svg)](https://github.com/hitechcloudvn/hitechcloud-rdap-sdk/actions/workflows/ci.yml)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](LICENSE)

Public RDAP (RFC 7480-9083) service of the HiTechCloud registrar, plus legacy plain-text check/WHOIS endpoints. No authentication; personal data redacted.

Official SDKs for **HiTechCloud RDAP** in 8 languages: TypeScript, Python, Go, PHP, Java, C#, Ruby, Rust. 9 endpoints in 3 groups, all generated from one manifest so every language behaves the same.

| | |
|---|---|
| API base URL | `https://rdap.hitechcloud.vn` |
| Authentication | None (public endpoints) |
| Portal (keys, settings) | <https://rdap.hitechcloud.vn/help> |
| Documentation | <https://developers.hitechcloud.vn/ten-mien> |
| Products | [/tra-cuu-vong-doi-ten-mien-whois-ten-mien](https://hitechcloud.vn/tra-cuu-vong-doi-ten-mien-whois-ten-mien), [/ten-mien](https://hitechcloud.vn/ten-mien) |
| Laravel package | [hitechcloudvn/hitechcloud-rdap-laravel](https://github.com/hitechcloudvn/hitechcloud-rdap-laravel) |

## Configuration

| Environment variable | Meaning |
|---|---|
| `HITECHCLOUD_RDAP_URL` | Base URL (default `https://rdap.hitechcloud.vn`) |

Every option can also be passed to the client constructor. Requests time out after 30 s. `429` responses are retried for every method and `502`/`503`/`504` or network errors only for idempotent requests (GET, or calls marked idempotent), up to 3 times, honouring `Retry-After` and otherwise using exponential backoff with jitter; a requested wait longer than 30 s is returned as an error instead.

> Public, CORS * on RDAP responses. Paths also accepted with /rdap prefix (e.g. /rdap/domain/{name}).

## Install

Packages are built and attached to every [GitHub release](https://github.com/hitechcloudvn/hitechcloud-rdap-sdk/releases); registry publishing (npm, PyPI, Packagist, Maven Central, NuGet, RubyGems, crates.io) is prepared and switched on once the registry tokens are configured.

| Language | Install |
|---|---|
| TypeScript / JavaScript (Node.js 18+) | `npm install https://github.com/hitechcloudvn/hitechcloud-rdap-sdk/releases/download/v0.1.0/hitechcloud-rdap-0.1.0.tgz` |
| Python 3.10+ | `pip install "hitechcloud-rdap @ git+https://github.com/hitechcloudvn/hitechcloud-rdap-sdk@v0.1.0#subdirectory=python"` |
| Go 1.21+ | `go get github.com/hitechcloudvn/hitechcloud-rdap-sdk/go@v0.1.0` |
| PHP 8.1+ | add `{"type": "vcs", "url": "https://github.com/hitechcloudvn/hitechcloud-rdap-sdk"}` to `repositories`, then `composer require hitechcloud/rdap-sdk:^0.1` |
| Java 17+ | download `hitechcloud-rdap-0.1.0.jar` from the release (Maven `vn.hitechcloud:hitechcloud-rdap:0.1.0` once published) |
| C# / .NET 8 | download `HiTechCloud.Rdap.0.1.0.nupkg` from the release (`dotnet add package HiTechCloud.Rdap` once published) |
| Ruby 3.1+ | `gem "hitechcloud-rdap", git: "https://github.com/hitechcloudvn/hitechcloud-rdap-sdk", tag: "v0.1.0", glob: "ruby/*.gemspec"` |
| Rust (stable) | `hitechcloud-rdap = { git = "https://github.com/hitechcloudvn/hitechcloud-rdap-sdk", tag = "v0.1.0" }` |

## Quick start

**TypeScript**

```ts
import { Rdap } from "hitechcloud-rdap";

const client = new Rdap({  });
const result = await client.system.health();
```

**Python**

```python
from hitechcloud_rdap import Rdap

client = Rdap()  # reads HITECHCLOUD_RDAP_* from the environment
result = client.system.health()
```

**Go**

```go
client, err := rdap.NewClient(rdap.Options{}) // reads HITECHCLOUD_RDAP_*
result, err := client.System.Health(ctx)
```

Every language folder ([`typescript/`](typescript/), [`python/`](python/), [`go/`](go/), [`php/`](php/), [`java/`](java/), [`csharp/`](csharp/), [`ruby/`](ruby/), [`rust/`](rust/)) has its own README, an example and tests.

## Endpoints

| Group | Method | Path | Description |
|---|---|---|---|
| `system` | GET | `/health` | RDAP service health. |
| `rdap` | GET | `/help` | RDAP help: conformance, terms of service and supported queries (application/rdap+json). |
| `rdap` | GET | `/domain/{name}` | RDAP domain lookup (RFC 9083) for domains sponsored by this registrar and the HiTechCloud registry TLDs; personal data redacted. |
| `rdap` | GET | `/nameserver/{name}` | RDAP nameserver lookup (HiTechCloud registry TLDs only; others 404). |
| `rdap` | GET | `/entity/{handle}` | RDAP entity lookup (registry contacts/registrars of HiTechCloud registry TLDs). |
| `legacy` | GET | `/api2/check_exists.php` | Legacy availability check: 1 available, 0 registered, -1 error (text/plain); format=text gives AVAILABLE/REGISTERED/ERROR. |
| `legacy` | GET | `/api2/rdap_check.php` | Legacy check returning AVAILABLE/REGISTERED/ERROR (text/plain). |
| `legacy` | GET | `/api2/whois.php` | Legacy WHOIS text (redacted). |
| `legacy` | GET | `/api2/rdap_whois.php` | Legacy RDAP-derived WHOIS text. |

Call any other path with the generic `request` method of each client.

## Errors

HTTP errors raise typed errors carrying `status`, the machine-readable `code` from the response body, `message`, `body` and headers: authentication (401), permission denied (403), not found (404), conflict (409), validation (400/422), rate limit (429, with `retryAfter`) and server errors (5xx). Network failures and timeouts raise a network error. The service returns errors as `application/rdap+json {"rdapConformance":[…],"notices":[…],"errorCode":404,"title":"Not Found","description":["…"]}`.
## Limits

RDAP: 60 requests/min per IP (429 with RDAP error body). Legacy /api2: 600 requests/min per IP. WHOIS port 43 is a separate service.

## Development

The SDKs are generated by `hitechcloud-sdk-generator` from [`sdk-manifest.json`](sdk-manifest.json); fix the manifest or the generator rather than editing generated files. CI runs the linters and unit tests of every language plus CodeQL on each pull request.

## Related

[HiTechCloud User API SDK](https://github.com/hitechcloudvn/hitechcloud-sdk) · [CLI](https://github.com/hitechcloudvn/hitechcloud-cli) · [Developer docs](https://developers.hitechcloud.vn/sdk) · [Customer MCP](https://developers.hitechcloud.vn/mcp-khach-hang)

## License

[MIT](LICENSE)
