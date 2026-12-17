# Prep Checklist — Sourcing Meta/Facebook (Dec 2026 R2)

> Mục tiêu: khi slot mở, bạn chỉ cần **accept → điền → mã hoá → gửi → upload** trong 1 giờ.
> Mọi thứ dưới đây phải xong **trước** khi accept slot.

**Trạng thái môi trường máy (kiểm tra 2026-12-08):**

| Công cụ | Trạng thái | Ghi chú |
|---------|-----------|---------|
| LibreOffice | ✅ **25.2.5.2** — `C:\Program Files\LibreOffice` | Dùng để mã hoá file; kèm Python 3.10 + UNO |
| Microsoft Excel | ⚠️ Office 2021 có cài, nhưng **COM bị lỗi type library** | Không tự động hoá được; GUI vẫn mở được |
| Python hệ thống | ❌ Chỉ là stub Microsoft Store | Dùng Python đi kèm LibreOffice thay thế |
| PowerShell | ✅ 5.1 | Chạy `verify-encryption.ps1`, `encrypt-and-verify.ps1` |
| winget | ✅ Có | Không cần dùng nữa |

---

## A. Thẻ — kiểm tra hôm nay (8–9/12)

**Kiểm tra tự động** (định dạng số thẻ, Luhn, mạng thẻ, hạn dùng):

```powershell
cd F:\testing-resources\cycles\sourcing-meta-facebook-2026-12-r2
powershell -ExecutionPolicy Bypass -File .\check-card.ps1
```

Script hỏi số thẻ (ẩn, chỉ hiện 4 số cuối) và hạn thẻ, rồi báo PASS/WARN/FAIL.
Không lưu file, không gửi đi đâu.

- [ ] Thẻ là **VietinBank VISA DEBIT** (không phải thẻ nội địa Napas)
- [ ] Thẻ **còn hạn ít nhất 12 tháng** — PI bị giữ 1 năm, thẻ hết hạn giữa chừng phải làm lại
- [ ] Thẻ **đã kích hoạt** và dùng được bình thường
- [x] Thẻ **chưa từng nộp cho Meta/Facebook** (nộp trùng = invalidate) — xác nhận 2026-12-17: dự án Meta đầu tiên
- [ ] Tên trên thẻ khớp với thông tin bạn sẽ khai trong file
- [ ] Có app **VietinBank eBanking** đăng nhập được

### Kết quả kiểm tra thẻ — 2026-12-08 (app VietinBank)

| Thẻ | Đuôi | Loại | Kết luận |
|-----|------|------|----------|
| Epartner VPay 2 | `3586` | **Napas nội địa** (đầu `9704`) | ❌ **Không dùng được** — không phải thẻ quốc tế |
| Visa Debit Platinum VPay 2 | `1338` | **Visa Debit** | ✅ **Dùng thẻ này** |

- [x] Đã có thẻ **Visa Debit** đúng yêu cầu cycle
- [x] Thẻ ở trạng thái **Hoạt động**
- [ ] Kiểm tra **hạn thẻ** của thẻ `1338` — phải còn ≥ 12 tháng
- [ ] Bật **thanh toán trực tuyến + quốc tế** cho thẻ `1338`
- [ ] Kiểm tra **hạn mức** giao dịch online/ngày
- [ ] Nạp thêm tiền (xem bên dưới)

**Số dư hiện tại: 143,948 VND (~5.5 USD)** — cả hai thẻ dùng chung một tài khoản.

| Mục | Giá trị |
|-----|---------|
| Cần cho cycle | ~200 USD ≈ **5,260,000 VND** |
| Đang có | 143,948 VND |
| **Cần nạp thêm** | **~5,120,000 VND** |

> ⚠️ **"VPay" là scheme Visa hướng châu Âu** (V PAY). Thẻ này có logo Visa và BIN `402649`
> nhưng cần xác nhận với ngân hàng rằng nó **cho phép thanh toán online + quốc tế ngoài châu Âu**.
> Hỏi tổng đài **1900 558 868**: *"Thẻ Visa Debit Platinum của tôi có thanh toán online quốc tế
> được không, và đã bật chưa?"* — nếu bị chặn, phải mở thẻ Visa Debit chuẩn khác trước khi accept slot.

### Cách kiểm tra từng mục (tham khảo)

