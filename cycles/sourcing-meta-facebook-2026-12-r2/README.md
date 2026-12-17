# Sourcing — Meta/Facebook — Multiple Countries — Dec 2026 — Round II

## Overview

| Field | Value |
|-------|-------|
| **Cycle Name** | Sourcing - Meta/Facebook - Multiple Countries - Dec 2026 - Round II |
| **Program** | uTest eCommerce — Passive Testing (payment instrument sourcing) |
| **Type** | Sourcing cycle (data submission, **no bug reporting**) |
| **Date** | December 2026 |
| **My Specified Environment** | Vietnam — DEBIT — VISA — VIETINBANK |
| **Additional Environments (profile)** | Vietinbank (Vietnam) — Checking — VND · Apple Pay · Payoneer · MoMo · ShopeePay · VNPAY · ZaloPay |
| **Base Payout** | VND 336,200.36 |
| **TTL** | Neeraj Bala (IN) |
| **Submission** | Password-protected `.XLSX` uploaded via Drive Form + passcode sent by email |

> ⚠️ **If you have already provided a card for Meta/Facebook testing, do NOT upload the same card again.**
> Duplicate cards invalidate the test case.

## Announcement — TE Fabio Torres (2026-12-08 09:43)

> ⚠️ Thông báo ghi **Round III**, nhưng tiêu đề cycle là **Round II** và cycle bắt đầu đúng
> **2026-12-08 09:43** — trùng giờ gửi thông báo. Kết luận: đây **cùng một cycle**, chữ
> "Round III" trong thông báo là lỗi copy-paste của TE. Không cần tìm cycle khác.

**Yêu cầu chính thức từ TE:**

1. **Claim slot sớm nhất có thể** — nộp trong **1 giờ**, quá hạn bị auto-unclaim
2. **PI phải khớp 100% mô tả slot** — ví dụ slot `USA - MasterCard - Credit Card` thì phải là
   thẻ MasterCard **credit** phát hành tại **Mỹ** và **billing address ở Mỹ**. Lệch → slot bị unclaim
3. **Bật thanh toán online + quốc tế** cho thẻ (Meta dùng thẻ để test sản phẩm toàn cầu)
4. **Virtual card được chấp nhận** — miễn là dùng được **nhiều lần, nhiều giao dịch**

**Template cần dùng cho environment của bạn** (`Vietnam - DEBIT - VISA - VIETINBANK`):

| File | Dùng? |
|------|-------|
| `Source - Debit Cards Form .xlsx` | ✅ **Đúng file này** |
| `Source - Credit Cards Form.xlsx` | ❌ Sai loại thẻ |
| Các file GCash / BLIK / Fawry / MoMo / OVO / PayPal / PayTM / PIX / PromptPay / ShopPay / UPI / Venmo | ❌ Sai phương thức |

> Danh sách đính kèm có **mỗi file xuất hiện 2 lần** (một bản có `_`, một bản có khoảng trắng) —
> nội dung như nhau, chỉ cần tải 1 bản.

## What This Cycle Is

Meta/Facebook needs **real, live payment instruments** (credit card, debit card, bank account, eWallet)
to test purchases in production or pre-production systems. This sourcing cycle collects the payment
instrument details securely. Later, when a matching request arrives, you are invited to a
**Tracking cycle** to monitor transactions on that instrument.

All purchases are cancelled, refunded, or reimbursed.

## In Scope

1. Confirm you hold the required card — **Vietnam DEBIT VISA issued by VietinBank**.
2. Complete the payment instrument Excel file and submit it (this is the whole test case).
3. Keep the instrument available for **one year** of passive testing requests.

## Out of Scope

- ❌ **No issues are to be reported on this project** — there is nothing to test, only data to submit.
- ❌ No purchases, no orders, no added payment methods anywhere.
- ❌ No field validation, accessibility, usability, or security issues.

## Test Case Instructions

