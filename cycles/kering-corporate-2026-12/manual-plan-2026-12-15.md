# Manual Test Plan — 15/12/2026 (những việc CHỈ làm tay được)

Cycle `#568581` · Test case `#12641992` · Deadline cycle **17/12 16:00**
Môi trường cố định: **Windows 11 Home – Chrome**, slot `Computer – Any browser`
Run log để ghi giờ + findings: `run-log.md` · Tra duplicate: `issues-snapshot.md` + `test-areas.md`

> **Cập nhật 15/12:** issues list đã tăng lên **47 issue** (trước 28), trong đó **6 issue đã được
> Approved**. Vùng test đã được lọc lại trong `test-areas.md` (mục 3 — VÙNG TRỐNG).
> **Block "Finance dividend" đã bị bỏ** vì 7339322 đã báo đúng chỗ đó.

> Nguyên tắc: mọi việc dưới đây **không thể chấm bằng automation** (so sánh bằng mắt, đối chiếu
> 2 nguồn số liệu, cảm nhận điều hướng, nội dung đúng/sai). MCP chỉ dùng để đọc console/network
> và chụp ảnh khi bạn cần.

---

## Lịch đề xuất (tổng ~4 giờ, có nghỉ)

| Giờ | Block | Nội dung | Kết quả cần có |
|---|---|---|---|
| 09:00–09:10 | **0a** | Refresh `platform.utest.com/testcycles/568581/issues` (pager `‹ 1 2 ›`), Ctrl+F các từ khoá của hôm nay | Biết ngay sáng nay có ai báo trùng chưa |
| 09:10–10:15 | **1** | **Chạy tay test case 10 step + chụp 13 ảnh** (step 1 đã Done) | 13 ảnh trong `evidence/` |
| 10:15–10:55 | **2** | Sustainability: đối chiếu số liệu web ↔ PDF impact report | Ghi 3–5 con số đã so + kết luận |
| 10:55–11:20 | **3** | Search overlay: chọn 2 section + sort BY DATE | Kết luận filter/sort |
| 11:20–11:35 | **4** | Language switcher ở 5 trang con | 5 dòng "trước → sau" |
| 11:35–12:00 | **5** | Talent: filter country + brand, kiểm tra thuộc tính job | Danh sách job sai (nếu có) |
| 12:00–13:00 | — | Nghỉ | |
| 13:00–13:20 | **6** | Press special reports (3 trang) | Ghi chú ảnh/PDF |
| 13:20–13:45 | **7** | Houses: 10 brand còn lại (bỏ phần video đã bị báo) | Bảng brand → domain |
| 13:45–14:00 | **8** | Group history timeline: click qua các mốc | Ghi chú mốc nào lỗi/kẹt |
| 14:00–14:15 | **9** | Dup-check + triage + chọn 1 bug để nộp | Quyết định báo / không báo |
| 14:15–14:30 | **10** | Submit test case (Submit Results → Finish) nếu chưa làm | Ảnh xác nhận `tc-12641992-submitted.png` |

> Nếu sáng bận: **Block 1 là bắt buộc** (pass cycle), 2–8 là phần săn bug, có thể dời sang 16/12.

---

## Block 1 — Test case 10 step (bắt buộc, ~65 phút)

Đã claim `#12641992`. Step 1 = **Done**. Còn step 2–10.