| Mục | Cách kiểm tra |
|-----|---------------|
| Visa hay Napas | Nhìn **logo trên mặt thẻ**: `VISA` = dùng được; `Napas` = thẻ nội địa, **không dùng được**. Số thẻ Visa bắt đầu bằng `4`, Napas bằng `9704` |
| Debit hay Credit | Mặt thẻ in chữ **`DEBIT`** (hoặc `GHI NỢ`). Không có chữ `CREDIT` |
| Đã kích hoạt | Mở app VietinBank → thẻ hiện trạng thái **Đang hoạt động**; nếu chưa chắc, gọi **1900 558 868** (đừng thử bằng giao dịch thật) |
| Còn hạn ≥ 12 tháng | In `MM/YY` trên mặt thẻ. Chạy `check-card.ps1` để tính số tháng còn lại |
| Thanh toán online | App → **Quản lý thẻ** → chọn thẻ → mục **Thanh toán trực tuyến** phải đang **Bật** |
| Thanh toán quốc tế | App → cùng màn hình → **Thanh toán quốc tế** phải **Bật**; nếu không thấy mục này, gọi **1900 558 868** |
| Hạn mức | App → chi tiết thẻ → **Hạn mức giao dịch**; cần ≥ 500.000 VND/ngày |
| Số dư | App → số dư khả dụng của tài khoản liên kết |
| Đã từng nộp Meta chưa | Tìm trong **email** từ khoá `fb_pi@applausemail.com` hoặc `Meta`/`Facebook`; xem lại danh sách cycle trong **uTest → My Cycles** |
| Số điện thoại OTP | App → **Cài đặt bảo mật** → số nhận OTP phải là số đang dùng |

### Bật thanh toán quốc tế + online

Meta charge là **giao dịch quốc tế, thanh toán online** — thẻ chưa bật sẽ fail.

- [ ] App VietinBank → **Quản lý thẻ** → chọn thẻ → bật **Thanh toán trực tuyến**
- [ ] Bật **Thanh toán quốc tế** (nếu có mục riêng)
- [ ] Kiểm tra **hạn mức giao dịch online/ngày** ≥ 500.000 VND (tốt nhất 5.000.000 VND)
- [ ] Đảm bảo số điện thoại nhận **OTP** đang hoạt động — giao dịch test có thể yêu cầu OTP
- [ ] Hỏi tổng đài nếu không chắc: **1900 558 868**

> ⚠️ Nếu thẻ của bạn là loại **không hỗ trợ thanh toán quốc tế**, phải mở thẻ Visa Debit mới
> trước khi accept slot — mở thẻ mất vài ngày làm việc.

---

## B. Công cụ tạo file mã hoá — ✅ ĐÃ SẴN SÀNG

LibreOffice 25.2.5.2 đã có trên máy. Quy trình đã được **test thật** ngày 2026-12-08:
`.xlsx` thường → mã hoá → `verify-encryption.ps1` báo **PASS** → mở lại bằng mật khẩu, dữ liệu nguyên vẹn.

**Cách nhanh nhất — 1 lệnh:**

```powershell
cd F:\testing-resources\cycles\sourcing-meta-facebook-2026-12-r2
powershell -ExecutionPolicy Bypass -File .\encrypt-and-verify.ps1 `
    -InputFile "$env:USERPROFILE\Downloads\template-filled.xlsx"