| Step | Detail |
|------|--------|
| 1 | Confirm you have the card required (see Slot Details / specified environment). |
| 2 | Accepting the slot **automatically claims** the test case. |
| 3 | **Complete within 1 hour** — otherwise the slot is auto-unclaimed. |
| 4 | Fill the provided Excel template with the payment instrument details. |
| 5 | **Encrypt** the file with a password and save as `.XLSX` (or `.XLS`). |
| 6 | Send the **file passcode via email** as instructed. |
| 7 | Upload the **encrypted file via the Drive Form** as instructed. |
| 8 | Wait for review — the test case is Approved once the instrument is verified. |

> Excel is required (Microsoft Office Excel, Numbers, Libre Office, or Open Office all work) —
> the file must be password-encrypted and in `.XLSX` / `.XLS` format.

## Tester Commitments (1-year retention)

- ✅ Accept **every** Tracking Cycle invitation during the year — otherwise there is no way to report
  transactions and refunds happening on the instrument.
- ✅ Keep the payment instrument file up to date if the card expires, is exchanged, etc.
- ✅ Help troubleshoot instrument issues, generally **within 72 hours** of TTL contact.
- ✅ Check the account **weekly** and report everything.
- ✅ Maintain roughly **USD 200 equivalent** of available credit to cover requests.

### FAQ — Funding the Card

| Question | Answer |
|----------|--------|
| Must the card hold money when submitting the Excel file? | **No** — only a valid, matching VietinBank DEBIT VISA is required at submission |
| Must it hold money during a Tracking Cycle? | **Yes** — keep ~USD 200 (≈ VND 5,000,000) of available credit |
| Transaction size | Typically USD 1–10; occasionally larger or with unusual requirements |
| Is the money lost? | **No** — refunded by Meta within 7 days after the charge posts, or reimbursed via uTest Bonus |

> ⚠️ **Debit card:** funds are deducted straight from the account, so a zero-balance card
> will cause transactions to fail. Do not use a card holding your living expenses — funds
> are held for several days before the refund arrives.

### Expected Tracking Cycle Parameters

| Item | Typical value |
|------|---------------|
| Length | 1 to 3 months |
| Transactions | 1 to 10 over the life of the request |
| Amount per transaction | USD 1 to 10 equivalent |
| Refund timing | Within 7 days after the charge posts (otherwise reimbursed via uTest Bonus) |

## Do NOT

- ❌ Re-upload a card already provided for Meta/Facebook testing
- ❌ Miss the 1-hour slot window
- ❌ Submit an unencrypted or non-Excel file
- ❌ Report bugs — this cycle has no bug payouts
- ❌ Share the file passcode anywhere except the instructed email
- ❌ Commit the completed Excel file or any card data to git

## Do

- ✅ Verify the card is a **VietinBank Vietnam DEBIT VISA**
- ✅ Encrypt the `.XLSX` with a strong password
- ✅ Email the passcode separately from the Drive Form upload
- ✅ Keep the instrument alive and updated for the full year
- ✅ Respond to TTL within 48 hours

## Payouts

| Item | Amount |
|------|--------|
| Test case (base) | **VND 336,200.36** |

Bug payouts are listed in the cycle brief but are **not applicable** — no issues are to be reported.

## Contacts

| Role | Name | Contact |
|------|------|---------|
| TTL | Neeraj Bala (IN) | — |
| TE | Fabio Torres (BR) | ftorres@applausemail.com |
| TE | Jason Wang (TH) | jwang2@applausemail.com |
| TE | Jesús Aliendres (VE) | jaliendres@applausemail.com |
| TE | José Ribeiro (BR) | jribeiro@applausemail.com |
| TSM | Elrond Hutson | ehutson@applausemail.com |

**Removal / update / cancellation:** email `fb_pi@applausemail.com` with the subject
**"Removal"**, **"Cancellation"**, or **"Need to Update"** and include your first name,
last name, uTest ID, and uTest email address in the body.

