# Bug #1 — Press News: không có cách xem tin cũ hơn 12 bài đầu

**Status:** 🟡 Draft — ⚠️ **Duplicate check 2026-12-14: xem `../issues-snapshot.md`**. Không có issue
trùng nguyên văn, nhưng cùng trang có **7339108 "Press News – Last 3 months filter shows news from
2016 to 2025"** và issue đó **đã bị Rejected (DNFI)** → rủi ro bị coi là permutation/by-design là
**trung bình–cao**. Cân nhắc trước khi nộp.

## Title (đã đếm ký tự)

```
Windows 11 - Press - Older articles unreachable
```
**47 / 80 ký tự** ✅ · format `OS - Area - Issue`

## Form Fields

| Field | Value |
|---|---|
| **Type** | Functional |
| **Frequency** | Every Time (3/3 lần load lại, và lặp lại trên 2 mục News khác) |
| **Priority** | Medium (nội dung cũ không truy cập được, nhưng site vẫn dùng được; có workaround gõ `?page=2`) |
| **Source** | Exploratory |
| **My Environments** | Windows 11 Home - Chrome |

## Environment

`Windows 11 Home - Chrome 158.0.x (64-bit) - kering.com (website) - WiFi`
Site language: English (`/en/`)

## Steps to Reproduce

1. Open `https://www.kering.com/en/press/news/`
2. Observe the press release list — it contains exactly **12 articles**, the last one being
   *"Saint Laurent announces the departure of its creative director, Anthony Vaccarello"*
   with `PUBLISHED ON 10/09/2026`
3. Scroll to the bottom of the page. The site footer (`SITEMAP / CONTACT US / LEGAL…`)
   appears immediately after the 12th article
4. Look for any control that loads older press releases (Next, page numbers, "SEE MORE",
   "LOAD MORE") at the end of the list
5. Scroll up and down the page a few times to trigger lazy loading
6. Repeat once more with a hard reload (Ctrl+F5)

## Expected Result

The Press News page should allow a visitor to browse the press release archive beyond the most
recent 12 entries — via pagination, a "load more" control, or infinite scroll on bottom reach.
The archive is not limited to 12 items: `https://www.kering.com/en/press/news/?page=2` returns the
next 12 older releases (dates 07/10/2026 → 06/01/2026), so more content exists and is served.

## Actual Result

Only the 12 most recent press releases are rendered. There is no pagination control, page numbers,
next/previous link or "load more" button anywhere on the page, and the footer sits directly below
the 12th article. Scrolling to the bottom does not load any additional items. As a result, all press
releases older than 10/09/2026 are unreachable through the user interface — the only way to get them
is to type the `?page=N` query parameter manually into the address bar.

The same behaviour is reproducible on two other News listings:
- `https://www.kering.com/en/group/news/` — 12 articles, no pagination
- `https://www.kering.com/en/sustainability/news-and-resources/news/` — 12 articles, no pagination

## Reproducibility

Reproduced 3/3 attempts (fresh load + 2 hard reloads), plus 2 additional listings (Group News,
Sustainability News). Not dependent on cache, cookies or window size.

## Attachments

| File | Nội dung |
|---|---|
| Screenshot `.png` | `evidence/bug-01-press-bottom-raw.png` — **cần vẽ khung đỏ** quanh vùng cuối danh sách: bài thứ 12 + footer liền ngay sau, không có pager. (Ảnh full page: `bug-01-press-full-raw.png`) |
| Video `.mp4` | Quay: load trang → cuộn xuống đáy → dừng ~3s ở cuối danh sách → cuộn lên/xuống lần 2 → reload → cuộn lại. Không bật mic (Xbox Game Bar `Win + Alt + R`) |
| Console log `.txt` | DevTools Console → **Save as…** sau khi repro. Không có lỗi console ở flow này — vẫn phải nộp đúng yêu cầu cycle |

## Ghi chú khi nộp

- **Check duplicate trước:** vào tab Issues của cycle → search `pagination`, `older`, `press news`,
  `load more`. Nếu đã có người báo cùng hiện tượng → confirm (+1) thay vì tạo mới.
- **Rủi ro bị đánh giá:** TTL có thể coi đây là thiết kế (chỉ hiển thị 12 tin mới nhất).
  Lập luận bảo vệ: dữ liệu phân trang **có tồn tại và trả về được** (`?page=2`), nên thiếu control
  điều hướng là lỗi UI/navigation, không phải chủ ý; và nó chặn người dùng truy cập nội dung
  (không phải lỗi thẩm mỹ).
- Không mô tả đây là lỗi accessibility/usability; chỉ mô tả hành vi + dữ liệu.

---

**Created:** 2026-12-14 · **Evidence:** `evidence/bug-01-*` · **Environment:** Windows 11 Home - Chrome