```

Script sẽ hỏi mật khẩu (ẩn, 2 lần), tạo `template-filled-encrypted.xlsx`, rồi tự chạy kiểm tra.

- [x] LibreOffice có sẵn — không cần cài thêm
- [x] Script mã hoá + script kiểm tra đã test end-to-end
- [ ] Chạy thử với **file Excel mẫu thật** của cycle (khi tải được template)
- [ ] Xác nhận file thật mở lại được bằng mật khẩu

> ⚠️ Đừng dựa vào Excel 2021 trên máy để tự động hoá — COM của nó đang lỗi
> (`TYPE_E_CANTLOADLIBRARY`). Mở bằng tay thì vẫn được, nhưng LibreOffice ổn định hơn.

### Chính sách mật khẩu

- [ ] Mật khẩu **≥ 12 ký tự**, có chữ hoa + số + ký tự đặc biệt
- [ ] **Không dùng lại** mật khẩu của bất kỳ tài khoản nào
- [ ] Lưu trong **password manager** (Bitwarden / 1Password / trình quản lý của trình duyệt)
- [ ] **Không** ghi mật khẩu vào file `.md` trong repo này

---

## C. Dữ liệu cần chuẩn bị (10–19/12)

- [ ] Đọc kỹ hướng dẫn + file đính kèm của cycle trên uTest
- [x] Tải **`Source - Debit Cards Form .xlsx`** — lưu tại `C:\Users\DELL\Downloads\pi\`
- [x] Xác nhận template: 1 sheet, cột A nhãn / cột B giá trị, 27 hàng, "All information is Required"
- [ ] Điền nháp **offline** (giấy hoặc file tạm không đồng bộ cloud) theo `submission-pack.md`
- [ ] Đối chiếu tên trường trong file thật với `submission-pack.md` mục 1 — sửa nếu template khác
- [ ] Biết rõ **email nhận passcode** và **link Drive Form** nằm ở đâu trong hướng dẫn
- [ ] Kiểm tra email uTest không bị vào spam (slot có thể mở bất ngờ)

> 💡 **Virtual card được TE chấp nhận** — nếu thẻ vật lý sắp hết hạn, có thể mở virtual Visa debit
> dùng nhiều lần (VietinBank hỗ trợ thẻ ảo trên app). Vẫn phải là **DEBIT - VISA - Vietnam**.

---

## D. Sẵn sàng nhận slot

### Tình trạng slot

| Ngày kiểm tra | Kết quả |
|---------------|---------|
| 2026-12-08 10:24 | ⛔ Available Slots: *"There are currently no available slots for you to claim"* (0 kết quả) |
| 2026-12-11 | ⛔ Vẫn 0 slot. Room 568415 có 3 thread (environment + 2 lỗi limit 250 claims) — xem `README.md` mục *Chat room 568415* |
| 2026-12-17 | 🟡 **Đã vào waitlist Task `T289112995`** (VN · Credit/Debit · Mastercard/Visa · OTP qua WhatsApp 09:00–19:30 · $12.90) — chờ slot mở, có **10 phút** để claim. Chi tiết: `README.md` mục *Waitlist — Task T289112995* |

> ⚠️ **Slot waitlist T289112995 yêu cầu OTP qua WhatsApp** (khác slot #568415 không có yêu cầu này):
> - [ ] Ký Consent Agreement HelloSign bằng đúng email uTest: `https://app.hellosign.com/s/Eq6oeY5R`
> - [ ] Điện thoại cài WhatsApp, online trong khung **09:00–19:30** khi có yêu cầu
> - [ ] Thẻ đã bật thanh toán quốc tế + online; số dư đủ cho giao dịch test (không chỉ ~5.5 USD)
> - [ ] Không chia sẻ số thẻ/CVV qua WhatsApp — chỉ đọc OTP cho giao dịch test đã được thông báo

**Cycle End: ~2026-12-20** — chỉ còn khoảng **9 ngày** (tính đến 2026-12-11). Nếu không có slot được mở, cycle kết thúc
mà không nhận được gì → **phải theo dõi thường xuyên**.

### Quy trình theo dõi slot (2 lần/ngày)

- [ ] Sáng: mở `platform.utest.com/testcycles/568415/slots`
- [ ] Tối: mở lại lần nữa
- [ ] Mở rộng mục **Claimed Slots** mỗi lần — nếu đã lỡ claim thì đồng hồ 1 giờ đang chạy
- [ ] Mở rộng mục **Unclaimed Slots** — xem có slot nào chưa claim không
- [ ] Khi thấy slot: đọc kỹ **Slot Details** (đúng `Vietnam - DEBIT - VISA - VIETINBANK`?) rồi mới claim

### Vì sao không thấy slot