## Workspace Files

| File | Purpose |
|------|---------|
| `prep-checklist.md` | Việc cần chuẩn bị trước khi accept slot (thẻ, công cụ, timeline, rủi ro) |
| `check-card.ps1` | Kiểm tra thẻ: độ dài, Luhn, mạng thẻ (Visa/Napas), hạn dùng còn ≥ 12 tháng |
| `submission-pack.md` | Bản đồ trường dữ liệu, quy trình mã hoá, email mẫu, checklist upload |
| `encrypt-and-verify.ps1` | **Một lệnh**: mã hoá file `.xlsx` bằng mật khẩu + tự kiểm tra |
| `encrypt-xlsx.py` | Engine mã hoá qua LibreOffice UNO (gọi bởi script trên) |
| `verify-encryption.ps1` | Kiểm tra file `.xlsx` đã mã hoá thật chưa — chạy trước khi upload |
| `test-case.md` | Submission checklist for the encrypted Excel file |
| `README.md` | This overview |

## Status

| Item | Status |
|------|--------|
| Workspace | ✅ Created |
| Cycle trên uTest | ✅ **Đúng cycle**: `#568415` — *"Sourcing - Meta/Facebook - Multiple Countries - Dec 2026 - Round II / Test Cycle"* |
| Thời gian cycle | 2026-12-08 09:43 → **2026-12-20 09:00** (còn ~9 ngày tính đến 2026-12-11) |
| Claimed Slots | ✅ Trống — *"You have no slots claimed right now"* (không có đồng hồ nào đang chạy) |
| Slot availability | ⛔ **0 slot khả dụng** — kiểm tra 2026-12-08 10:49, re-check 2026-12-11 vẫn 0 |
| Chat room 568415 | 💬 3 thread đang mở — xem mục *Chat room — trạng thái thread* |
| Tin hỏi TE về slot | 🟡 Đã soạn 2026-12-11 — chờ gửi vào room 568415 |
| Prep checklist | ✅ Prepared (`prep-checklist.md`) |
| Submission pack | ✅ Prepared (`submission-pack.md`) |
| Encryption verifier | ✅ Ready (`verify-encryption.ps1`, tested) |
| One-command encrypt | ✅ Ready (`encrypt-and-verify.ps1` + `encrypt-xlsx.py`, tested end-to-end) |
| Encrypted-file tool | ✅ LibreOffice 25.2.5.2 (already installed) |
| Card confirmed (VietinBank DEBIT VISA) | ✅ **Visa Debit Platinum** (đuôi `1338`) — thẻ Napas `3586` bị loại |
| Card balance | ⚠️ 143,948 VND (~5.5 USD) — **cần nạp thêm ~5.12 triệu VND** |
| Excel template filled | ⬜ Template đã tải (`Source - Debit Cards Form .xlsx`), chưa điền |
| File encrypted (`.XLSX`) | ✅ Quy trình đã test thành công trên chính template thật |
| Passcode emailed | ⬜ |
| File uploaded via Drive Form | ⬜ |
| Test case approved | ⬜ |
| **Cycle Status** | **Preparing** |
| **Waitlist slot** | 🟡 **Task T289112995** — *"Joining Slot Waitlist for 1 Test Case"* (2026-12-17). Chờ slot mở, có 10 phút để claim |
| **Consent Agreement (HelloSign)** | ⬜ Chưa ký — `https://app.hellosign.com/s/Eq6oeY5R` (*MetaPassivePI - Consent*, Dropbox Sign) — ký bằng đúng email uTest |

## Waitlist — Task T289112995 (2026-12-17)

Thông báo mời **vào waitlist** cho 1 test case của cycle Meta Passive PI Sourcing (chưa phải slot chính thức).