| Step | Việc tay | Ảnh cần |
|---|---|---|
| 2 | Đọc Academy Notes trong step, bấm **Done** | — |
| 3 | `Win + R` → `winver` → chụp cửa sổ About Windows | `tc-12641992-step03-about-winver.png` |
| 4 | GROUP → `/en/group/discover-kering/` + `/en/group/news/` | `step04-group-01-discover.png`, `step04-group-02-news.png` |
| 5 | HOUSES → trang danh sách + 1 brand page (Gucci hoặc Boucheron) | `step05-houses-01-landing.png`, `step05-houses-02-<brand>.png` |
| 6 | TALENT → `/en/talent/life-at-kering/` + `/en/talent/job-offers/` | `step06-talent-01-life-at-kering.png`, `step06-talent-02-job-offers.png` |
| 7 | SUSTAINABILITY → `/en/sustainability/made-to-matter/` + `/en/sustainability/measuring-our-impact/our-ep-l/` | `step07-sustainability-01-made-to-matter.png`, `step07-sustainability-02-ep-l.png` |
| 8 | FINANCE → `/en/finance/kering-share/` + `/en/finance/publications/` | `step08-finance-01-kering-share.png`, `step08-finance-02-publications.png` |
| 9 | PRESS → `/en/press/resources/` + `/en/press/news/` (hoặc logo-library) | `step09-press-01-resources.png`, `step09-press-02-news.png` |
| 10 | Học *Tester Review* + *Impact of AI on uTesters*, xem `Review_Example.jpg`, **tự viết review** (tiếng Anh, lời của bạn), Submit → Done | ảnh màn hình review |

**Luật ảnh:** mỗi nav **≥ 2 ảnh thuộc 2 category khác nhau**. Tổng tối thiểu **13 ảnh**.

**Sau khi xong:** ghi tổng thời gian vào `run-log.md` → **Submit Results** → nhập **Time Spent** →
**Finish** → chụp `tc-12641992-submitted.png`.

**Nếu step nào fail:** dup-check trước → `Fail & Report Issue` (bug mới) hoặc `+1` + dán issue ID
(bug đã có) → bấm `Fail` lần nữa.

---

## Block 2 — Sustainability: số liệu web ↔ PDF (40 phút) ⭐ cơ hội cao nhất

**Mục tiêu:** focus area ghi rõ *"accuracy of statistical tables detailing past dividend payments"* và
*"EP&L / ESG data accuracy"*. MCP chỉ thấy số **có mặt**, không biết **đúng/sai** — đây là chỗ tay
thắng máy.

**Chuẩn bị:** mở 2 tab cạnh nhau
- Tab A: `https://www.kering.com/en/sustainability/made-to-matter/impact-report/` (tải/tải PDF impact report 2025)
- Tab B: `https://www.kering.com/en/sustainability/measuring-our-impact/our-ep-l/ep-and-l-results/`

**Số liệu mình đã trích sẵn (để bạn so nhanh):**

| Vị trí trên web | Giá trị web hiện tại |
|---|---|
| EP&L Results — câu mở đầu | products life cycle = **1.169.470 tCO₂e** = **63%** tổng GHG |
| EP&L Results — bảng breakdown theo tier | Tier4 **45.2%** · Tier3 **18.4%** · Tier2 **7.6%** · Tier1 **9.8%** · Tier0 **17.3%** · Use **0.9%** · End of life **0.9%** → tổng **100.1%** (sai số làm tròn) |
| GHG Emissions Results | **1.860.845 t** · **1.819.043 t** · **41.802 t** · **2%** · **55%** · **4%** |
| Raw materials results | **11% · 4% · 3% · 13% · 32% · 37%** (tổng 100%) · **75%** |

**Việc làm từng bước:**
1. Mở PDF impact report 2025, tìm đúng bảng/đoạn tương ứng.
2. So **từng con số** ở bảng trên với PDF. Ghi lại: khớp / lệch / không tìm thấy.
3. Kiểm tra **năm**: web ghi "2025 Environmental Impact Results" — PDF có cùng kỳ không.
4. Kiểm tra đơn vị: tCO₂e vs t vs %.
5. Nếu số lệch: chụp **2 tab cạnh nhau**, khung đỏ cả chỗ web và chỗ PDF.

**Bug hợp lệ khi:** số trên web khác PDF cùng kỳ · tổng breakdown không khớp (lệch > 1% do làm tròn) ·
năm/kỳ bị sai · đơn vị sai.
**Không báo:** lệch 0,1% do làm tròn · số liệu của kỳ khác nhau nhưng có ghi rõ kỳ.

