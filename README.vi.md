<p align="center"><img src="docs/presentation/images/banner-vi.png" alt="SDK HiTechCloud RDAP: Tra cứu tên miền, nameserver và entity trên HiTechCloud RDAP từ 11 ngôn ngữ"></p>

# SDK HiTechCloud RDAP

[English](README.md) · **Tiếng Việt**

Bộ thư viện cho dịch vụ RDAP công khai của nhà đăng ký HiTechCloud (RFC 7480 đến 9083), kèm các endpoint văn bản kiểu cũ để kiểm tra tồn tại và xem WHOIS. Dành cho lập trình viên cần dữ liệu tên miền có cấu trúc. Không cần khoá; dữ liệu cá nhân đã được máy chủ che.

**Showcase**: [tính năng, luồng xử lý, thành phần](docs/presentation/SHOWCASE.vi.md) · **Bài giới thiệu**: [PowerPoint](docs/presentation/hitechcloud-rdap-sdk-vi.pptx), [PDF](docs/presentation/hitechcloud-rdap-sdk-vi.pdf)

<p align="center"><img src="docs/presentation/images/features-vi.png" alt="Bốn kiểu tra cứu và bốn lời gọi kiểu cũ: Tên miền; Nameserver; Entity; Văn bản kiểu cũ; Một API, 11 ngôn ngữ; Không cần quản lý khoá"></p>

## Cách hoạt động

<p align="center"><img src="docs/presentation/images/flow-vi.png" alt="Tạo client → Hỏi → Đọc → Xử lý 404"></p>

## Thông tin nhanh

