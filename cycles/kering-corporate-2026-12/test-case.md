# Test Case #12641992 — Kering Website Challenge (Cycle #568581)

> **Cấu trúc thật trên uTest: 10 step.** Deadline cycle **17/12/2026 16:00**.
> Run log (time tracking, evidence matrix, findings): `run-log.md`.
> **Luật mỗi step nav (4–9): phải nộp ≥ 2 ảnh thuộc 2 category khác nhau** — 2 ảnh cùng một
> trang/cùng một category sẽ bị coi là thiếu.

## Cycle Information

| Field | Value |
|---|---|
| **Cycle** | `#568581` — uTest Academy Dec 2026 Challenge — Group 1 (Build 5) |
| **Test case** | `#12641992` |
| **Test URL** | https://www.kering.com/en/ |
| **Environment** | Windows 11 Home — Chrome (slot `Computer — Any browser`) |
| **Tổng ảnh tối thiểu** | **13** (step 3: 1 · step 4–9: 2 mỗi step) |
| **Ngôn ngữ test** | Chỉ `/en/` |

## Objective

Đi qua 6 mục nav chính của `kering.com/en` như một user thật, xác nhận mỗi vùng load và điều hướng
được, chụp 2 ảnh khác category mỗi vùng làm bằng chứng, rồi tự viết review cuối cycle.

## Preconditions

1. Clear cache + cookies; tắt ad-blocker / script blocker.
2. DevTools Console + Network, tick **Preserve log** (để có console log nếu phải report bug).
3. Đã claim slot `Computer — Any browser` và test case `#12641992`.
4. Mở sẵn `run-log.md` để ghi giờ bắt đầu/kết thúc từng step.

---

## Step 1 — Terms of Use + AI Guidelines

| | |
|---|---|
| **Làm gì** | Mở 2 link trong step: `utest.com/terms-of-use` và `utest.com/ai-guidelines` → đọc → tick/confirm đúng theo step yêu cầu |
| **Chụp gì** | Không bắt buộc (tuỳ step). Nếu step có ô confirm thì chụp lại trạng thái đã xác nhận |
| **Pass khi nào** | Đã đọc xong 2 tài liệu và xác nhận trong step |

## Step 2 — Academy Notes

| | |
|---|---|
| **Làm gì** | Đọc course/note Academy mà step trỏ tới (luật cycle, cách report, cách chấm) |
| **Chụp gì** | Không bắt buộc |
| **Pass khi nào** | Đã đọc và xác nhận |

## Step 3 — About screen (bằng chứng môi trường)

| | |
|---|---|
| **Làm gì** | `Win + R` → gõ `winver` → Enter → cửa sổ **About Windows** hiện phiên bản Windows 11 Home |
| **Chụp gì** | **1 ảnh**: `tc-12641992-step03-about-winver.png` — thấy rõ "Windows 11 Home" + version/build |
| **Pass khi nào** | Ảnh chụp thể hiện đúng environment `Windows 11 Home` đã khai trong slot |
| **Lưu ý** | Không cần lộ tên máy/tài khoản Windows — nếu có, blur phần đó |

## Step 4 — Group

| | |
|---|---|
| **Làm gì** | Nav **GROUP** → vào 2 trang thuộc 2 category: `Discover Kering` (`/en/group/discover-kering/`) và `News` (`/en/group/news/`) |
| **Chụp gì** | `step04-group-01-discover.png`, `step04-group-02-news.png` |
| **Pass khi nào** | Trang Group load, vào được 2 category khác nhau, nội dung/ảnh hiển thị đúng |
| **Pre-run (14/12)** | ✅ `/en/group/` h1 "Group", 62 ảnh, 0 ảnh lỗi · `/en/group/discover-kering/` h1 "Discover Kering" · `/en/group/news/` h1 "News" · 0 request 4xx |

## Step 5 — Houses

| | |
|---|---|
| **Làm gì** | Nav **HOUSES** → trang danh sách 12 brand → mở 1 brand page (gợi ý Gucci) và 1 brand khác category (gợi ý Boucheron — jewelry) |
| **Chụp gì** | `step05-houses-01-landing.png`, `step05-houses-02-<brand>.png` |
| **Pass khi nào** | Đủ 12 brand, brand page load, link **Discover** ra site brand đúng domain |
| **Pre-run (14/12)** | ✅ 12 brand đúng danh sách · Gucci → `gucci.com`, 0 ảnh lỗi · Saint Laurent → `ysl.com`, 0 ảnh lỗi |

