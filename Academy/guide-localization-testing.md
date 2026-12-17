# Hướng dẫn Localization Testing

> Học phần uTest Academy — Localization Testing (L10N · T9N · I18N · G11N)

## 1. Localization Testing là gì?

Localization testing là kiểm thử sản phẩm đã được **quốc tế hóa (internationalized)** để đảm bảo phiên bản dành cho một thị trường/locale cụ thể hiển thị và hoạt động đúng: ngôn ngữ, văn hóa, định dạng ngày giờ, tiền tệ, số, đơn vị đo, hướng chữ, hình ảnh…

Mục tiêu: sản phẩm phù hợp về **ngôn ngữ và văn hóa** với người dùng mục tiêu → tăng trải nghiệm người dùng và mức độ tương tác.

## 2. Các loại Localization (4 thuật ngữ quan trọng)

| Loại | Tên đầy đủ | Định nghĩa | Cần gì | Ví dụ |
|------|-----------|-----------|--------|-------|
| **L10N** | Localization | Thích ứng sản phẩm cho một khu vực cụ thể | Dịch + thích ứng văn hóa | Đổi tham chiếu "Thanksgiving" cho phù hợp toàn cầu |
| **T9N** | Translation | Chuyển văn bản từ ngôn ngữ này sang ngôn ngữ khác | Chỉ ngôn ngữ | Dịch "Welcome" → "Bienvenue" (Pháp) |
| **I18N** | Internationalization | Thiết kế sản phẩm để dễ localize cho nhiều locale **không cần sửa code/kiến trúc** | Kỹ thuật (Unicode, externalized text, UI linh hoạt) | Dùng UTF-8 và resource files cho text |
| **G11N** | Globalization | Thiết kế sản phẩm dùng được trên toàn cầu | I18N + L10N | Thiết kế app hỗ trợ nhiều ngôn ngữ |

**Takeaway:**
- **L10N** = tùy biến nội dung/UI cho một đối tượng cụ thể
- **T9N** = dịch văn bản thuần túy
- **I18N** = chuẩn bị kỹ thuật cho đa ngôn ngữ
- **G11N** = bức tranh tổng thể, bao gồm cả I18N và L10N

**Phân biệt nhanh:**
- Internationalization = **chuẩn bị** sản phẩm để dùng được mọi nơi.
- Localization = **thêm tính năng/nội dung** cho một locale cụ thể.
- G11N = khái niệm rộng hơn, bao gồm I18N như một phần của quy trình.
- G11N còn được gọi là **NLS** (National Language Support / Native Language Support) — thuật ngữ do Microsoft, IBM, Sun Microsystems tạo ra.

## 3. Vì sao cần Localization Testing?

- Khách hàng và thị trường của sản phẩm thường mang tính toàn cầu; cần đáp ứng yêu cầu của từng quốc gia nơi sản phẩm được bán.
- Lợi ích thương mại: tiếp cận thêm nhiều thị trường.
- Thách thức: ngân sách của ban quản lý thường tập trung vào ngôn ngữ gốc (tiếng Anh), ít chú trọng ngôn ngữ khác.

## 4. Key points của Localization & Internationalization

### Ngôn ngữ (Language)
- Văn bản mã hóa máy tính: dùng **Unicode** để hỗ trợ nhiều bộ ký tự.
- Hệ đếm khác nhau: một số nước dùng cách đếm khác hệ 1, 2, 3.
- Hướng viết: trái→phải (Đức, Anh, Pháp) và phải→trái (Ả Rập, Trung Đông).
- Biến thể chính tả cùng một ngôn ngữ: *colour vs color*, *Localisation vs Localization*, *tomato vs tomatoe*.
- Quy tắc viết hoa và sắp xếp (sorting).
- Phím tắt và bố cục bàn phím (keyboard layout) khác nhau.

### Văn hóa (Culture)
- Hình ảnh và màu sắc: dễ hiểu và phù hợp văn hóa.
- Tên và danh xưng (names & titles).
- Số định danh do chính phủ cấp: SSN (Mỹ), SIN (Canada), passport…
- Số điện thoại, địa chỉ, mã bưu chính.
- Tiền tệ: ký hiệu và vị trí ký hiệu tiền tệ.
- Đơn vị đo lường (weights & measures).
- Khổ giấy (ít gặp).
- Quy ước viết.
- Định dạng ngày/giờ, lịch (Gregorian vs Lunar…).
- Múi giờ: sản phẩm quốc tế thường dùng **UTC**.
- Định dạng số: dấu thập phân, nhóm chữ số.

## 5. Khó khăn khi Localization Testing

- Chu kỳ phát triển dài hơn; phần mềm lớn khó bảo trì.
- Khó duy trì song song các phiên bản văn bản trong suốt vòng đời sản phẩm: mỗi dòng text mới hiển thị cho người dùng phải có bản dịch tương ứng trong hệ thống.
- **Thêm ngôn ngữ mới thường là "mỏ vàng" bug cho tester.**

