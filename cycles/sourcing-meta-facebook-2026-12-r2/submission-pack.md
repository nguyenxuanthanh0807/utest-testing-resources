# Submission Pack — Meta/Facebook Sourcing (Dec 2026 R2)

> Bản nháp để điền nhanh khi slot mở. **Không bao giờ ghi số thẻ thật vào file này hoặc repo.**
> Chỉ dùng bảng dưới để biết *cần điền trường gì*, rồi điền thẳng vào file Excel mẫu.

---

## 0. Thứ tự thao tác khi slot xuất hiện

> Không có slot = không có test case để nộp. Nhưng **90% công việc chuẩn bị được trước**.

### Template phải dùng

| Environment của bạn | File mẫu |
|---------------------|----------|
| `Vietnam - DEBIT - VISA - VIETINBANK` | **`Source - Debit Cards Form .xlsx`** |

> ❌ Không dùng `Credit Cards Form`, không dùng form GCash/BLIK/MoMo/PayPal/UPI/... dù có đính kèm.
> ✅ Nếu file đính kèm xuất hiện 2 lần (`_` và khoảng trắng) — chỉ tải 1 bản.

### Chuẩn bị trước (làm ngay, không cần slot)

- [ ] Mở tab **OVERVIEW** của cycle, tải **file Excel mẫu** về máy
- [ ] Điền sẵn một bản nháp (lưu **ngoài repo**, không đồng bộ cloud nếu không cần)
- [ ] Mã hoá sẵn bản nháp bằng `encrypt-and-verify.ps1` → có file `*-encrypted.xlsx`
- [ ] Soạn sẵn email passcode (chưa gửi)
- [ ] Xác nhận thẻ đã bật thanh toán quốc tế + online

### Khi slot xuất hiện (mục tiêu: xong trong 15 phút)

| # | Thao tác | Thời gian |
|---|----------|-----------|
| 1 | Đọc **Slot Details** — đúng `Vietnam - DEBIT - VISA - VIETINBANK`? | 1 phút |
| 2 | Bấm claim/accept slot → test case tự động được claim, **đồng hồ 1 giờ bắt đầu** | 1 phút |
| 3 | Kiểm tra lại thông tin thẻ trên bản nháp, cập nhật nếu cần | 5 phút |
| 4 | Chạy `encrypt-and-verify.ps1` với bản cuối → phải **PASS** | 3 phút |
| 5 | Gửi email passcode | 2 phút |
| 6 | Upload file đã mã hoá qua Drive Form, chụp màn hình xác nhận | 3 phút |
| 7 | Xoá bản plaintext | 1 phút |

> ⚠️ **Chỉ accept slot khi thẻ đã sẵn sàng.** Accept rồi mới phát hiện thẻ sai loại là mất slot.
> ⚠️ **Không upload trước khi claim** — form/test case chưa tồn tại.

---

## 1. Bản đồ trường — theo template thật

Cấu trúc lấy từ file mẫu thật (đã đọc bằng LibreOffice ngày 2026-12-08):
**1 sheet, cột A = nhãn, cột B = giá trị**. Ghi chú trong file: *"All information is Required"*.

> ✅ Đã đối chiếu với `Source - Debit Cards Form .xlsx` ngày 2026-12-08: cấu trúc **giống hệt**
> bản Credit, chỉ đổi chữ "Credit" → "Debit". Số hàng dưới đây đã xác nhận đúng.
> File mẫu lưu tại `C:\Users\DELL\Downloads\pi\Source_-_Debit_Cards_Form_.xlsx`.

### Personal Information

| Hàng | Nhãn trong file | Điền gì |
|------|-----------------|---------|
| 3 | First Name | Tên, không dấu |
| 4 | Last Name | Họ + đệm, không dấu |
| 5 | Address | Số nhà, đường |
| 6 | City | Quận/huyện hoặc thành phố |
| 7 | State/Province | Tỉnh/thành |
| 8 | Country | `Vietnam` |
| 9 | Zip Code or Postal Code | 6 số |
| 10 | Phone number (w/country code) | `+84...` |
| 11 | Email Address | Email uTest |

### Card Info

| Hàng | Nhãn trong file | Điền gì |
|------|-----------------|---------|
| 14 | Debit Card Company (examples - Visa, MasterCard, Amex, Maestro, ELO) | `Visa` |
| 15 | Card Issuing Bank (generally listed on the back of the card) | `VietinBank` |
| 16 | (Person) Full Name on the Card | Tên in trên thẻ |
| 17 | Card Number (If the last digit keeps rounding up, please add the dashes...) | 16 số, **thêm dấu `-`** |
| 18 | Expiration Date | `MM/YY` |
| 19 | CVV (Unique Card Code) | 3 số |
| 20 | Billing Address (if different from personal postal address above) | Địa chỉ sao kê, nếu khác |
| 21 | Phone Number Associated with the Debit Card (if different from personal phone above) | SĐT đăng ký thẻ |
| 23 | 3DS Security Passphrase (If enabled for online Purchases) | Mật khẩu 3DS nếu có — không có thì ghi `N/A` |

### Ảnh thẻ

| Hàng | Nhãn trong file | Yêu cầu |
|------|-----------------|---------|
| 24 | Card Pictures | Chụp mặt trước + mặt sau, dán vào ô |
| 25 | Image of the Front of the Debit Card | **Không được làm mờ số nào** |
| 26 | Image of the Back of the Debit Card | **Không được làm mờ số nào** |