## Step 6 — Talent

| | |
|---|---|
| **Làm gì** | Nav **TALENT** → 2 trang 2 category: `Life at Kering` (`/en/talent/life-at-kering/`) và `Jobs for you` (`/en/talent/job-offers/`) |
| **Chụp gì** | `step06-talent-01-life-at-kering.png`, `step06-talent-02-job-offers.png` |
| **Pass khi nào** | Job board load, ô search + filter hiển thị; **không** nộp application, **không** upload CV thật |
| **Pre-run (14/12)** | ✅ `/en/talent/` ok · `/en/talent/job-offers/` h1 "Jobs for you", 0 lỗi · Tổng **1.667 job**; lọc brand **Gucci → 319 job**, tất cả đều là job Gucci · Chip `GUCCI ×` + `REMOVE ALL` hiện đúng và **vẫn còn sau khi F5** (filter + checkbox giữ nguyên) · **Apply Now** của job `Client Advisor CDD - GL` → `careers.kering.com/careers/R175212?source=Keringcom_Slots` mở đúng job (1 job, Paris) |
| **Rủi ro** | Bấm `Apply Now` sẽ sang ATS bên thứ ba — chỉ xem redirect, **dừng** trước khi tạo account |

## Step 7 — Sustainability

| | |
|---|---|
| **Làm gì** | Nav **SUSTAINABILITY** → `Made to Matter` (`/en/sustainability/made-to-matter/`) và `Our EP&L` (`/en/sustainability/measuring-our-impact/our-ep-l/`) |
| **Chụp gì** | `step07-sustainability-01-made-to-matter.png`, `step07-sustainability-02-ep-l.png` |
| **Pass khi nào** | 2 trang load, biểu đồ dữ liệu hiển thị đủ (không cắt cụt, không trắng) |
| **Pre-run (14/12)** | ✅ `/en/sustainability/` 5.253 ký tự, 2 link PDF · `/our-ep-l/` h1 "Our EP&L", 7.114 ký tự — trang nặng nhất site, **chờ load xong** rồi mới chụp/kết luận · **Tab vật liệu hoạt động**: `WOOL` → biểu đồ "Conventional wool" vs "Recycled wool (GRS certified)" + hình áo jacket; `COTTON` → "Conventional cotton" vs "Organic cotton (certified)" + hình áo thun. Màu/độ dài thanh đổi theo vật liệu → **không phải bug** |

## Step 8 — Finance

| | |
|---|---|
| **Làm gì** | Nav **FINANCE** → `Kering Share` (`/en/finance/kering-share/`) và `Publications` (`/en/finance/publications/`) |
| **Chụp gì** | `step08-finance-01-kering-share.png` (thấy chart + giá), `step08-finance-02-publications.png` |
| **Pass khi nào** | Module giá/chart hiển thị số hợp lệ; Publications load danh sách tài liệu + filter |
| **Pre-run (14/12)** | ✅ h1 "Kering share & Dividend", 0 ảnh lỗi · Publications có **8 file PDF**, tải thử 8/8 đều `200`, `application/pdf`, magic `%PDF` (167 KB – 11,5 MB) → **không có lỗi PDF sai/corrupt** · **Filter ngày**: FROM 2024-01-01 / TO 2024-12-31 → 10 tài liệu, mọi tài liệu có ngày hiển thị đều nằm trong 2024 (04/04, 03/20, 03/18, 03/06, 01/23) — tài liệu "2023 URD / 2023 Financial Document" là bản công bố **năm 2024**, không phải lỗi · **Chart share là iframe `kering.symex.be`**: 7 range (`of the day / 5 days / 1 month / 3 months / 6 months / 1 year / 5 years`), đổi range = load `TypeChart=N`, chart vẽ lại đúng trục (intraday 09:00–14:00 ↔ 5 years) → hoạt động |

## Step 9 — Press

| | |
|---|---|
| **Làm gì** | Nav **PRESS** → `Resources` (`/en/press/resources/`) và 1 trong `News` / `Logo library` |
| **Chụp gì** | `step09-press-01-resources.png`, `step09-press-02-news-or-logo-library.png` |
| **Pass khi nào** | Press room load; nếu tải ảnh/logo high-res thì file mở được, không 0 KB |
| **Pre-run (14/12)** | ✅ h1 "Resources" · `/en/press/news/` h1 "News" · `/en/press/resources/logo-library/` h1 "Logo library", 16 link download — tải thử 6/6 đúng `image/png` / `image/jpeg`, 5–36 KB → **không có file 0 KB** |

