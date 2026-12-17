# Kering Corporate Website — uTest Academy Cycle 5/6

## Overview

| Field | Value |
|-------|-------|
| **Cycle** | `#568581` — uTest Academy — December 14, 2026 — Challenge — Group 1 |
| **Type** | Exploratory with Test Cases (Build 5) |
| **Platform** | uTest Academy — training only, **no payout** (VND 0.00) |
| **Company / Product** | Applause — Academy / uTest Academy Challenge |
| **Test URL** | https://www.kering.com/en/ |
| **Site** | Kering Group corporate site (không phải e-commerce) |
| **Ngôn ngữ test** | Chỉ `/en/` — cấm test ngôn ngữ mình không hiểu hoặc dùng Google Translate |
| **Cycle window** | 2026-12-14 18:00 → 2026-12-17 16:00 (giờ VN, UTC+7) |
| **Scope added** | 2026-12-14 18:15 (Michael Ephraim K. Palee) |
| **TE** | Vitor Scarpa (activation) · Michael Ephraim K. Palee (scope/test case) |
| **Contact** | Cycle chat room → Tester Assistant → https://support.utest.com/csp (category `Academy`) |

## Assigned Environments

| Environment | Dùng cho | Ghi chú |
|---|---|---|
| **Windows 11 Home — Chrome** | **Primary** | Dễ export console log nhất (DevTools → Save as…), site desktop-first |
| Windows 11 Home — Firefox / Edge | Cross-browser | Chỉ khi Chrome đã xong test case |
| Apple iPhone 15 — iOS 26.5, MobiFone — Safari | Mobile (secondary) | Cần cáp + Safari Web Inspector để lấy log — chỉ dùng nếu còn thời gian |

> Quyết định: claim slot **Windows 11 Home — Chrome**. Lý do: attachment bắt buộc là
> **browser console log**, và phần lớn Focus Areas là chart/PDF/bảng dữ liệu desktop.
> Mobile dùng để kiểm tra "lỗi chỉ xảy ra trên Safari" nếu còn budget thời gian.

## Cycle Requirements (để pass)

- ✅ **1 approved bug report**
- ✅ **1 approved test case**
- Tối đa **3 bug reports** trong cycle
- Trả lời info request trong **48 giờ** (2 reminders không trả lời → reject ngay)

## Luật submit test case (quan trọng nhất)

| Tình huống | Hành động đúng |
|---|---|
| Step đúng | `Pass` |
| Step fail, bug chưa ai báo | `Fail` → `Fail & Report Issue` → tạo issue ngay tại step đó |
| Step fail, bug đã có người báo | **+1 (confirm)** issue đó → quay lại step → `Fail` → **dán issue ID vào ô Actual Result** → bấm `Fail` lần nữa |
| Sai | Bấm `Fail` mà không report, không dán ID → test case bị đánh giá sai |

Chỉ sau khi test case submit xong mới explore tự do và report bug theo Focus Areas.

> **Cycle #568581:** bug hợp lệ nhất là bug sinh ra **trong lúc chạy step 4–9** → dùng
> `Fail → Fail & Report Issue` ngay tại step, không cần chờ submit test case xong.

## Focus Areas (in scope)

1. **Website Navigation** — brand pages (Gucci, Saint Laurent, …), corporate descriptions,
   historical timelines, external links to retail sites; executive profiles / board of directors /
   committee charters; interactive multimedia timelines; site search.
2. **Investor Relations & Financial Tools** — filter financial documents by year + PDF tải đúng
   file; live share price module `KER:FP` (chart daily / monthly / multi-year); playback
   governance webcasts (cross-browser media); statistical tables (dividends, share distribution).
3. **Sustainability** — interactive ESG/EP&L data visuals (filter theo supply chain tier / material /
   country); PDF guidelines (raw materials, animal welfare, supplier code of conduct); routing ra
   Kering Foundation platform.
4. **Talent Acquisition & Global Careers** — job board search bar + filter theo brand/region;
   `Apply Now` redirect đúng ATS; account creation + resume/portfolio upload + confirmation message
   (**KHÔNG** submit application thật).
5. **Press Room & Media Distribution** — ảnh/video corporate high-res; search trên press page;
   mở product từ inspiration page.

## High-Value Bug Targets

- Website **freeze**, treo, infinite loading
- Lỗi chỉ xảy ra trên **một browser/device** cụ thể
- Bảng tài chính / ma trận dữ liệu sustainability **scale kém, bị cắt cụt**
- **PDF archive lịch sử route 404** hoặc tải sai file / file corrupt
- Bất kỳ lỗi nào **chặn user hoàn thành flow** chính (filter không chạy, search trả 0 kết quả sai,
  `Apply Now` đi sai trang)

## Out of Scope

