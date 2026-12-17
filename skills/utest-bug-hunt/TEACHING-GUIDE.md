# Hướng dẫn dạy agent khác săn bug hiệu quả

Tài liệu này giải thích cách dùng skill `utest-bug-hunt` và cách huấn luyện agent khác đạt độ chính xác tương đương.

## 1. Cài skill (đã cài trong repo)

- `skills/utest-bug-hunt/` — bản gốc (git tracked), gồm:
  - `SKILL.md`: skill đầy đủ
  - `prompt-short.txt`: bản ngắn để dán làm system prompt cho agent không hỗ trợ skill
  - `TEACHING-GUIDE.md`: file này
- `.opencode/skills/utest-bug-hunt/` — bản mirror để OpenCode tự nạp skill.
- Khi sửa skill: sửa trong `skills/` rồi copy sang `.opencode/skills/` theo quy trình repo đang dùng.

## 1b. Công cụ & quyền truy cập

- **Browser MCP:** dùng Playwright MCP để click/type/eval/snapshot; chrome-devtools MCP để xem console/network/screenshot. Không kết luận từ curl/HTML tĩnh.
- **Phase 0 issue list:** cần session uTest đã đăng nhập. Nếu profile MCP chưa đăng nhập, nhờ user đăng nhập một lần hoặc dùng file `cycles/<cycle>/issues-snapshot.md` do user xuất. Thiếu dump thì nói rõ là chưa đủ, không được tuyên bố đã check duplicate sạch.
- **So sánh PDF:** mở PDF bằng browser + screenshot, ghi URL và số trang; nếu chưa có tool trích text thì so bằng mắt và nói rõ.
- **Khung đỏ evidence:** chạy `skills/utest-bug-hunt/scripts/annotate-red-box.ps1` (PowerShell + System.Drawing) hoặc vẽ tay.

## 2. Dạy agent theo 7 bước

1. **Đưa skill vào ngữ cảnh trước khi giao việc.** Câu lệnh mẫu: "Đọc skill utest-bug-hunt rồi săn bug cho cycle <id>". Không giao việc săn bug trước khi agent đọc skill.

2. **Bắt agent làm Phase 0 trước.** Yêu cầu agent dump đủ issue list (mọi status, mọi trang) và đọc lại cho bạn nghe trước khi test. Nếu agent bỏ qua bước này, nhắc lại.

3. **Yêu cầu mỗi ứng viên phải có cặp đối chứng.** Câu hỏi kiểm tra: "Cái gì so với cái gì?". Nếu agent chỉ nói "trang này sai", chưa đạt.

4. **Bắt trả lời 3 câu by-design.** Bản đúng có tồn tại không? Trang cùng loại có giống không? Toàn hệ có nhất quán không?

5. **Bắt bằng chứng cụ thể.** URL chính xác, giá trị quan sát được (status, lang, ngày, số), và bằng chứng bản đúng tồn tại. Không chấp nhận "có vẻ lỗi".

6. **Bắt ghi confidence và reject risk.** Agent phải tự nói ứng viên nào yếu, vì sao. Nếu agent không dám loại bỏ ứng viên yếu, nhắc: "Không đủ chắc thì nói không tìm được". Title phải đúng `utest-title` (≤80 ký tự, hoặc ≤50 nếu cycle ghi rõ).

7. **Chấm precision sau mỗi cycle.** Ghi lại bug nào được approve, bug nào bị reject và lý do (DNFI, WAD, duplicate). Đưa các case đó vào Case Library trong SKILL.md. Đây là bước quan trọng nhất để agent tiến bộ.

## 3. Các lỗi hay gặp và cách sửa

| Lỗi agent hay mắc | Cách chặn |
|---|---|
| Kết luận từ HTML tĩnh hoặc curl | Bắt verify trong browser thật, ghi rõ đã mở DOM |
| Kết luận sau 1 lần đọc khi trang còn loading | Bắt đọc lại sau ít nhất 2 tool call |
| Báo bug trùng issue đã có | Bắt dump đủ issue list gồm cả Rejected trước khi test |
| Báo pattern toàn site là bug | Bắt chạy by-design test, so trang cùng loại |
| Đẩy bug yếu cho đủ số | Bắt dừng sau 3 lần kiểm sạch, báo không tìm được |
| Title quá dài, thiếu evidence | Dùng evidence gate trong Phase 5 |

## 4. Đo hiệu quả

Theo dõi 2 chỉ số mỗi cycle:
- Precision = số bug approved / số bug đã nộp
- Số bug trùng hoặc bị reject vì by-design

Mục tiêu: precision tăng dần, số bug trùng giảm về 0. Số lượng bug tìm được không phải thước đo chính.

## 5. Giới hạn

Không phải mọi thứ đều dạy được bằng luật. Trực giác "chỗ này có mùi" và khả năng đổi hướng sau khi bị false positive vẫn là phán đoán. Cách tốt nhất để rèn là cho agent xem lại chính các case sai của nó và ghi bài học vào Case Library.