## Step 10 — Review (tự viết)

| | |
|---|---|
| **Làm gì** | Học course *Tester Review* + *The Impact of AI on uTesters*, xem `Review_Example.jpg`, bấm **Write a Review**, trả lời đủ câu hỏi bằng **tiếng Anh, lời của chính bạn**, Submit, rồi bấm **Done** |
| **Chụp gì** | Tuỳ step; nên chụp màn hình review đã submit |
| **Pass khi nào** | Review được submit thành công và step chuyển Done |
| **Bắt buộc** | **Không dùng AI viết review.** Ghi bullet trải nghiệm thật trong `run-log.md` (mục Step 10) rồi tự diễn đạt lại |

---

## Gợi ý chọn 2 category khác nhau cho mỗi nav

| Nav | Category A | Category B |
|---|---|---|
| Group | Discover Kering (giới thiệu) | News (tin tức) |
| Houses | Houses landing (danh sách) | 1 brand page (Gucci / Boucheron) |
| Talent | Life at Kering (câu chuyện nhân sự) | Jobs for you (job board) |
| Sustainability | Made to Matter (chiến lược) | Our EP&L (dữ liệu) |
| Finance | Kering Share (chart/giá) | Publications (tài liệu PDF) |
| Press | Resources (media kit) | News hoặc Logo library |

## Fail Handling (luật của TE Michael)

| Tình huống | Hành động |
|---|---|
| Step đạt | `Pass` |
| Step fail, bug chưa ai báo | `Fail` → `Fail & Report Issue` → tạo issue ngay tại step |
| Step fail, bug đã có người báo | **+1 confirm** issue → quay lại step → `Fail` → dán **issue ID** vào Actual Result → `Fail` lần nữa |
| Site lỗi hạ tầng (502 / timeout) | Chờ 10–15 phút thử lại — **không báo** |

## Lỗi đã kiểm tra và loại trừ (không báo)

| Hiện tượng | Lý do |
|---|---|
| `s.go-mpulse.net/boomerang/...` trả 404 | Beacon analytics bên thứ ba, user không thấy → OOS |
| Console `Quirks Mode`, `CORB blocked`, `Meta Pixel invalid currency` | Chỉ có trong log → OOS |
| `/en/sitemap/` không có `<h1>` | Accessibility/content nhỏ → OOS |
| 1 lần profile `Rachel-Duan` trả 502, retry 3/3 đều 200 | Lỗi hạ tầng tạm thời → không báo |
| Search chưa hiện kết quả ngay | Debounce 2–3 giây — chờ rồi mới kết luận |
| URL có apostrophe (`Dominique-D'Hinnin`), chữ hoa lẫn (`Rachel-Duan`) | Trả 200 bình thường, không phải lỗi |
| Ảnh chậm hiện khi cuộn | Lazy-load — chờ network idle trước khi kết luận "ảnh lỗi" |

## Execution Result

| Field | Value |
|---|---|
| **Pre-run 14/12 (MCP)** | ✅ Step 4–9: 13 trang load sạch (0 ảnh lỗi, 0 request 4xx ngoài tracker) · 8/8 PDF Publications đúng · 6/6 logo đúng · filter ngày Publications đúng · chart share đổi 7 range OK · EP&L tab vật liệu OK · job board filter + Apply Now OK |
| **Execution chính thức (thủ công)** | ⬜ chưa chạy |
| **Step fail** | — |
| **Bug ID (nếu fail)** | — |
| **Tổng thời gian** | ⬜ điền từ `run-log.md` |
| **Ảnh đã upload** | ⬜ ___ / 13 |

## Submission

| Field | Status |
|---|---|
| Slot claimed (`Computer — Any browser`) | ✅ |
| Test case claimed (`#12641992`) | ✅ |
| Chạy thủ công + chụp đủ ảnh | ⬜ |
| Upload ảnh + kiểm tra lại từng file | ⬜ |
| Nhập **Time Spent** (tổng từ run-log) | ⬜ |
| **Submit Results** → **Finish** | ⬜ |
| Chụp xác nhận `tc-12641992-submitted.png` | ⬜ |
| Approved | ⬜ |

---

**Created:** 2026-12-14 · **Pre-run:** 2026-12-14 (MCP) · **Status:** Sẵn sàng chạy thủ công