- **Contact Us** — Call Us / Email Us
- Field validation issues (`Field_validation.png`)
- Accessibility, Usability, Security (xem `Academy/`)
- Lỗi không repro được > 2 lần
- Issue không nằm trên `kering.com/en`
- Lỗi không thấy được với user thường (chỉ có trong log)
- **Duplicate** + biến thể của issue đã có (cùng bug ở trang khác = permutation = duplicate)
- Minor visual (lệch vài px, overlap nhẹ, spacing) · minor content/localization (case, thiếu dấu, punctuation)
- Landscape mode trên mobile · desktop view trên mobile browser · resize browser window
- Internet Explorer
- Lỗi **trên site brand** (gucci.com, ysl.com…) — chỉ báo lỗi **link điều hướng từ kering.com**

## Do NOT

- ❌ Mua hàng / hoàn tất đơn (site này hầu như không có, nhưng vẫn áp dụng)
- ❌ Thêm thẻ / payment method
- ❌ Submit application thật trên job board, tạo account bằng dữ liệu thật
- ❌ Dùng VPN, Google Translate, third-party app
- ❌ Report > 3 bug
- ❌ Dùng chữ "tester" / "test" / "qa" trong tên, comment, keyword search, nội dung report
- ❌ Report tiếp khi đã thấy issue tương tự trong danh sách submitted issues

## Do

- ✅ Clear cache + cookies, tắt ad-blocker / script blocker trước khi test
- ✅ Đính kèm **3 file** mỗi bug: screenshot khung đỏ (.png/.jpg) + screen recording (.mp4, không tạp âm) + **browser console log** (.txt/.log)
- ✅ Blur PII ở cả 3 file (email, tên, SĐT, địa chỉ, ảnh)
- ✅ Reproduce ≥ 2 lần trước khi submit
- ✅ Trả lời TTL trong 48 giờ
- ✅ Trung thực về tool đã dùng (Xbox Game Bar, Chrome DevTools…)

## Title Format

| Platform | Format | Ví dụ |
|---|---|---|
| PC / Laptop | `Operating System - Area - Issue Description` | `Windows 11 - Kering Share - Chart does not change on 1Y view` |
| Mobile | `Device Name - Area - Issue Description` | `iPhone 15 - Job search - Filter returns jobs from other region` |

Title sau khi ghép prefix: `Windows 11 - ` = 13 ký tự, `iPhone 15 - ` = 12 ký tự.
Công thức (ngân sách mặc định 80 ký tự — xem `skills/utest-title/SKILL.md`):
`len(Issue) ≤ 80 − 13 − len(Area)` (PC). Nếu cycle ghi rõ ≤50 thì theo cycle.

## Workspace Files

| File | Purpose |
|---|---|
| `README.md` | File này — tổng quan cycle + luật chơi |
| `test-plan.md` | Test plan: scope, environment matrix, coverage map, rủi ro, thứ tự thực thi, exit criteria |
| `test-case.md` | **Test case #12641992 — 10 step thật của uTest**: làm gì / chụp gì / pass khi nào |
| `focus-areas.md` | **Coverage 5 Focus Area** (21 hạng mục): đã test gì, kết quả, kết luận Pass/N-A/Không kiểm được |
| `issues-snapshot.md` | **Snapshot issues của cycle** (28 issue, có status) để tra duplicate |
| `test-areas.md` | **Khu vực đã bị chiếm vs còn trống** — tra trước khi test để khỏi trùng |
| `manual-plan-2026-12-15.md` | **Plan test tay 15/12**: lịch theo giờ + 9 block việc chỉ làm tay được |
| `run-log.md` | **Ghi khi đang chạy**: time tracking, evidence matrix, findings, bug tracker, review checklist |
| `bug-report-template.md` | Template copy vào `bug-XX-<slug>/report.md` |
| `evidence/` | Screenshot / video / console log (video `.mp4` đã gitignore) |

## Lỗi đã kiểm tra và loại trừ (đừng đuổi lại)

| Hiện tượng | Lý do không báo |
|---|---|
| `s.go-mpulse.net/boomerang/...` trả 404 | Beacon analytics bên thứ ba, user không thấy |
| Console `Quirks Mode`, `CORB blocked`, `Meta Pixel invalid currency` | Chỉ có trong log → OOS |
| `/en/sitemap/` không có `<h1>` | Accessibility/content nhỏ → OOS |
| Profile `Rachel-Duan` 502 một lần, retry 3/3 = 200 | Lỗi hạ tầng tạm thời |
| Search "chưa có kết quả" ngay sau khi gõ | Debounce 2–3 giây |
| URL apostrophe / chữ hoa lẫn trong governance | Trả 200 bình thường |
| 8/8 PDF trang Publications | Tải đúng `application/pdf`, magic `%PDF` |
| 6/6 logo Press | Đúng `image/png`/`image/jpeg`, không file 0 KB |
| Tài liệu "2023 URD" lọt vào filter 2024 | Là bản **công bố năm 2024**, đúng theo ngày |
| Chart share đổi range | Hoạt động: 7 range, iframe `kering.symex.be` vẽ lại theo `TypeChart` |
| EP&L tab WOOL/COTTON "không đổi" | Có đổi: biểu đồ + hình minh hoạ đổi theo vật liệu |

