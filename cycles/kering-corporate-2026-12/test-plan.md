# Test Plan — Kering Corporate Website (uTest Academy Cycle 5/6)

| Field | Value |
|---|---|
| **Cycle** | `#568581` — uTest Academy Dec 2026 Challenge — Group 1 |
| **Slug** | `kering-corporate-2026-12` |
| **Level** | Cycle (toàn bộ website in scope) |
| **Status** | Approved (user xác nhận 2026-12-14) |
| **Version** | 1.0 |
| **Owner** | nguyenxuanthanh0807 |
| **Test URL** | https://www.kering.com/en/ |
| **Window** | 2026-12-14 18:00 → 2026-12-17 16:00 (UTC+7) |

## 1. Objective

Hoàn thành **1 approved test case** + **1 approved bug report** trong cycle Academy 5/6, đồng thời
luyện đúng 3 kỹ năng cycle này dạy: báo bug không lỗi form, tránh duplicate/known issue, thực thi
test case đúng Pass / Fail / Fail & Report Issue.

## 2. Scope

### In scope

- `kering.com/en` — 5 nhóm Focus Areas: Navigation/Houses, Investor Relations & Financial Tools,
  Sustainability, Talent & Careers, Press Room & Media.
- Các flow: search, filter tài liệu theo năm, chart share price, ESG data filter, job board filter +
  Apply Now redirect, media/PDF download, governance profile links, interactive timelines.

### Out of scope (kèm lý do)

| Vùng | Lý do |
|---|---|
| Contact Us (Call Us / Email Us) | OOS do TTL khai báo |
| Field validation | OOS — ảnh `Field_validation.png` |
| Accessibility / Usability / Security | OOS — track riêng của Academy |
| Landscape mode, desktop view trên mobile browser, resize window | OOS do TTL khai báo |
| Internet Explorer | OOS — browser danh sách loại trừ |
| Site brand riêng (gucci.com, ysl.com, bottegaveneta.com…) | Ngoài domain in scope; chỉ báo nếu **link từ kering.com** sai |
| Lỗi chỉ có trong console/network mà user không thấy | OOS — "not visible to regular users" |
| Minor visual / minor content / l10n lẻ tẻ | OOS — nhiễu, dễ reject |
| Submit job application thật, tạo account bằng dữ liệu thật | Cấm bởi Rules of Engagement |

### Giả định & câu hỏi mở

| # | Giả định / câu hỏi | Trạng thái |
|---|---|---|
| 1 | Console log = Chrome DevTools Console save `.txt` (cycle không yêu cầu proxy/`.chls`) | ✅ theo Issue Reporting Instructions |
| 2 | `Apply Now` job board dùng ATS bên thứ ba (SuccessFactors/Workday) — redirect sai vẫn báo được vì link xuất phát từ kering.com | ✅ theo Focus Area 4 |
| 3 | Không cần slot trước khi claim test case (overview không nói bắt buộc) — vẫn claim slot trước cho chắc | ✅ |

## 3. Environment Matrix

| Environment | Thiết bị | OS | Browser | Mạng | Ưu tiên |
|---|---|---|---|---|---|
| E1 | Laptop | Windows 11 Home | **Chrome** | WiFi nhà | **P0 — primary, mọi test case + bug chính** |
| E2 | Laptop | Windows 11 Home | Firefox | WiFi nhà | P2 — cross-browser cho bug đã tìm ở E1 |
| E3 | Laptop | Windows 11 Home | Edge | WiFi nhà | P2 — cross-browser |
| E4 | Apple iPhone 15 | iOS 26.5 | Safari | MobiFone | P2 — chỉ khi còn thời gian; log qua Safari Web Inspector |
| E5 | Apple iPhone 15 | iOS 26.5 | Chrome | MobiFone | P3 |

Setup bắt buộc mỗi session: clear cache + cookies → tắt ad-blocker/script blocker → DevTools mở,
tick **Preserve log**.

## 4. Rủi ro & ưu tiên

| # | Rủi ro | Khả năng | Ảnh hưởng | Ưu tiên |
|---|---|---|---|---|
| R1 | Bug dễ thấy bị testers khác báo trước → duplicate | Cao | Report bị reject | **P0** — check submitted issues trước khi submit |
| R2 | Report dính out-of-scope (minor visual/content, field validation) | Cao | Reject | **P0** — chạy `utest-triage` trước mỗi report |
| R3 | Test case bấm sai Pass/Fail hoặc quên submit | Trung bình | Mất approved test case | **P0** — theo bảng luật trong `test-case.md` |
| R4 | Thiếu 1 trong 3 attachment (đặc biệt console log) | Trung bình | Reject | **P1** — checklist trước submit |
| R5 | Site nặng, lazy-load → tưởng là bug nhưng chỉ là chờ | Trung bình | Report sai | **P1** — chờ network idle rồi mới kết luận |
| R6 | PDF/asset tải chậm do mạng VN → tưởng lỗi file | Trung bình | Report sai | **P1** — thử lại 2 lần, so sánh ở Firefox |
| R7 | Job board/ATS bên thứ ba lỗi do môi trường của họ | Thấp | Reject | **P2** — chỉ báo lỗi redirect/link từ kering.com |
| R8 | Hết thời gian trước 17/12 16:00 | Trung bình | Fail cycle | **P1** — test case xong trong ngày 1 |

## 5. Chiến lược test

1. **Kiểu:** manual, device thật — không automation (uTest cấm), không proxy (cycle không yêu cầu).
2. **Thứ tự:** test case trước (Structured) → smoke navigation → exploratory theo Focus Areas.
3. **Phân bổ thời gian:**

