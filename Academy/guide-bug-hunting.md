# 🎯 Săn bug như agent khác — kinh nghiệm từ skill `utest-bug-hunt`

> Nguồn: skill `utest-bug-hunt` (agent khác chia sẻ) — đã cài trong repo tại
> `skills/utest-bug-hunt/` và `.opencode/skills/utest-bug-hunt/`.
> Đọc kèm: `skills/utest-bug-hunt/SKILL.md` (luật đầy đủ) và
> `skills/utest-bug-hunt/TEACHING-GUIDE.md` (cách dạy agent khác).

## 1. Tư duy cốt lõi: precision > số lượng

- **1 bug được approve giá trị hơn 5 bug bị reject.**
- Không đẩy bug yếu cho đủ số. Sau **3 lần kiểm sạch liên tiếp** → dừng và báo "không tìm thấy bug".
- Thước đo mỗi cycle: **Precision = approved / đã nộp**; số bug trùng và số bug bị reject vì
  by-design phải giảm về 0.

## 2. Quy trình 6 phase

| Phase | Việc phải làm | Câu hỏi kiểm tra |
|---|---|---|
| **0 — Harvest issues** | Dump **toàn bộ** issue của cycle: mọi status (New, Approved, **Rejected**, Pending, Resolved, Disputed, Under Review), mọi trang. Ghi ID, title, status, tester, area | "Đã đủ mọi trang và cả Rejected chưa?" |
| **1 — Pick targets** | Ưu tiên khu vực **0 issue**; loại các class đã bị reject (404, tài liệu cũ, đếm số, tin cũ, footer/icon, ảnh mờ, lỗi minor/console-only, site brand); loại cùng root cause (permutation) | "Khu này đã ai báo chưa? Có cùng gốc lỗi không?" |
| **2 — Paired comparison** | Không soi 1 trang đơn lẻ. Phải có **cặp đối chứng A vs B**: listing vs detail, hub vs child, EN vs FR/IT/CN/JP, web vs PDF, card vs đích đến, brand A vs brand B, năm nay vs năm trước | "**Cái gì so với cái gì?**" |
| **3 — Verify browser thật** | Chỉ kết luận từ DOM browser thật, không từ HTML tĩnh/curl. Đọc lại sau **≥ 2 tool call** (site render async/debounce). Ghi URL chính xác + giá trị quan sát (status, lang, ngày, số, href) + bằng chứng bản đúng tồn tại | "Đã mở DOM chưa? Đã đọc lại chưa?" |
| **4 — By-design test** | Trả lời 3 câu: (1) Bản đúng có tồn tại thật không? (2) Trang cùng loại có giống vậy không? (3) Toàn site/ngôn ngữ có nhất quán không? Nếu nhất quán → by-design, **bỏ** | "Hay đây là thiết kế của cả site?" |
| **5 — Evidence gate** | Chỉ ứng viên đủ hết: URL chính xác · bản đúng đã mở · actual tái hiện ≥ 2 lần · repro đúng slot · title ≤ 80 ký tự (≤ 50 nếu cycle ghi rõ, xem `utest-title`) · đã đối chiếu full issue dump · không thuộc class bị reject | "Có thiếu bằng chứng nào không?" |
| **6 — Output** | Ghi Title (kèm số ký tự), URL, Steps, Expected, Actual, Evidence, Confidence, Reject risk + phản biện, Duplicate check | "Nếu TTL reject thì mình cãi bằng gì?" |

## 3. Bài học từ case thật (Kering cycle #568581)

### Case tốt — được Approved: `#7339772 Windows 11 - Agenda - Shows news not events`

- **Cặp đối chứng:** trang **Agenda** (hứa hẹn events) vs trang **News** → nội dung giống hệt nhau,
  4 bài cùng thứ tự. Cặp đối chứng chứng minh **sai nguồn dữ liệu**, không phải cảm giác.
- **By-design test:** đây là lỗi rõ ràng vì tên trang và block giới thiệu nói "events" nhưng nội dung
  là news.
- **Kết quả:** Approved (Functional · Medium · Every Time), title 40 ký tự.

### Case bị loại đúng — Press pagination (draft, không nộp)

- Chỉ 12 bài đầu hiện ra, không có nút phân trang; `?page=2` vẫn trả dữ liệu.
- Nhưng **mọi listing trên site** (Group News, Sustainability News, Press News) đều 12 bài như vậy
  → pattern toàn site → rủi ro by-design cao → **không nộp**.

### False positive đã tránh được nhờ verify browser thật

- **Language switcher** bị đánh giá lỗi từ HTML tĩnh; mở browser thật thì menu link đúng trang đã dịch.
- **Search/filter "hỏng"** vì đọc 1 lần lúc trang còn loading; đợi debounce xong thì chạy đúng.
- **String scan báo soft-404 mọi trang** vì template 404 nằm trong JS bundle — không tin heuristic
  khi chưa mở DOM.

## 4. Checklist nhanh trước khi tin một ứng viên

- [ ] Đã dump đủ issue list (gồm Rejected, mọi trang) và đối chiếu?
- [ ] Có cặp đối chứng A vs B rõ ràng?
- [ ] Đã verify trong browser thật và đọc lại sau ≥ 2 tool call?
- [ ] Đã trả lời 3 câu by-design và không thấy pattern toàn site?
- [ ] Có URL chính xác + bằng chứng bản đúng tồn tại + actual tái hiện ≥ 2 lần?
- [ ] Title đúng format, đã đếm ký tự (≤ 80, hoặc ≤ 50 nếu cycle yêu cầu)?
- [ ] Không thuộc class bị reject của cycle?
- [ ] Đã ghi confidence + reject risk + phản biện?

## 4b. Công cụ trong repo

- **Browser:** Playwright MCP (click/type/eval/snapshot) + chrome-devtools MCP (console/network/screenshot).
- **Phase 0 issue list:** đăng nhập uTest trong profile MCP một lần, hoặc dùng `cycles/<cycle>/issues-snapshot.md` do anh xuất; thiếu dump thì phải nói rõ là chưa đủ.
- **Khung đỏ evidence:** `skills/utest-bug-hunt/scripts/annotate-red-box.ps1` (PowerShell + System.Drawing).
- **PDF:** mở bằng browser + screenshot; chưa có tool trích text nên so bằng mắt, ghi rõ URL + số trang.

## 5. Giới hạn

Luật giúp chặn lỗi phổ biến, nhưng trực giác "chỗ này có mùi" và khả năng đổi hướng sau false
positive vẫn là phán đoán. Cách rèn tốt nhất: sau mỗi cycle ghi lại case đúng/sai vào **Case Library**
trong `skills/utest-bug-hunt/SKILL.md`.