> Pre-run 14/12 bằng browser MCP: 13 trang của step 4–9 (Group, Discover, Group News, Houses,
> Talent, Jobs, Sustainability, EP&L, Kering Share, Publications, Press Resources, Press News,
> Logo library) đều load sạch — 0 ảnh lỗi, 0 request 4xx ngoài tracker.

## Bugs Found

| # | Title | Type | Priority | Status |
|---|---|---|---|---|
| 1 | `Windows 11 - Agenda - Shows news not events` (**#7339772**) | Functional | Medium | ✅ **Approved** (16/12 02:57) — `bug-01-agenda-news-not-events/report.md` |
| — | `Windows 11 - Press - Older articles unreachable` (47) | Functional | Medium | ⚪ Draft, **không submit** (đã đủ bug approved) — `bug-01-press-pagination/report.md` |

- Bug approved #7339772 báo qua nút **Report Issue** (Source: Exploratory) — tìm thấy ở block
  **Agenda** trong **Sustainability** (step 7).
- Cycle chỉ cần **1 bug approved** và đã có → **dừng săn bug, không submit thêm** (tránh
  duplicate/reject).

## Test Case

| Item | Status |
|---|---|
| Slot claimed (`Windows 11 Home - Chrome`) | ✅ |
| Test case claimed (`#12641992`) | ✅ |
| Executed (10 step) | ✅ |
| Ảnh upload đủ (step 3–9 + ảnh review) | ✅ |
| Submitted (Submit Results + Finish) | ✅ 15/12 — Results `Passed`, Time Spent `02:00` |
| Approved (TTL duyệt) | ⏳ **Pending** |

> **Cấu trúc step thật (khác bản 14-step cũ):** 1 ToU/AI · 2 Academy Notes · 3 About screen ·
> 4 Group · 5 Houses · 6 Talent · 7 Sustainability · 8 Finance · 9 Press · 10 Review.
> Mỗi nav cần **≥ 2 ảnh thuộc 2 category khác nhau**. Chi tiết: `test-case.md`.

### Điều kiện pass cycle

| Yêu cầu | Trạng thái |
|---|---|
| 1 bug approved | ✅ #7339772 |
| 1 test case approved | ⏳ chờ TTL duyệt (đã submit 15/12) |

## Timeline

| Date | Activity |
|---|---|
| 2026-12-14 18:15 | Scope added — test URL `kering.com/en` |
| 2026-12-14 | Workspace + test plan prepared; `test-case.md` viết lại khớp 10 step thật + tạo `run-log.md` |
| 2026-12-15 | Chạy đủ 10 step, upload ảnh step 3–9, viết review (Submit 16:33) → **Submit Results + Finish** (`Passed`, `02:00`); report bug #7339772 |
| 2026-12-16 02:57 | Bug #7339772 **Approved** — đủ điều kiện bug |
| 2026-12-16 | Test case `Pending` — theo dõi TTL duyệt; **không submit thêm gì** |
| 2026-12-17 16:00 | Cycle đóng — kiểm tra lần cuối, trả lời comment TTL nếu có |
| 2026-12-17 | **Announcement từ Anmol Kuchhal (TE):** Academy team sẽ check toàn bộ work mới + pending **hôm nay và ngày mai (17–18/12)** → test case `Pending` có thể được duyệt trong đợt này. Muốn tham gia cycle Academy **thứ Hai/Tuesday tuần sau** → mở Academy page và **sign up lại Challenge course**. |

## Announcement — 17/12/2026 (Anmol Kuchhal, TE)

> Hello Academy Testers,
>
> Thank you for participating in the Academy cycle of this week.
>
> The Academy team will check on all new and pending work today and tomorrow. To participate
> in an Academy cycle next Monday or Tuesday, please open the Academy page and sign up for
> the Challenge course again.
>
> Happy testing & learning.

**Việc cần làm:**

- [ ] Theo dõi test case `#12641992` (Status `Pending`) hôm nay + ngày mai — trả lời comment TTL
      trong 48h nếu có (không mở ticket mới).
- [ ] Sau khi cycle đóng (17/12 16:00): mở Academy page → **sign up lại Challenge course**
      nếu muốn vào cycle Academy thứ Hai/Tuesday tuần sau.


## Resources

- Skill bug report: `../../skills/utest-bug-reporting/SKILL.md`
- Skill triage: `../../skills/utest-triage/SKILL.md`
- Tester Assistant: https://platform.utest.com/academy/tracks/1/courses/8/lessons/uTest-tester-assistant
- Desktop browser logs: course trong Academy (Special Instructions)
- Video compression: course "How to Compress Videos"

---

**Created:** 2026-12-14
**Last Updated:** 2026-12-17