---

## Block 3 — Search overlay: filter nhiều section + sort BY DATE (25 phút)

> ⚠️ **Block "Finance dividend" đã bị BỎ** — issue 7339322 đã báo đúng chỗ đó
> ("2024 interim dividend €4.00 in text but €2.00 in chart"). Thay bằng vùng U2/U3 trong
> `test-areas.md`, chưa ai báo.

**URL:** `https://www.kering.com/en/` → icon search ở header

1. Gõ `sustainability` → chờ ~3s (site có debounce) → ghi số kết quả (hiện tại: **55**).
2. Tick **2 section cùng lúc**: `SUSTAINABILITY` + `FINANCE` → ghi số kết quả.
   - Kỳ vọng: kết quả chỉ thuộc 1 trong 2 section; số lượng = union của 2 lần lọc riêng.
   - Nếu kết quả vẫn lẫn Press/Talent/Houses → bug **Functional**.
3. Bỏ tick, chọn sort **FROM OLDEST TO MOST RECENT** → kiểm tra 5 kết quả đầu có ngày tăng dần thật.
4. Đổi sang **FROM MOST RECENT TO OLDEST** → ngày phải giảm dần.
5. Lặp lại bước 2–4 với keyword `dividend` (dễ thấy section Finance).

**Bug hợp lệ khi:** tick section mà kết quả không lọc đúng · sort không đổi thứ tự · số kết quả
không khớp danh sách hiển thị.
**Không báo:** kết quả "chưa hiện ngay" do debounce 2–3s.

---

## Block 4 — Language switcher (15 phút)

**Mục tiêu:** kiểm tra tính hệ thống, không chỉ 1 trang.

| # | Trang (EN) | Bấm `EN` → chọn `fr` | Kết quả mong đợi |
|---|---|---|---|
| 1 | `/en/finance/publications/` | ? | Ra đúng `/fr/finance/publications/` |
| 2 | `/en/press/news/` | ? | Ra trang tin tương ứng bên FR |
| 3 | `/en/sustainability/` | ? | Ra trang tương ứng |
| 4 | `/en/talent/job-offers/` | ? | Ra trang job tương ứng |
| 5 | `/en/houses/fashion-and-leather-goods/gucci/` | ? | Ra trang brand tương ứng |

**Quan sát thực tế đã biết (MCP):** switcher chỉ render link `/fr/`, `/it/`, `/cn/`, `/jp/` → **trang chủ**.
Nếu bạn xác nhận cả 5 trang đều nhảy về trang chủ (mất ngữ cảnh) → đây là bug **Functional /
navigation**, mô tả được: *"Đổi ngôn ngữ ở trang con đưa user về trang chủ, mất trang đang xem"*.
Ghi rõ 5 URL trước → 5 URL sau.

---

## Block 5 — Talent: filter thuộc tính (25 phút)

**URL:** `https://www.kering.com/en/talent/job-offers/`

1. Chọn brand **Gucci** + country **France** cùng lúc.
2. Kiểm tra **10 job đầu**: brand có đúng Gucci? location có đúng France?
3. Đổi sang **Boucheron** + **Japan**, lặp lại.
4. Nếu job lọt sai thuộc tính → bug **Functional** (thuộc tính sai).
   ⚠️ **Không báo lỗi số lượng job**: 7339161 đã được **Approved** (vùng đó có người báo rồi);
   cũng tránh 7339223 (filter ngừng hoạt động sau reset South America).

---

## Block 6 — Press special reports (15–20 phút)

3 trang: `/en/press/special-reports/finance/`, `/sustainability/`, `/culture-heritage-creativity/`
- Mở từng report → kiểm tra ảnh tải đủ, PDF mở được, nội dung khớp tiêu đề.
- Chỉ báo nếu **thấy rõ** lỗi người dùng gặp (PDF hỏng, ảnh vỡ, link chết trong nội dung) —
  tránh nhóm "404/link chết" vì đang bị reject nhiều.

