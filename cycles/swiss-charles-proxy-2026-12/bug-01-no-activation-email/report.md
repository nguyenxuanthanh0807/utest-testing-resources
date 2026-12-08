# Bug Report — DRAFT (DO NOT SUBMIT YET)

> ⚠️ **Trạng thái: DRAFT.** Chưa được submit.
> Cần xác nhận **scope với TTL** và **repro 3/3** trước khi gửi.
> Bug xảy ra trên `miles-and-more.com` (flow redirect từ `swiss.com`) — cycle ghi
> "Partner and External websites are OOS", nhưng focus area có "Miles & More integration".
> **Bắt buộc hỏi TTL trong cycle chat trước.**

> **TTL guidance (2026-12-09):** Không report lỗi chỉ xảy ra với Charles.
> Phải **re-test flow này WITHOUT Charles/proxy** trên kết nối bình thường.
> Chỉ submit nếu activation email vẫn không đến với user thường.
> Nếu tắt Charles mà mail đến bình thường → **đóng draft, không report**.

## Issue Title

```
iPhone 15 - Register - No activation email
```
_(42 ký tự — đã kiểm tra ≤ 50)_

Phương án khác nếu mail đến muộn / link hết hạn:
```
iPhone 15 - Register - Activation email delayed     (47)
iPhone 15 - Register - Activation link expired      (46)
```

## Form Fields

| Field | Value |
|-------|-------|
| **Issue Title** | `iPhone 15 - Register - No activation email` |
| **Type** | Functional |
| **Frequency** | Every Time (chỉ khi repro 3/3) |
| **Priority** | High (block tạo tài khoản) |
| **Source** | Structured (chạy case Account Creation) |
| **My Environments** | Apple iPhone 15 - iOS 26.5, MobiFone - Safari |

## Body

```
Environment: Apple iPhone 15 - iOS 26.5 - Safari - MobiFone
Website: https://www.swiss.com/de/en/homepage (registration redirects to
miles-and-more.com)
Site language: English

Steps to Reproduce:
1. Open https://www.swiss.com/de/en/homepage in Safari.
2. Open the login/registration flow. The site redirects to the Miles & More
   registration page.
3. Enter a valid personal email address and complete the registration form.
4. Submit the form. The "Please check your inbox" confirmation page appears
   and states that the activation link is valid for 15 minutes.
5. Check the email Inbox, Spam/Junk, All Mail, Promotions and Updates folders
   for more than 15 minutes. Search for "Miles & More" and "SWISS".
6. If available, use "Resend" and wait again.

Expected Result:
The activation email arrives within a few minutes and the activation link
works within the 15-minute validity window, allowing the account to be
verified.

Actual Result:
No activation email arrives in any email folder after more than 15 minutes.
The confirmation page displays the correct email address and the 15-minute
validity message, but the account cannot be activated. [Sửa theo thực tế:
login bị chặn "unverified" hay vẫn login được?]

Reproducibility: Reproduced [X]/3 attempts with [Gmail/Outlook].

Attachments:
- Screenshot (.png) - confirmation page, email address blurred
- Screenshot (.png) - email search showing no message from Miles & More/SWISS,
  unrelated emails cropped or blurred
- Screen recording (.mp4) - registration + inbox refresh, no email, PII blurred
- Charles Proxy session (.chls) - decrypted, contains www.swiss.com and
  www.miles-and-more.com traffic, email/name redacted
```

## Scope Check — Bắt buộc hỏi TTL

Gửi câu hỏi trong cycle chat:

```
Hi TTL, the SWISS login/registration flow redirects to miles-and-more.com.
Is the Miles & More registration page in scope for this cycle, or should I
only report issues on swiss.com? I found a registration issue on the Miles &
More page reached from swiss.com.
```

- [ ] TTL trả lời **in scope** → tiếp tục
- [ ] TTL trả lời **out of scope** → **không submit**, tìm bug khác trên swiss.com

## Verification Checklist (làm trước khi submit)

- [ ] **Mở Safari thật** trên iPhone 15, không dùng in-app browser của uTest
- [ ] Check **All Mail / Promotions / Updates**, search "Miles & More" và "SWISS"
- [ ] Thử **Resend** (nếu có)
- [ ] Thử thêm **1 email provider khác** (Outlook) để loại trừ Gmail filter
- [ ] Reproduce **3/3** (nếu chỉ 1–2 lần → **không report**)
- [ ] Thử login tài khoản vừa tạo: báo **unverified** hay login được?
- [ ] Search tab **Issues** xem đã có bug tương tự → nếu có, **+1 Confirm**
- [ ] Charles log có request đăng ký + response; có cả `swiss.com` và `miles-and-more.com`
- [ ] Đã redact email/tên/SĐT trong `.chls`

## Evidence — Lưu ý PII

- ❌ **Không dùng** ảnh Spam folder hiện tại: lộ email cá nhân và nhiều mail riêng tư
  (HELIOS, Vietcap, Be My Eyes…).
- ✅ Chụp lại màn hình **Gmail search** `from:(miles-and-more.com OR swiss.com)`
  hiển thị "No results", hoặc search "SWISS" không có kết quả.
- ✅ Blur địa chỉ email trên trang confirmation.
- ✅ Video: blur email + mọi mail cá nhân khác trong inbox.
- ✅ Charles log: redact email/tên/SĐT, giữ nguyên cấu trúc file.

## Pre-submit Checklist

- [ ] Đã có TTL xác nhận scope
- [ ] Title ≤ 50 ký tự
- [ ] Frequency khớp repro thật (Every Time = 3/3)
- [ ] Priority High phù hợp (block tạo tài khoản)
- [ ] My Environments chỉ chọn `iPhone 15 - Safari`
- [ ] Đủ 3 file, đúng định dạng
- [ ] PII đã blur/redact ở cả 3 file
- [ ] Không lộ "tester"/"test"/"qa"
- [ ] Không phải field validation / accessibility / usability / security
- [ ] Chưa vượt 3 bug trong cycle
- [ ] Lỗi **user thường nhìn thấy** (không phải lỗi chỉ có trong log)

---

**Status:** Draft — scope check pending
**Created:** 2026-12-07
**Cycle:** Charles Proxy Testing — SWISS (uTest Academy 4/6)
**Related:** `../test-case-02-account.md`
