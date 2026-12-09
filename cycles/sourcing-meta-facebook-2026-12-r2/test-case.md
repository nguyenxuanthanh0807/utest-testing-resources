# Test Case — Payment Instrument Submission (Meta/Facebook Sourcing)

## Cycle Information

| Field | Value |
|-------|-------|
| **Cycle** | Sourcing - Meta/Facebook - Multiple Countries - Dec 2026 - Round II |
| **Environment** | Vietnam — DEBIT — VISA — VIETINBANK |
| **Test case type** | Payment instrument sourcing (no UI testing, no bugs) |
| **Submission format** | Password-protected `.XLSX` (or `.XLS`) |
| **Delivery** | Passcode by email + encrypted file via Drive Form |
| **Time limit** | **1 hour** from accepting the slot |
| **Date executed** | TBD |

## Objective

Provide verified details for a real **VietinBank Vietnam DEBIT VISA** card so Meta/Facebook can use it
for passive purchase testing, and commit to keeping it available for one year.

> ⚠️ **Do NOT upload a card that has already been provided for Meta/Facebook testing.**
> Duplicate submissions invalidate the test case.

## Preconditions

- [ ] Slot accepted — test case auto-claimed
- [ ] Card is a **VietinBank Vietnam DEBIT VISA** (matches the specified environment)
- [ ] Card has **not** been submitted to Meta/Facebook before
- [ ] Card is active and will hold ~USD 200 equivalent of available credit **before the first Tracking Cycle**
      (balance is *not* verified at submission time)
- [ ] Excel-capable editor available (Excel / Numbers / Libre Office / Open Office)
- [ ] Cycle attachments / template downloaded and instructions read
- [ ] Timer noted — 1 hour to submit

## Steps and Expected Results

| # | Step | Expected Result | Status |
|---|------|-----------------|--------|
| 1 | Open the cycle attachments and download the payment instrument Excel template | Template opens with the expected fields (cardholder, card number, expiry, bank, market, card type) | ⬜ |
| 2 | Confirm the card type is **DEBIT** and the network is **VISA** | Card matches the assigned environment `Vietnam - DEBIT - VISA - VIETINBANK` | ⬜ |
| 3 | Confirm the issuing bank is **VietinBank** and the market is **Vietnam** | Bank and market fields match the slot details | ⬜ |
| 4 | Fill every required field with the real card details, following the template instructions exactly | All required fields populated; no placeholder or test values | ⬜ |
| 5 | Save the file in `.XLSX` (or `.XLS`) format | File extension is `.xlsx` or `.xls` | ⬜ |
| 6 | Encrypt the file with a strong password | File requires the password to open | ⬜ |
| 7 | Email the file passcode to the address given in the instructions | Email sent with the passcode only, no card data in the email body | ⬜ |
| 8 | Upload the encrypted file via the Drive Form link in the instructions | Upload completes and the form confirms receipt | ⬜ |
| 9 | Verify the upload used the encrypted file (not the plaintext original) | The uploaded file is password-protected | ⬜ |
| 10 | Delete local plaintext copies and record the submission | No unencrypted card data remains on disk | ⬜ |
| 11 | Wait for review | Test case Approved once the instrument is verified | ⬜ |

## File Checklist

- [ ] Format is `.XLSX` or `.XLS` (not `.csv`, `.pdf`, `.ods`)
- [ ] File is password-encrypted
- [ ] All required template fields filled with real values
- [ ] No extra sheets, notes, or personal commentary added
- [ ] Passcode emailed separately from the file
- [ ] Encrypted file uploaded via the Drive Form

## Execution Result

| Field | Value |
|------|-------|
| Result | ⬜ Pass ⬜ Fail |
| Failed step(s) | |
| File name submitted | |
| Passcode emailed to | |
| Upload confirmed | ⬜ |
| Time spent | |
| Notes | |

## Post-Approval Commitments

- [ ] Accept every Tracking Cycle invitation for the next 12 months
- [ ] Check the account weekly and report transactions/refunds
- [ ] Update the instrument file if the card expires or is replaced
- [ ] Respond to TTL troubleshooting requests within 72 hours
- [ ] Keep ~USD 200 equivalent available credit

## Removal / Update

Email `fb_pi@applausemail.com` with subject **"Removal"**, **"Cancellation"**, or **"Need to Update"**
and include first name, last name, uTest ID, and uTest email address in the body.

## Notes

- **No bugs are to be reported on this project.**
- The 1-hour window is strict — prepare the card and template before accepting the slot.
- Never commit the Excel file or card data to git.

---

**Created:** 2026-12-08
**Overview:** `README.md`
