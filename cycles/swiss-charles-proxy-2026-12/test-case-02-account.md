# Test Case 02 — SWISS Account Creation, Login/Logout & Password Reset

> Case này dùng để **chạy thực tế** và tìm bug ở focus area *Account Creation & Profile*.
> Cột **Actual Result** / **Status** chỉ điền sau khi thực thi — không điền trước.

## Test Case Details

| Field | Value |
|-------|-------|
| **Test Case Title** | SWISS.com — Account creation, login/logout and password reset |
| **Test URL** | https://www.swiss.com/de/en/homepage |
| **Environment** | Windows 11 Home — Chrome (primary) · Apple iPhone 15 — iOS 26.5, MobiFone — Safari (secondary) |
| **Site language** | English |
| **Preconditions** | Cache + cookies cleared · ad-blockers disabled · currently signed out · access to a personal email inbox · Charles Proxy running (SSL `*` / `443`, recording ON) |
| **Test data** | A personal email you control (no "test"/"tester" in the address) · strong password · normal display name (e.g. `Alex Meyer`) · fictional address/phone |
| **Estimated time** | 25–35 minutes |

> ⚠️ Use the site like a real user. Do **not** put "tester", "test" or "qa" in the name, email or comments.

## Pre-Execution Checklist

- [ ] Charles recording ON, SSL proxying `*` / `443`
- [ ] Broom icon clicked to clear the old session
- [ ] Screen recording started (microphone OFF)
- [ ] Browser cache/cookies cleared; ad-blocker disabled
- [ ] Signed out of any existing SWISS account
- [ ] Personal email inbox open in another tab/window
- [ ] No payment method will be added at any point

## Test Steps

### Part A — Account creation

| # | Action Performed | Expected Result | Actual Result | Status |
|---|------------------|-----------------|---------------|--------|
| 1 | Open https://www.swiss.com/de/en/homepage and locate the **Login / Register** entry point | The login/register entry is visible and clickable; the page loads without error | | ⬜ |
| 2 | Open the registration form and enter the personal email, a strong password and the display name | The form accepts valid data; password requirements are shown clearly; no field is silently cleared | | ⬜ |
| 3 | Accept the required terms/privacy consent and submit the registration | A confirmation message is shown; the account is created; a verification email is sent (if verification is required) | | ⬜ |
| 4 | Open the personal inbox and click the verification link in the SWISS email | The link opens the correct SWISS page; the account is verified; a clear success message is shown | | ⬜ |
| 5 | Return to the site and log in with the new credentials | Login succeeds; the account/profile page or logged-in header is shown | | ⬜ |

### Part B — Session, logout and profile

| # | Action Performed | Expected Result | Actual Result | Status |
|---|------------------|-----------------|---------------|--------|
| 6 | Reload the page, close the tab, reopen the site | The session is restored correctly, or a clean login is offered; no broken/blank state | | ⬜ |
| 7 | Log out from the account menu | The user is logged out; the header shows the signed-out state; protected pages require login again | | ⬜ |
| 8 | Open a protected page directly after logout (e.g. profile) | Access is denied or redirected to login; no personal data is shown | | ⬜ |
| 9 | Log in again and update profile details (name, contact, address) | Changes are accepted and saved; a confirmation is shown | | ⬜ |
| 10 | Reload the page and reopen the profile | The updated details persist; no field reverts to the old value | | ⬜ |
| 11 | Update travel preferences (meal, seat, language, etc.) and save | Preferences are saved and displayed correctly after reload | | ⬜ |
| 12 | Check the Miles & More / Travel ID area (if available) | The status/number displays correctly; no error, duplicate account or broken link | | ⬜ |

### Part C — Forgot password / reset

| # | Action Performed | Expected Result | Actual Result | Status |
|---|------------------|-----------------|---------------|--------|
| 13 | Log out, open **Forgot password**, enter the registered email and submit | A confirmation is shown; a reset email is sent; no account existence is leaked beyond the standard message | | ⬜ |
| 14 | Open the reset email and click the reset link | The link opens the reset-password page for the correct account; the link is not expired | | ⬜ |
| 15 | Set a new password and submit | The password is accepted; a clear success message is shown | | ⬜ |
| 16 | Log in with the **new** password | Login succeeds with the new password | | ⬜ |
| 17 | Log out and try the **old** password | Login is rejected with a clear error; no crash | | ⬜ |
| 18 | Try the reset link a second time | The link is rejected as used/expired with a clear message; no password change occurs | | ⬜ |

## Execution Summary

| Field | Value |
|-------|-------|
| **Overall Result** | ⬜ Passed ⬜ Failed |
| **Failed step(s)** | |
| **Bug ID(s)** | |
| **Time spent** | |
| **Environment used** | Windows 11 Home — Chrome |
| **Charles session file** | `swiss-account-<date>.chls` |

## Charles Log Requirement

- [ ] SSL proxying Host `*` / Port `443`
- [ ] Recording ON for the whole flow
- [ ] Entries decrypted (blue circle / lightning), no lock/red cross
- [ ] `www.swiss.com` traffic present
- [ ] **File > Save Session** after step 18
- [ ] No private traffic (email inbox, banking, other sites) in the saved session

## Bug Hunting Checklist

- [ ] Register button does not respond / form cannot be submitted
- [ ] Verification email never arrives, or the link is invalid/expired immediately
- [ ] Login fails with correct credentials, or login loops back to the login page
- [ ] Logout does not end the session; protected pages still open
- [ ] Profile changes are not saved or revert after reload
- [ ] Travel preferences reset after reload
- [ ] Miles & More / Travel ID shows an error or duplicate state
- [ ] Forgot-password email never arrives
- [ ] Reset link does not open / is already expired
- [ ] New password is rejected, or old password still works
- [ ] Any step freezes the page or shows a blank/error screen

## Notes

- **Do NOT** add a payment method or card.
- **Do NOT** report field validation issues.
- **Do NOT** report accessibility, usability or security issues.
- **Do NOT** use "tester"/"test"/"qa" in names or comments.
- Blur PII (email, name, phone, address, photo) in screenshot/video/Charles log.
- A failed step must reference the reported bug ID.
- Maximum **3** bug reports in this cycle.

## Pre-Submit Checklist

- [ ] Every step has an Actual Result and a Status
- [ ] Failed steps reference a bug ID
- [ ] Overall result selected
- [ ] Time spent entered
- [ ] Screenshot + video + Charles log attached if a step failed
- [ ] PII blurred in all attachments
- [ ] **Submit Results** clicked, then **Finish**

---

**Cycle:** Charles Proxy Testing — SWISS (uTest Academy 4/6)
**Created:** 2026-12-07
**Related:** `test-case.md` · `test-case-submission.md` · `test-plan.md`