| Nguyên nhân | Cách phân biệt | Xử lý |
|-------------|----------------|-------|
| **Đang xem sai cycle** (Round II thay vì Round III) | Tên cycle trên trang **không** ghi `Round III` | Mở đúng cycle: **Projects → Test Cycles** → chọn cycle có `Round III` |
| Slot chưa được mở | Không có slot nào ở cả 3 mục | Chờ, check 2 lần/ngày |
| Slot mở nhưng đã bị claim hết | Thấy slot ở **Unclaimed** nhưng bấm không được, hoặc 0 kết quả | Check lại sớm hơn, bật thông báo |
| **Profile không khớp environment** | uTest nhắc *"be sure that your tester profile is up to date"* | Cập nhật **Tester Profile → Environments** cho đúng `Vietnam - DEBIT - VISA - VIETINBANK` |
| **Profile chưa có Payment Instrument đã verify** | **Tester Profile → Payment Instruments** trống hoặc chưa `Verified` | Thêm PI `VietinBank / Vietnam / DEBIT / VISA` và chờ verify |
| **Chưa accept Test Cycle Agreement / chưa tick Confirm Special Requirements** | Trang cycle hiện nút yêu cầu đồng ý | Đọc và accept, tick xác nhận |
| **Round này không có slot cho thị trường VN** | Vẫn 0 slot dù profile đúng, đã accept | Hỏi TE qua chat (mẫu tin bên dưới) |
| Tài khoản chưa đủ điều kiện | Không có mục nào hiện slot | Liên hệ TE qua chat |

### Tin nhắn hỏi TE (copy-paste)

```
Hi [TE name],

Thanks for the Round III announcement. My profile environment is
Vietnam - DEBIT - VISA - VietinBank, but the Slots tab shows
"There are currently no available slots for you to claim" (0 results).

Could you confirm:
1. Does Round III include a slot for Vietnam - DEBIT - VISA - VietinBank?
2. Is there anything I need to update in my tester profile to see it?

Thanks,
[Your name] - uTest ID [ID]
```

> ⚠️ Đây là cycle **Exploratory With Test Cases** — slot được cấp theo **environment trong profile**.
> Nếu profile ghi thẻ `Credit` hoặc mạng `Mastercard`, bạn sẽ **không bao giờ** thấy slot của
> `DEBIT - VISA - VIETINBANK`.

- [ ] Bật thông báo **email + app uTest** để không bỏ lỡ slot
- [ ] Chọn được **1 giờ rảnh liên tục**, không họp, không mất mạng
- [ ] Máy sạc pin / có điện, mạng ổn định
- [ ] Đã **đăng nhập sẵn** uTest trên trình duyệt

---

## E. Sau khi submit — lưu bằng chứng

- [ ] Ảnh chụp màn hình **upload thành công** trên Drive Form
- [ ] Ảnh chụp / lưu **email đã gửi passcode** (giữ trong Sent)
- [ ] Ghi lại **tên file + ngày giờ submit** vào `submission-pack.md`
- [ ] **Xoá bản plaintext** (chưa mã hoá) khỏi máy và Thùng rác
- [ ] Xoá file Excel mẫu đã điền nếu còn lưu ở Downloads

---

## F. Timeline

| Ngày | Việc | Trạng thái |
|------|------|-----------|
| 8–9/12 | Kiểm tra thẻ, bật thanh toán quốc tế, cài LibreOffice, test mã hoá | ⬜ |
| 10–19/12 | Tải template, điền nháp, theo dõi slot | ⬜ |
| Khi slot mở | Accept → nộp trong **1 giờ** | ⬜ |
| 20/12 | Nạp **~200 USD (≈5 triệu VND)** vào thẻ | ⬜ |
| Hàng tuần | Check app ngân hàng, accept Tracking Cycle | ⬜ |

---

## G. Rủi ro & cách xử lý

| Rủi ro | Dấu hiệu | Xử lý |
|--------|----------|-------|
| Slot mở bất ngờ, không kịp | Email uTest đến muộn | Bật thông báo, template điền nháp sẵn |
| Quá 1 giờ bị unclaim | Đồng hồ chạy | Làm liền mạch, không nghỉ giữa |
| File upload chưa mã hoá | `verify-encryption.ps1` báo FAIL | Mã hoá lại, chạy lại script |
| Thẻ không hỗ trợ quốc tế | Giao dịch test fail sau này | Mở thẻ Visa Debit mới **trước** khi accept |
| Thẻ hết hạn trong 1 năm | In trên mặt thẻ | Yêu cầu ngân hàng phát hành lại sớm |
| Nộp trùng thẻ cũ | Đã từng gửi Meta | Dùng thẻ khác, không dùng lại |

---

**Created:** 2026-12-08
**Liên quan:** `README.md` · `test-case.md` · `submission-pack.md`