| Field | Giá trị |
|-------|---------|
| **Task ID** | `T289112995` |
| **Region of Issuance & Billing Address** | Vietnam |
| **PI Type** | Credit Card **hoặc** Debit Card (trừ virtual card do Citi Bank phát hành) |
| **PI Name** | Mastercard **hoặc** Visa |
| **Virtual card** | ✅ Được chấp nhận |
| **Điều kiện thẻ** | Đã bật thanh toán **quốc tế + online** |
| **Yêu cầu mới** | Sẵn sàng vào **nhóm WhatsApp** xác nhận **OTP** với khách hàng, trong khung **09:00–19:30 giờ VN** |
| **Payout** | **$12.90** |
| **Estimated Effort** | 1 giờ |
| **Cơ chế waitlist** | Được thông báo đầu tiên khi slot mở → có **10 phút** để claim trước khi mở cho người khác |
| **Consent Agreement** | Bắt buộc ký *"Consent Agreement and Data Protection Acknowledgment"* cho **mỗi slot claim** — link HelloSign: `https://app.hellosign.com/s/Eq6oeY5R` (đã kiểm tra: trang Dropbox Sign hợp lệ, tên tài liệu *MetaPassivePI - Consent*). Dùng **đúng email uTest** khi ký |

**Đối chiếu với thẻ hiện có — ✅ KHỚP:**

| Yêu cầu slot | Thẻ VietinBank `1338` của mình | Kết luận |
|--------------|-------------------------------|----------|
| Region: Vietnam | Phát hành tại VN, billing VN | ✅ |
| Credit **hoặc** Debit | **Debit** (Visa Debit Platinum) | ✅ |
| Mastercard **hoặc** Visa | **Visa** | ✅ |
| Không phải virtual card Citi | Thẻ vật lý VietinBank | ✅ |
| Quốc tế + online | Cần tự xác nhận đã bật trong app | ⚠️ Kiểm tra lại |
| Chưa từng nộp Meta | Chưa upload file nào ở cycle này | ✅ (nhưng nếu đã nộp ở cycle Meta khác thì **không dùng lại**) |

**Việc cần làm trước khi slot mở:**