---

## Block 7 — Houses: 10 brand còn lại (25 phút)

Bỏ **Saint Laurent** (video đã bị báo 7339190 — Approved), **Qeelin** (logo X — 7339366),
**Pomellato** (content không phải tiếng Anh — 7339070). Mỗi brand còn lại chỉ cần 2 câu:
1. Tiêu đề/mô tả có đúng brand không (không lẫn brand khác)?
2. Link **Discover** ra site brand có đúng domain không?

| Brand | Domain kỳ vọng |
|---|---|
| Gucci | gucci.com ✅ (đã kiểm) |
| Saint Laurent | ysl.com ✅ (đã kiểm) |
| Bottega Veneta | bottegaveneta.com |
| Balenciaga | balenciaga.com |
| McQueen | alexandermcqueen.com |
| Brioni | brioni.com |
| Boucheron | boucheron.com |
| Pomellato | pomellato.com |
| DoDo | dodo.it |
| Qeelin | qeelin.com |
| Ginori 1735 | ginori1735.com |
| Kering Eyewear | keringeyewear.com |

---

## Block 8 — Group history timeline (15 phút)

**URL:** `https://www.kering.com/en/group/culture-and-heritage/group-history/`
- Click qua các mốc 1917 → 2018 (16 control tương tác).
- Kiểm tra: nội dung mở đúng năm? có mốc nào bấm không phản hồi? có mốc trùng lặp? ảnh mốc đó tải được?

---

## Block 9 — Chốt và nộp bug (15 phút)

1. Mở `platform.utest.com/testcycles/568581/issues` → **Search Title Only** + Ctrl+F + quét hết 2 trang.
2. Với mỗi hiện tượng ghi được, quyết định:

| Tình huống | Hành động |
|---|---|
| Trùng nguyên văn | **+1 confirm** + dán ID (nếu liên quan step) |
| Cùng root cause / khác trang | **Không báo** |
| Khác root cause + repro ≥ 2/3 | Viết report theo `skills/utest-bug-reporting/SKILL.md` (mục 0 trước) |
| Thuộc nhóm DNFI (404, tài liệu cũ, đếm job, ảnh mờ, search trùng) | **Bỏ ngay**, không mất thời gian |

3. Title ≤ **50 ký tự**, format `Windows 11 - Area - Issue`. Đếm trước khi paste.
4. Đủ **3 file**: screenshot khung đỏ + `.mp4` (mic tắt) + console `.txt`.
5. Ghi dòng `Duplicate check: searched "…" on 15/12; closest issues: …` trong body.

---

## Mẫu ghi nhanh khi đang test (copy vào `run-log.md`)

```
### Finding F<n> — <giờ>
- URL:
- Thao tác:
- Kỳ vọng:
- Thực tế:
- Repro: /3
- Nhóm DNFI? (404 / tài liệu cũ / đếm job / ảnh mờ / search trùng): có/không
- Dup-check: searched "…" → closest: <ID> (<title>) — khác ở chỗ …
- Quyết định: BÁO / KHÔNG BÁO / +1
```

---

## Checklist cuối ngày

- [ ] 13 ảnh đã upload + mở lại kiểm tra từng file (không blank, đúng trang)
- [ ] Test case đã **Submit Results** → **Finish**, có ảnh `tc-12641992-submitted.png`
- [ ] Time Spent đã điền = tổng trong `run-log.md`
- [ ] 1 bug (nếu có) đã dup-check + đủ 3 attachment + title ≤ 50 ký tự
- [ ] `run-log.md` đã ghi đủ findings + thời gian từng step
- [ ] Nếu bị TTL hỏi → trả lời trong 48h

---

**Created:** 2026-12-14 · **Áp dụng cho:** 15/12/2026 · **Environment:** Windows 11 Home – Chrome