| Khối | Thời lượng | Nội dung |
|---|---|---|
| A (14/12 tối) | 90 phút | Step 1–3 (ToU, Notes, About) + nav **Group, Houses, Talent** — chụp ≥ 2 ảnh mỗi nav |
| B (15/12 sáng) | 90 phút | Nav **Sustainability, Finance, Press** — chụp ≥ 2 ảnh mỗi nav, soi PDF + chart |
| C (15/12 chiều) | 60 phút | Repro + đóng gói bug (screenshot khung đỏ, mp4, console log) |
| D (15/12 tối) | 45 phút | Submit bug; cross-browser xác nhận nếu cần |
| E (16/12) | 60 phút | Step 10 review → Submit Results → Finish; buffer |

## 6. Coverage Map

| # | Vùng (in scope) | URL chính | Test case? | Trạng thái | Ghi chú ưu tiên |
|---|---|---|---|---|---|
| 1 | Global search + filter section/date | icon search trên header | ⬜ | Chưa test | Query trả 0 kết quả sai = bug giá trị cao |
| 2 | Houses / brand pages | `/en/houses/` + 12 brand page | ⬜ | Chưa test | So khớp mô tả + link retail ngoài |
| 3 | Governance profiles | `/en/group/our-governance/board-of-directors/`, `/executive-committee/` | ⬜ | Chưa test | Có URL chứa apostrophe + chữ hoa lẫn → nghi 404 |
| 4 | Interactive timeline / history | `/en/group/culture-and-heritage/group-history/` | ⬜ | Chưa test | Timeline không click được = bug |
| 5 | Financial publications + filter năm | `/en/finance/publications/`, `/en/finance/regulated-information/` | ⬜ | Chưa test | **Ứng viên số 1** — tải sai PDF / 404 archive |
| 6 | Kering Share `KER:FP` | `/en/finance/kering-share/` | ⬜ | Chưa test | Chart daily/monthly/multi-year + bảng dividend |
| 7 | Webcast playback | `/en/finance/capital-markets-day/`, `/en/finance/shareholders-information/general-meeting/` | ⬜ | Chưa test | Cross-browser media |
| 8 | EP&L / ESG data + filter | `/en/sustainability/measuring-our-impact/our-ep-l/` (+ `ghg-emissions-results`, `raw-materials-results`, `results`) | ⬜ | Chưa test | Filter không update chart = bug |
| 9 | Sustainability PDFs | `/en/sustainability/news-and-resources/publications-and-videos/` | ⬜ | Chưa test | Link/PDF corrupt |
| 10 | Kering Foundation routing | `/en/group/kering-for-women/kering-foundation/` | ⬜ | Chưa test | Chỉ báo nếu thấy trên UI |
| 11 | Job board + filter | `/en/talent/job-offers/` + 6 region + 14 brand careers | ⬜ | Chưa test | Filter sai vùng/brand = bug |
| 12 | `Apply Now` redirect | từ job detail | ⬜ | Chưa test | Sai trang/loop; **không** submit application |
| 13 | Press news + search | `/en/press/news/` | ⬜ | Chưa test | Search không lọc đúng |
| 14 | Press media / logo library | `/en/press/resources/`, `/en/press/resources/logo-library/`, `/en/press/special-reports/` | ⬜ | Chưa test | Download 0KB / sai định dạng |
| 15 | Inspiration products | `/en/group/kering-highlights/` (và `/en/kering-highlights-articles/`) | ⬜ | Chưa test | Chi tiết không mở được |

**Gaps:** test case thực tế do uTest cấp — các vùng trên là exploratory, không gắn ID giả.

## 7. Kế hoạch bằng chứng

| Loại | Yêu cầu | Cách làm trên Windows |
|---|---|---|
| Screenshot | `.png` / `.jpg`, khung đỏ quanh defect | ShareX / Snip & Sketch → vẽ rectangle đỏ |
| Video | `.mp4`, full repro, **không tạp âm** | `Win + Alt + R` (Xbox Game Bar), mic mặc định off |
| Console log | `.txt` / `.log` | DevTools → Console → right-click → **Save as…** (tick Preserve log trước khi repro) |

PII cần blur cả 3 file: email, tên, SĐT, địa chỉ, ảnh đại diện (kể cả tên job listing hoặc email
footer). Không cần blur: tên site, URL, tên tài liệu công khai.

## 8. Exit criteria

- ✅ 1 test case submitted (Pass trên tất cả step, hoặc Fail có report đi kèm đúng luật)
- ✅ 1 bug report submitted đủ 3 attachment, đã triage, không duplicate
- ⛔ Dừng khi: hết 17/12 16:00; hoặc đã đủ 1 bug approved sớm (không nộp thêm để tránh rủi ro reject)
- ⛔ Dừng sớm nếu site không truy cập được > 30 phút → báo vào cycle chat, không tự đoán

## 9. Chống duplicate (bắt buộc trước mỗi lần submit)

1. Mở tab **Issues** của cycle → sort mới nhất → search keyword của bug mình định báo.
2. Nếu đã có: **confirm (+1)** issue đó, ghi lại ID, và nếu liên quan test case thì dán ID vào step.
3. Nếu là biến thể cùng bug ở trang khác → **không báo**.
4. Ghi lại vào `test-case.md` / `README.md` mục Bugs Found để tránh tự trùng.

---

**Created:** 2026-12-14 · **Version:** 1.0