## 6. Ví dụ bug theo từng loại

### L10N — thích ứng văn hóa/địa phương sai
- **Định dạng ngày sai:** hiển thị MM/DD/YYYY thay vì DD/MM/YYYY ở khu vực dùng DD/MM/YYYY.
- **Ký hiệu tiền tệ sai:** dùng `$` thay vì `€` ở châu Âu.
- **Ngôn ngữ sai:** hiển thị tiếng Tây Ban Nha cho người dùng nói tiếng Bồ Đào Nha.
- **Thiếu tinh tế văn hóa:** hình ảnh/icon phản cảm hoặc không phù hợp văn hóa.
- **Hướng chữ sai:** hiển thị LTR thay vì RTL cho tiếng Ả Rập.
- **Nội dung chưa dịch:** nút, nhãn, thông báo lỗi còn nguyên ngôn ngữ gốc.
- **Đơn vị đo sai:** dùng imperial (feet, inches) thay vì metric (mét, cm).
- **Thuật ngữ không nhất quán:** cùng khái niệm nhưng dùng từ khác nhau giữa các trang.
- **Lỗi font:** font không hỗ trợ ký tự đặc biệt/dấu phụ.

### T9N — dịch sai/thiếu
- **Dịch không chính xác:** sai nghĩa hoặc sai ngữ pháp.
- **Thiếu bản dịch:** một phần website vẫn ở ngôn ngữ gốc.
- **Dịch quá mức (over-localization):** dịch cả tên thương hiệu/thuật ngữ kỹ thuật không nên dịch.
- **Thuật ngữ không nhất quán:** cùng thuật ngữ nhưng dịch khác nhau.
- **Thiếu tinh tế văn hóa:** bản dịch phản cảm/không phù hợp.
- **Text bị cắt (truncated):** bản dịch dài hơn gây tràn/cắt.
- **Hình ảnh chưa bản địa hóa:** ảnh chứa chữ nhưng không được dịch.
- Ví dụ thực tế: "Check Out" (rời khách sạn) bị dịch thành "Verificación" (xác minh); dùng Google Translate gây cụm từ thiếu tự nhiên.

### I18N — lỗi do chuẩn bị kỹ thuật
- **Sai encoding:** dùng sai bảng mã → text bị lỗi font (garbled).
- **Layout không linh hoạt:** text tràn/lệch khi độ dài thay đổi (ví dụ "Login" → "Anmelden" bị cắt).
- **Lỗi hỗ trợ Unicode:** không xử lý đúng ký tự đặc biệt/dấu phụ.
- **Hard-coded text:** text nhúng trong code thay vì để trong resource file → không dịch được.
- **Lỗi định dạng tiền tệ/số:** không hỗ trợ ký hiệu và định dạng theo locale.
- **Hỗ trợ RTL hỏng:** không mirror layout cho tiếng Ả Rập.
- **Lỗi định dạng ngày/giờ:** không theo định dạng của locale.
- **Hình ảnh không co giãn:** ảnh không resize khi độ dài text thay đổi.
- **Nhận diện ngôn ngữ sai:** không phát hiện đúng ngôn ngữ ưu tiên của người dùng.

### G11N — lỗi tổng thể
- **Localize không đồng nhất:** một phần website được localize, phần khác thì không.
- **Nhận diện locale sai:** hiển thị sai ngôn ngữ/nội dung theo vùng.
- **Nội dung không dịch được:** hard-coded text hoặc thiếu hỗ trợ ký tự đặc biệt.
- **Quản lý resource kém:** thiếu/file dịch chưa đầy đủ.
- **Thiết kế không linh hoạt:** không chịu được text giãn/co theo ngôn ngữ.
- **Hiệu năng kém:** tải nội dung localize chậm.
- **Thiếu tinh tế văn hóa:** hình ảnh/icon/text phản cảm.
- **Định dạng sai:** ngày, giờ, số, tiền tệ không theo chuẩn vùng.
- Ví dụ: e-commerce hiển thị giá USD cho người dùng Pháp thay vì EUR; flight booking hiển thị "12/06/2025" nhưng hệ thống hiểu là 6/12 cho người dùng UK.

## 7. uTest Localization — cách tham gia cycle

### Nhận diện cycle
- Trong uTest platform, cycle Localization có icon **`Lc`** cạnh test cycle ID.
- **Payout table** nằm ở phần overview: có **6 issue types**, mỗi loại có mức trả khác nhau → xem kỹ trước khi accept và report.