> Hướng dẫn đầy đủ trong ô A25: *"Please take a photo of the Front and the Back of your Debit Card
> (Do not blur/block out any numbers). Paste into the appropriate cells. **If you are using a virtual
> card, please attach a screenshot that shows the card numbers**."*

> 🔴 **Bảo mật:** template yêu cầu ảnh thẻ **không che số**. Đây là yêu cầu của cycle, nhưng là
> dữ liệu cực nhạy cảm — **chỉ** đưa vào file rồi upload qua Drive Form của Applause.
> Không gửi qua chat, email, Zalo, Drive cá nhân, hay bất kỳ đâu khác.

> ⚠️ **Bẫy số thẻ bị làm tròn:** Excel tự đổi 16 số thành `4.xxxxxE+15`. Template đã cảnh báo —
> hãy **thêm dấu `-`** (dạng `4xxx-xxxx-xxxx-1338`) hoặc định dạng ô là **Text** trước khi gõ.
> Lưu xong **mở lại kiểm tra đủ 16 số**; mất số là bị reject.

> ⚠️ Điền **đúng chữ** như template yêu cầu (`Visa`, `Vietnam`, `VietinBank`) — sai chữ có thể bị
> reject dù thông tin đúng.

---

## 2. Quy trình mã hoá file

### Cách A — Tự động, 1 lệnh (nhanh nhất)

```powershell
cd F:\testing-resources\cycles\sourcing-meta-facebook-2026-12-r2
powershell -ExecutionPolicy Bypass -File .\encrypt-and-verify.ps1 `
    -InputFile "$env:USERPROFILE\Downloads\template-filled.xlsx"
```

Hỏi mật khẩu 2 lần (ẩn) → tạo `template-filled-encrypted.xlsx` → tự kiểm tra PASS/FAIL.
Dùng `-OutputFile "C:\duong\dan\khac.xlsx"` nếu muốn đặt tên/đường dẫn riêng.

### Cách B — LibreOffice thủ công

1. Mở file Excel mẫu đã điền bằng LibreOffice Calc
2. **File → Save As**
3. Chọn định dạng **Excel 2007–365 (.xlsx)**
4. Tick **"Save with password"** → nhập mật khẩu 2 lần
5. Save → đóng file → mở lại thử, phải hiện hộp thoại hỏi mật khẩu

### Cách C — Microsoft Excel (máy khác)

1. Mở file đã điền
2. **File → Info → Protect Workbook → Encrypt with Password**
3. Nhập mật khẩu → Save
4. Đóng → mở lại thử, phải hỏi mật khẩu

### Bắt buộc: kiểm tra trước khi upload

```powershell
powershell -ExecutionPolicy Bypass -File .\verify-encryption.ps1 -Path "C:\duong\dan\file.xlsx"
```

- **PASS** → file đã mã hoá, được upload
- **FAIL** → chưa mã hoá, làm lại bước trên

---

## 3. Email gửi passcode

Gửi tới địa chỉ ghi trong hướng dẫn cycle. **Không** đính kèm file. **Không** ghi số thẻ.

```
Subject: Payment Instrument Passcode - [HỌ TÊN] - [uTest ID]

Hi team,

Please find below the passcode for my encrypted payment instrument file
uploaded via the Drive Form.

uTest ID: [uTest ID]
uTest email: [email]
File name: [ten-file].xlsx
Passcode: [MAT KHAU]

The file has been uploaded through the Drive Form as instructed.
Please let me know if anything else is needed.

Best regards,
[Ho ten]
```

- [ ] Chỉ gửi **passcode**, không gửi số thẻ
- [ ] Đúng địa chỉ email trong hướng dẫn (không tự đoán)
- [ ] Lưu lại email trong mục **Sent** để làm bằng chứng

---

## 4. Checklist upload

- [ ] File đúng tên như hướng dẫn yêu cầu (nếu có quy định)
- [ ] Định dạng `.xlsx` hoặc `.xls`
- [ ] `verify-encryption.ps1` trả về **PASS**
- [ ] Mở Drive Form đúng link trong hướng dẫn
- [ ] Upload **file đã mã hoá** (không phải bản plaintext)
- [ ] Form xác nhận upload thành công → chụp màn hình
- [ ] Email passcode đã gửi → chụp màn hình
- [ ] Xoá bản plaintext khỏi máy + Thùng rác

---

## 5. Ghi lại sau khi nộp

| Mục | Giá trị |
|-----|---------|
| Ngày giờ accept slot | |
| Ngày giờ upload | |
| Tên file đã nộp | |
| Email nhận passcode | |
| Link Drive Form đã dùng | |
| Ảnh chụp bằng chứng | `evidence/` (không commit) |
| Trạng thái test case | ⬜ Chờ duyệt ⬜ Approved ⬜ Rejected |
| Ghi chú của TTL/TE | |

---

## 6. Sau khi Approved

- [ ] Lưu ngày approve, đặt nhắc **hàng tuần** check app ngân hàng
- [ ] Nạp ~200 USD (≈5 triệu VND) trước khi Tracking Cycle đầu tiên
- [ ] Accept **mọi** lời mời Tracking Cycle trong 12 tháng
- [ ] Cập nhật file PI nếu thẻ hết hạn / đổi thẻ
- [ ] Trả lời TTL trong **72 giờ** nếu được hỏi về thẻ

---

**Created:** 2026-12-08
**Liên quan:** `README.md` · `test-case.md` · `prep-checklist.md` · `verify-encryption.ps1`
