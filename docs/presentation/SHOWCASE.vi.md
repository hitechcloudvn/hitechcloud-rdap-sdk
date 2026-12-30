<p align="center"><img src="images/banner-vi.png" alt="SDK HiTechCloud RDAP"></p>

# Showcase: SDK HiTechCloud RDAP

[English](SHOWCASE.md) · **Tiếng Việt** · [Về README](../../README.vi.md)

Tra cứu tên miền, nameserver và entity trên HiTechCloud RDAP từ 11 ngôn ngữ.

Tải về: [PowerPoint](hitechcloud-rdap-sdk-vi.pptx) · [PDF](hitechcloud-rdap-sdk-vi.pdf)

## Dữ liệu có cấu trúc thay cho tách văn bản

| Trước đây | Với dự án này |
| --- | --- |
| Văn bản WHOIS phải tách bằng mẫu dễ vỡ | RDAP trả JSON có ngày, trạng thái và nameserver |
| Tên miền không tồn tại trông như mọi lỗi khác | Mã 404 trở thành lỗi not-found có kiểu riêng |
| Mỗi ngôn ngữ trong công ty lại phải viết một client riêng | Một manifest sinh ra 11 client cùng nhóm hàm, cùng cách hoạt động |
| Mỗi script xử lý hết giờ và giới hạn tần suất một kiểu | Hết giờ sau 30 giây, thử lại tối đa 3 lần, lỗi có kiểu ở mọi ngôn ngữ |

## Bốn kiểu tra cứu và bốn lời gọi kiểu cũ

<img src="images/features-vi.png" alt="Tên miền; Nameserver; Entity; Văn bản kiểu cũ; Một API, 11 ngôn ngữ; Không cần quản lý khoá">

## Một lượt tra cứu

<img src="images/flow-vi.png" alt="Tạo client → Hỏi → Đọc → Xử lý 404">

## Kho mã gồm những gì

| Thành phần | Nhiệm vụ |
| --- | --- |
| 11 thư mục ngôn ngữ | Mã nguồn client, README, ví dụ và unit test cho từng ngôn ngữ |
| sdk-manifest.json | Mô tả API dùng để sinh mọi client: 9 endpoint |
| Nhóm endpoint: 3 | system, rdap, legacy |
| hitechcloud-rdap-laravel | Gói Laravel riêng, xây trên client PHP |
| GitHub release | Gói đã build, mã kiểm tra và ghi chú thay đổi của từng phiên bản |

## Gọi API lần đầu trong vài phút

1. Cài gói cho ngôn ngữ của bạn, xem bảng Cài đặt
2. Chạy tệp mẫu trong thư mục examples của ngôn ngữ bạn dùng

```bash
# PHP (Packagist) and Rust (crates.io)
composer require hitechcloud/rdap-sdk
cargo add hitechcloud-rdap

# Python and Go, from the release tag
REPO=github.com/hitechcloudvn/hitechcloud-rdap-sdk
pip install "git+https://$REPO@v0.2.1#subdirectory=python"
go get $REPO/go@v0.2.1
```

## Trước khi chạy thật

- **Chỉ tên miền tại HiTechCloud.** Máy chủ chỉ trả lời cho tên miền thuộc phạm vi của mình, không phải mọi TLD
- **60 yêu cầu mỗi phút mỗi IP.** Hãy lưu tạm kết quả khi kiểm tra danh sách tên miền
- **Chưa có trên mọi registry.** PHP và Rust có trên registry công khai; npm, PyPI, Maven, NuGet, RubyGems và pub.dev cài từ bản release

## Xem trước bài giới thiệu

[<img src="images/deck-vi.png" alt="Xem trước bài giới thiệu">](hitechcloud-rdap-sdk-vi.pdf)