- [ ] Ký Consent Agreement bằng đúng email uTest (mỗi slot claim phải ký)
- [ ] Xác nhận thẻ `1338` đã bật **thanh toán trực tuyến + quốc tế**
- [ ] Xác nhận số điện thoại nhận **OTP** đang hoạt động (vì slot này cần đọc OTP qua WhatsApp)
- [ ] Chuẩn bị tinh thần trực WhatsApp trong **09:00–19:30** khi có yêu cầu
- [ ] Cân nhắc nạp tiền vào thẻ — slot có OTP giao dịch trực tiếp, số dư ~5.5 USD hiện tại **có thể không đủ** (khuyến nghị ~5 triệu VND)
- [ ] Bật thông báo email + app uTest; slot mở là phải claim trong **10 phút**
- [ ] Khi slot mở: đọc kỹ Slot Details + template đính kèm của cycle mới (Task T289112995 có thể thuộc cycle khác #568415) trước khi claim

> ⚠️ **An toàn khi vào nhóm WhatsApp OTP:**
> - Chỉ xác nhận OTP cho **giao dịch test do khách hàng/Meta khởi tạo đúng kịch bản** đã thông báo trước.
> - Không gửi số thẻ đầy đủ, CVV, ngày hết hạn hay mật khẩu lên WhatsApp — chỉ đọc OTP khi được yêu cầu.
> - Không xác nhận OTP cho giao dịch lạ, số tiền lớn bất thường hoặc ngoài khung giờ 09:00–19:30.
> - Xác minh người mời nhóm là TE/Meta rep chính thức (email `@applausemail.com` / thông báo trên uTest).

## Chat room 568415 — trạng thái thread (2026-12-11)

Room: **Questions** · Test Cycle ID `568415` · Thread `testcycle_568415_questions`

| # | Tester | Nội dung | Trạng thái |
|---|--------|----------|------------|
| 1 | Christina Savvidou | Hỏi có được tự chọn environment không (Revolut bắt buộc, PI khai Eurobank Cyprus) | ✅ TE **Fabio Torres** trả lời: được chọn **tổ hợp environment bất kỳ** cho cycle của họ; project khác có thể khác rule; câu hỏi về tracking cycle thì gửi email |
| 2 | Oleksandr Lukashchuk | Lỗi khi claim slot OTP/2FA: *"Failure: Test cycle has 251 test case claims out of the allowed 250"* — xin tăng limit để nộp 5 report | 🟡 Chưa có trả lời |
| 3 | Stavros Tsakiridis | Cùng lỗi giới hạn slot, muốn claim 6 slot | 🟡 Chưa có trả lời |

**Áp dụng cho mình:** #2/#3 là lỗi **giới hạn test case claims** của cycle (251/250), khác với
tình trạng "0 slot khả dụng" của mình (slot chưa được mở hoặc chưa cấp cho environment VN).
Chưa gặp đúng lỗi đó thì **không reply "+1"** — chỉ làm loãng thread.

### Tin đã soạn — hỏi TE về slot (chưa gửi)

```
Hi Fabio, hi Neeraj,

I'd like to check on slot availability for this cycle. My specified
environment is Vietnam - DEBIT - VISA - VietinBank, my tester profile is up
to date with that instrument, and I currently have no slots claimed.

The Slots tab still shows "There are currently no available slots for you to
claim" (0 results). Since the cycle ends on 20 Dec, could you confirm:

1. Will a slot for Vietnam - DEBIT - VISA - VietinBank be opened in this round?
2. Is there anything in my profile or PI verification I should fix so the slot
   becomes visible to me?

Thanks,
Thành Xuân
```

**Kiểm tra trước khi gửi:**

- [ ] Tester Profile → Payment Instruments: `VietinBank / Vietnam / DEBIT / VISA` = **Verified**
- [ ] Tester Profile → Environments: đúng `Vietnam - DEBIT - VISA - VietinBank`
- [ ] Cycle 568415: đã accept Test Cycle Agreement / tick Confirm Special Requirements
- [ ] Không nêu số thẻ, số dư hay chi tiết ngân hàng trong chat công khai

## Timeline

| Date | Activity |
|------|----------|
| 2026-12-08 | Workspace created, checklist prepared |
| 2026-12-08 10:49 | Xác nhận đúng cycle `#568415` (Round II). Claimed Slots trống, 0 slot khả dụng. Cycle end **2026-12-20 09:00** |
| 2026-12-08 → 2026-12-20 | Theo dõi slot 2 lần/ngày; cập nhật tester profile nếu cần |
| 2026-12-11 | Re-check slot: vẫn 0 khả dụng. Đọc room 568415 (3 thread: environment, 2× lỗi limit 250 claims). Soạn tin hỏi TE về slot — chờ gửi |
| 2026-12-17 | Nhận thông báo **waitlist** Task `T289112995` (VN · Credit/Debit · Mastercard/Visa · OTP qua WhatsApp 09:00–19:30 · $12.90). Cần ký Consent HelloSign + sẵn sàng claim trong 10 phút |
| TBD | Accept slot + claim test case (1-hour window) |
| TBD | Fill, encrypt, email passcode, upload file |
| TBD | Test case approved |
| TBD | Accept Tracking Cycle invitations over the next 12 months |

## Security Notes

- The completed Excel file contains **full card data** — treat it as PII.
- Keep it **out of git**: `cycles/**/*.xlsx` and `cycles/**/*.xls` are git-ignored.
- Never paste card numbers, CVV, or the file passcode into chat, tickets, or commits.
- Store the encrypted file only where instructed (Drive Form) and delete local copies once approved.

---

**Created:** 2026-12-08
**Last Updated:** 2026-12-17
