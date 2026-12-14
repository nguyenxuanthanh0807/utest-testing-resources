# Bug Report Template — Kering Corporate (Cycle 5/6)

Copy nội dung dưới vào `cycles/kering-corporate-2026-12/bug-XX-<slug>/report.md` rồi điền.
Tối đa **3 bug** cho cycle này; chỉ cần **1 approved**.

---

## Title

`Windows 11 - <Area> - <Issue>` — **≤ 50 ký tự**

Đếm ký tự: prefix `Windows 11 - ` = 13 → phần `Area - Issue` còn **37** ký tự.
Prefix mobile `iPhone 15 - ` = 12 → còn **38**.

| Area gợi ý | Độ dài |
|---|---|
| `Site search` | 11 |
| `Kering Share` | 12 |
| `Publications` | 12 |
| `Governance` | 10 |
| `Job search` | 10 |
| `Press` / `Media` | 5 / 5 |
| `EP&L` | 5 |

## Form Fields

| Field | Value |
|---|---|
| **Type** | `Functional` / `Visual` / `Content` / `Performance` / `Crash` |
| **Frequency** | `Every Time` (3/3) · `Occasionally` (2/3) · `Hardly Ever` (1/3) |
| **Priority** | `Critical` / `High` / `Medium` / `Low` |
| **Source** | `Structured` (thấy khi chạy test case) / `Exploratory` (thấy khi tự khám phá) |
| **My Environments** | `Windows 11 Home - Chrome` |

## Body

```
Environment: Windows 11 Home - Chrome 1xx.x.xxxx.xx (64-bit) - kering.com (web) - WiFi
Site language: English (/en/)

Steps to Reproduce:
1. Open https://www.kering.com/en/<path>
2. <hành động chính xác, dùng đúng label trên UI, ví dụ click "Publications">
3. <hành động 2>
4. Observe <hiện tượng>

Expected Result:
<1-2 câu, mô tả hành vi ĐÚNG — không mô tả "nên có thêm">

Actual Result:
<2-4 câu, factual, không suy đoán nguyên nhân, không đề xuất fix>

Reproducibility: Reproduced X/X attempts (clear cache, reload between attempts).

Attachments:
- Screenshot (.png) - defect highlighted with a red rectangle
- Screen recording (.mp4) - full repro, no background noise
- Browser console log (.txt) - Chrome DevTools Console, PII removed
```

## Pre-submit Gate

- [ ] Title đúng format `Windows 11 - Area - Issue`, **đã đếm ≤ 50 ký tự**
- [ ] Type / Frequency / Priority / Source đã chọn đúng, Frequency khớp tỉ lệ repro thật
- [ ] My Environments chỉ có `Windows 11 Home - Chrome`
- [ ] Đã search tab **Issues** của cycle → **không duplicate**, không phải permutation của bug khác
- [ ] Không phải field validation / accessibility / usability / security
- [ ] Lỗi **thấy được với user thường** (không phải chỉ có trong console)
- [ ] Không phải minor visual / minor content / landscape / resize
- [ ] Đủ **3 file**: screenshot khung đỏ + mp4 không tạp âm + console `.txt`
- [ ] PII đã blur ở cả 3 file (email, tên, SĐT, địa chỉ, ảnh, tên job listing)
- [ ] Không có chữ "tester" / "test" / "qa" trong attachment, tên file, nội dung
- [ ] Repro ≥ 2 lần, đã ghi lại số lần
- [ ] Chưa vượt 3 bug trong cycle

## Evidence Folder

```
bug-XX-<slug>/
├── report.md
├── screenshot.png      # khung đỏ
├── recording.mp4       # gitignored
└── console.txt
```

## Ghi chú riêng cho site này

- **PDF**: nếu báo lỗi PDF, phải ghi rõ **tên tài liệu + năm + kích thước file** và chứng minh
  file tải về bị corrupt/sai nội dung, không chỉ "chậm".
- **Chart KER:FP**: nếu báo chart, phải ghi rõ **range nào** (Daily / Monthly / Multi-year) và
  giá trị kỳ vọng vs thực tế.
- **Job board**: tuyệt đối **không** submit application, **không** upload CV thật khi repro.
- **Brand links**: chỉ báo lỗi link điều hướng **từ kering.com**, không báo lỗi trên site brand.