### 6 issue types (Bug Type trong Localization cycle)
| Issue Type | Ghi chú |
|-----------|---------|
| **Corrupted Characters** | Ký tự bị lỗi/garbled |
| **Missing Translation** | Nội dung chưa được dịch |
| **Poor Translation** | Bản dịch kém/sai nghĩa |
| **Truncation and Overlap** | Text bị cắt hoặc chồng lấn |
| **Currency and Number Format** | Sai định dạng tiền tệ/số |
| **Other/General** | Shipping options, form entry, foreign OS issue, foreign input method issue (bàn phím ký tự nước ngoài), 3rd party software, disputed borders map, images/colors (comprehensibility & cultural appropriateness), culture, subtitling film/video, spoken (audio) |

### Accept cycle — Specified Language
- Sau khi bấm **Accept**, popup **Specified Language** mở ra → chọn ngôn ngữ đang test.
- **Lưu ý:** ngôn ngữ đó phải có trong **tester profile**, nếu không sẽ không join được cycle.
- Chỉ thêm ngôn ngữ bạn thực sự biết/familiar; **không thêm ngôn ngữ bạn không quen**.

### Report Issue
- Vào **Type drop-down** → **phân loại issue trước** khi điền các field bên dưới. Field sẽ thay đổi tùy theo Type.
- Chọn **Missing Translation** hoặc **Poor Translation** → xuất hiện thêm field **Recommended String** và **Actual String**.
- **Issues tab:** field **Bug Type** có 6 loại mới (có thể re-order). Nếu cycle có nhiều ngôn ngữ, kiểm tra **cột Language** ngoài cùng bên phải.
- Hoàn tất report → bấm **Submit Issue** như cycle Functional.
- Bug sẽ được **LNE (Localization Expert)** review → approve (Somewhat / Very / Exceptional) hoặc reject nếu không valid.

### Quy tắc quan trọng
- **Dùng tiếng Anh** cho tất cả bug report trừ khi scope của cycle nói khác.
- Khai báo ngôn ngữ mình biết trong profile để đủ điều kiện tham gia Localization projects.
- Đọc kỹ **overview** của cycle và **Issue Reporting Instructions** trước khi report.
- Thông tin phải **chính xác** — **không đoán, không dùng app dịch (kể cả Google Translate)**.
- Có gì không rõ → hỏi qua **uTest cycle chat**; câu hỏi liên quan Terms of Use thì email TE của cycle.
- Không report field validation / accessibility / usability / security (theo quy định chung của workspace).

## 8. Checklist khi test Localization

- [ ] Chọn đúng ngôn ngữ trong Specified Language popup (ngôn ngữ có trong profile)
- [ ] Đọc overview + Issue Reporting Instructions + payout table
- [ ] Kiểm tra text trên các màn hình chính: headings, paragraphs, buttons, labels, navigation, error messages
- [ ] Kiểm tra định dạng ngày/giờ, lịch, múi giờ
- [ ] Kiểm tra tiền tệ (ký hiệu, vị trí), định dạng số (dấu thập phân, nhóm số)
- [ ] Kiểm tra đơn vị đo, số điện thoại, địa chỉ, mã bưu chính, số định danh
- [ ] Kiểm tra hướng chữ RTL, mirror layout (nếu có tiếng Ả Rập…)
- [ ] Kiểm tra font, ký tự đặc biệt, dấu phụ, encoding
- [ ] Kiểm tra text dài: truncation, overlap, layout vỡ
- [ ] Kiểm tra hình ảnh/icon/màu sắc phù hợp văn hóa
- [ ] Kiểm tra tính nhất quán thuật ngữ
- [ ] Chụp screenshot highlight + quay video + log (nếu cần), che PII
- [ ] Phân loại đúng **Type** trước khi điền field
- [ ] Title theo format: `Device Name - Area - Issue Description` (≤ 80 ký tự)
- [ ] Điền Recommended String + Actual String (với Missing/Poor Translation)
- [ ] Kiểm tra cột Language khi cycle có nhiều ngôn ngữ
- [ ] Viết report bằng tiếng Anh, không dùng translator app

## 9. Bug report template cho Localization

```
Environment: [Device] - [OS] - [App/Site] - [Language/Locale] - [Network]
App version: [VERSION]

Steps to Reproduce:
1. [Step 1]
2. [Step 2]
3. [Step 3]

Expected Result:
[Kết quả mong đợi — đúng ngôn ngữ/định dạng/văn hóa]

Actual Result:
[Kết quả thực tế — text sai/chưa dịch/bị cắt…]

Reproducibility: Reproduced X/X attempts.

Attachments:
- Screenshot (.png) - defect highlighted with red rectangle
- Screen recording (.mp4) - full repro, no background noise
- Device log (.txt/.log) - PII blurred
```

### Riêng cho Missing / Poor Translation
```
Actual String: [Chuỗi thực tế hiển thị]
Recommended String: [Chuỗi dịch đề xuất — tiếng Anh hoặc ngôn ngữ đích đúng]
```