[![CI](https://github.com/hitechcloudvn/hitechcloud-rdap-sdk/actions/workflows/ci.yml/badge.svg)](https://github.com/hitechcloudvn/hitechcloud-rdap-sdk/actions/workflows/ci.yml)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](LICENSE)

| Mục | Giá trị |
| --- | --- |
| URL gốc của API | `https://rdap.hitechcloud.vn` |
| Xác thực | Không cần (endpoint công khai) |
| Cổng quản lý (tạo khoá, cấu hình) | <https://rdap.hitechcloud.vn/help> |
| Tài liệu | <https://developers.hitechcloud.vn/ten-mien> |
| Sản phẩm | [/tra-cuu-vong-doi-ten-mien-whois-ten-mien](https://hitechcloud.vn/tra-cuu-vong-doi-ten-mien-whois-ten-mien), [/ten-mien](https://hitechcloud.vn/ten-mien) |
| Package Laravel | [hitechcloudvn/hitechcloud-rdap-laravel](https://github.com/hitechcloudvn/hitechcloud-rdap-laravel) |

## Cài đặt

Gói được build và đính kèm trong từng [GitHub release](https://github.com/hitechcloudvn/hitechcloud-rdap-sdk/releases); gói PHP có trên Packagist, crate Rust có trên crates.io, gói Kotlin có trên GitHub Packages, gói Swift dùng thẳng qua tag git; việc đăng lên npm, PyPI, Maven Central, NuGet, RubyGems, pub.dev đã chuẩn bị sẵn và sẽ bật khi có tài khoản/token registry.

| Ngôn ngữ | Cài đặt |
|---|---|
| TypeScript / JavaScript (Node.js 18+) | `npm install https://github.com/hitechcloudvn/hitechcloud-rdap-sdk/releases/download/v0.2.1/hitechcloud-rdap-0.2.1.tgz` |
| Python 3.10+ | `pip install "hitechcloud-rdap @ git+https://github.com/hitechcloudvn/hitechcloud-rdap-sdk@v0.2.1#subdirectory=python"` |
| Go 1.21+ | `go get github.com/hitechcloudvn/hitechcloud-rdap-sdk/go@v0.2.1` |
| PHP 8.1+ | `composer require hitechcloud/rdap-sdk` ([Packagist](https://packagist.org/packages/hitechcloud/rdap-sdk)) |
| Java 17+ | tải `hitechcloud-rdap-0.2.1.jar` trong release (Maven `vn.hitechcloud:hitechcloud-rdap:0.2.1` khi đã đăng) |
| C# / .NET 8 | tải `HiTechCloud.Rdap.0.2.1.nupkg` trong release (`dotnet add package HiTechCloud.Rdap` khi đã đăng) |
| Ruby 3.1+ | `gem "hitechcloud-rdap", git: "https://github.com/hitechcloudvn/hitechcloud-rdap-sdk", tag: "v0.2.1", glob: "ruby/*.gemspec"` |
| Rust (stable) | `cargo add hitechcloud-rdap` ([crates.io](https://crates.io/crates/hitechcloud-rdap)) |
| Kotlin (JVM 8+, Android) | `implementation("vn.hitechcloud:hitechcloud-rdap-kotlin:0.2.1")` từ GitHub Packages ([cấu hình](kotlin/README.md#install); Maven Central khi đã đăng) |
| Swift 5.9+ (iOS 15+, macOS 12+, Linux) | `.package(url: "https://github.com/hitechcloudvn/hitechcloud-rdap-sdk.git", from: "0.2.1")`, product `HiTechCloudRdap` |
| Dart 3.3+ / Flutter | `hitechcloud_rdap: {git: {url: https://github.com/hitechcloudvn/hitechcloud-rdap-sdk.git, path: dart, ref: v0.2.1}}` (`dart pub add hitechcloud_rdap` khi đã lên pub.dev) |

## Bắt đầu nhanh

**TypeScript**

```ts
import { Rdap } from "hitechcloud-rdap";

const client = new Rdap();
const result = await client.system.health();
```

**Python**

```python
from hitechcloud_rdap import Rdap

client = Rdap()  # đọc HITECHCLOUD_RDAP_* từ biến môi trường
result = client.system.health()
```

**Go**

```go
client, err := rdap.NewClient(rdap.Options{}) // đọc HITECHCLOUD_RDAP_*
result, err := client.System.Health(ctx)
```

**Kotlin**

```kotlin
val client = Rdap() // đọc HITECHCLOUD_RDAP_*
val result = client.system.health() // suspend
```

**Swift**

```swift
let client = try Rdap() // đọc HITECHCLOUD_RDAP_*
let result = try await client.system.health()
```

**Dart / Flutter**

```dart
final client = Rdap(); // đọc HITECHCLOUD_RDAP_*
final result = await client.system.health();
```

Mỗi thư mục ngôn ngữ ([`typescript/`](typescript/), [`python/`](python/), [`go/`](go/), [`php/`](php/), [`java/`](java/), [`csharp/`](csharp/), [`ruby/`](ruby/), [`rust/`](rust/), [`kotlin/`](kotlin/), [`swift/`](swift/), [`dart/`](dart/)) có README riêng, một ví dụ và bộ kiểm thử.

## Cấu hình

| Biến môi trường | Ý nghĩa |
|---|---|
| `HITECHCLOUD_RDAP_URL` | URL gốc (mặc định `https://rdap.hitechcloud.vn`) |

Mọi tuỳ chọn đều truyền được vào hàm tạo client. Mỗi yêu cầu hết hạn sau 30 giây. SDK thử lại tối đa 3 lần: `429` với mọi phương thức, `502`/`503`/`504` hoặc lỗi mạng chỉ với yêu cầu idempotent (GET hoặc lời gọi được đánh dấu idempotent); tôn trọng `Retry-After`, nếu không có thì backoff mũ kèm jitter; nếu máy chủ yêu cầu chờ quá 30 giây thì trả lỗi ngay.

> Dịch vụ công khai, phản hồi RDAP cho phép mọi origin (CORS). Đường dẫn cũng nhận tiền tố `/rdap`, ví dụ `/rdap/domain/{name}`.

## Danh sách endpoint

| Nhóm | Phương thức | Đường dẫn | Mô tả |
|---|---|---|---|
| `system` | GET | `/health` | Tình trạng dịch vụ RDAP. |
| `rdap` | GET | `/help` | Trợ giúp RDAP: chuẩn tuân thủ, điều khoản, truy vấn hỗ trợ (application/rdap+json). |
| `rdap` | GET | `/domain/{name}` | Tra RDAP tên miền (RFC 9083) do nhà đăng ký này quản lý và các TLD registry HiTechCloud; dữ liệu cá nhân đã che. |
| `rdap` | GET | `/nameserver/{name}` | Tra RDAP nameserver (chỉ TLD registry HiTechCloud; còn lại 404). |
| `rdap` | GET | `/entity/{handle}` | Tra RDAP entity (contact/nhà đăng ký của registry HiTechCloud). |
| `legacy` | GET | `/api2/check_exists.php` | Kiểm tra còn trống kiểu cũ: 1 trống, 0 đã đăng ký, -1 lỗi (text/plain); format=text trả AVAILABLE/REGISTERED/ERROR. |
| `legacy` | GET | `/api2/rdap_check.php` | Kiểm tra kiểu cũ trả AVAILABLE/REGISTERED/ERROR (text/plain). |
| `legacy` | GET | `/api2/whois.php` | WHOIS dạng văn bản kiểu cũ (đã che). |
| `legacy` | GET | `/api2/rdap_whois.php` | WHOIS văn bản lấy từ RDAP, kiểu cũ. |

Gọi các đường dẫn khác bằng phương thức `request` chung của client.

## Lỗi

Lỗi HTTP được ném thành lỗi có kiểu, mang `status`, mã lỗi `code` trong thân phản hồi, `message`, `body` và header: xác thực (401), không đủ quyền (403), không tìm thấy (404), xung đột (409), dữ liệu không hợp lệ (400/422), vượt giới hạn (429, kèm `retryAfter`), lỗi máy chủ (5xx). Lỗi mạng và hết thời gian chờ là lỗi mạng. Dịch vụ trả lỗi ở dạng `application/rdap+json {"rdapConformance":[…],"notices":[…],"errorCode":404,"title":"Not Found","description":["…"]}`.

## Giới hạn

RDAP: 60 lượt/phút/IP (429 kèm thân lỗi RDAP). /api2 kiểu cũ: 600 lượt/phút/IP. WHOIS cổng 43 là dịch vụ riêng.

## Phát triển

SDK được sinh bởi `hitechcloud-sdk-generator` từ [`sdk-manifest.json`](sdk-manifest.json); sửa manifest hoặc generator thay vì sửa tệp đã sinh. CI chạy lint, unit test của mọi ngôn ngữ và CodeQL trên từng pull request.

## Liên quan

[SDK HiTechCloud User API](https://github.com/hitechcloudvn/hitechcloud-sdk) · [CLI](https://github.com/hitechcloudvn/hitechcloud-cli) · [Tài liệu developers](https://developers.hitechcloud.vn/sdk) · [MCP khách hàng](https://developers.hitechcloud.vn/mcp-khach-hang)

## Giấy phép

[MIT](LICENSE)

## Tài liệu dự án

[Giấy phép](LICENSE) · [Chính sách bảo mật](SECURITY.md) · [Đóng góp](CONTRIBUTING.md) · [Quy tắc ứng xử](CODE_OF_CONDUCT.md) · [Hỗ trợ](SUPPORT.md) · [Nhật ký thay đổi](CHANGELOG.md)
