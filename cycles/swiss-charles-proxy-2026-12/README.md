# SWISS + Charles Proxy Testing — uTest Academy Cycle 4/6

## Overview

| Field | Value |
|-------|-------|
| **Cycle Name** | Charles Proxy Testing (cycle 4/6) |
| **Platform** | uTest Academy — training only (no payout) |
| **Test URL** | https://www.swiss.com/de/en/homepage |
| **Site / language** | SWISS Switzerland site, English |
| **Date** | December 2026 |
| **Assigned Environments** | Windows 11 Home — Chrome / Firefox / Edge · Apple iPhone 15 — iOS 26.5, MobiFone — Chrome / Edge / Firefox / Safari |
| **Log format** | Charles Proxy `.chls` / `.chlz` (NOT a device log) |

> This workspace targets the **SWISS** Charles Proxy cycle. The earlier
> `../booking-charles-proxy-2026-11/` folder is kept for reference only.

## Cycle Requirements

To pass this cycle:

- ✅ 1 approved bug report
- ✅ 1 approved test case

> You cannot sign up for the next Academy cycle until this one is passed.
> The pass grade is assigned 12–24 hours after the requirements are met and the work is approved.

## TTL Guidance (2026-12-09)

- Reset/reinstall **Charles and the certificates**, then restart both devices.
- If it still fails, try **different devices and connections**.
- **Do NOT exclude any traffic** for this training — keep SSL proxying `*` / `443`.
- **Do NOT report** issues that only happen with Charles. Bugs must be reproducible by
  regular users of the site/app.

## What's New in This Cycle

- **Collecting Charles Proxy logs** — every bug report must include a decrypted `.chls` / `.chlz` session
- The bug must be **visible to a regular user** on the website (errors only in the Charles log are NOT reportable)
- SSL proxying: Host `*`, Port `443` — all HTTPS traffic decrypted

## Focus Areas (in scope)

1. **Account Creation & Profile** — registration, profile details, contact information, travel preferences, Miles & More / Travel ID integration, login/logout, forgot password
2. **Flight Search** — one-way, round-trip and multi-city; different origins/destinations, dates, passenger counts and cabin classes; airport autocomplete; date-picker rules
3. **Booking Flow** — select flights/packages, passenger details, seat selection, extra baggage, payment setup **up to the final confirmation step** (do not place a booking)
4. **Flight Management & Status** — real-time flight status by flight number, route or airport; "My flights" / retrieve a booking
5. **SWISS Chat Assistant** — predefined options and free-text queries; response accuracy, handling of variations, natural-language understanding

## High-Value Bug Targets

- Website **freezes**, crashes or blocks the end user
- A control that does nothing and prevents continuing the booking
- Flight results that do not match the selected route/dates/passengers
- **Price mismatch** between results, fare summary, passenger step and payment step
- Payment step unreachable after a valid selection
- Login/logout or password-reset loops
- Chat Assistant freezing or returning clearly wrong answers

## Out of Scope

- "Send feedback" and partner/external websites — e.g. Lufthansa Group for Business, Booking.com hotel links, rental cars, parking, tours, SWISS eSIM
- **`shop.swiss.com` (SWISS Shop)** — subdomain riêng, không nằm trong 5 focus areas. Ghi nhận 2026-12-09: trả về trang lỗi hạ tầng "Application is not available" (route OpenShift/Kubernetes không có pod phục vụ) — lỗi deploy, không phải lỗi sản phẩm
- Field validation issues (see `Field_validation.png` in the cycle)
- Accessibility, usability and security issues
- Landscape-mode issues on mobile, desktop view in a mobile browser, browser-window resize issues
- Internet Explorer
- Emulators / simulators
- Issues not on the in-scope SWISS website
- Errors that appear only in Charles logs and are not visible to a regular user

## Do NOT

- ❌ Complete any order / make any purchase
- ❌ Add debit/credit cards or any payment method to the account
- ❌ Use third-party apps (Google Translate, translators) — work will be rejected
- ❌ Test in a language you do not understand / use translation tools
- ❌ Report more than 3 bugs in this cycle
- ❌ Report field validation / accessibility / usability / security issues
- ❌ Use "tester" / "test" / "qa" in names, comments or report content

## Do

- ✅ Clear browser cache + cookies before testing
- ✅ Disable ad-blockers / script blockers
- ✅ Set Charles SSL proxying: Host `*`, Port `443`
- ✅ Attach 3 files per bug: highlighted screenshot (.jpg/.png) + screen recording (.mp4, no background noise) + Charles log (.chls/.chlz)
- ✅ Blur PII in all 3 attachments (email, name, phone, address, photo, booking reference)
- ✅ Respond to TTL within 48 hours
- ✅ Be honest about the tools used

## Title Format

| Platform | Format | Example |
|----------|--------|---------|
| PC | `Operating System - Area - Issue Description` | `Windows 11 - Flight search - Search button dead` |
| Mobile | `Device Name - Area - Issue Description` | `iPhone 15 - Payment - Total price not updated` |

Hard limit: **≤ 50 characters**.

## Workspace Files

| File | Purpose |
|------|---------|
| `test-plan.md` | Full test plan: scope, approach, scenarios, risks, exit criteria |
| `test-case.md` | Executable test case to complete and submit (Submit Results) |
| `test-case-submission.md` | Submission-ready test case with Action / Expected / Actual / Status columns |
| `test-case-02-account.md` | Case 2 — account creation, login/logout and password reset |
| `test-case-04-flight-status.md` | Case 4 — flight status lookup and booking retrieval |
| `charles-setup.md` | Charles Proxy setup + log capture checklist for Windows 11 and iPhone 15 |
| `bug-report-template.md` | Template to copy into `bug-XX-<name>/report.md` (max 3 bugs) |

## Bugs Found

| # | Title | Type | Priority | Status |
|---|-------|------|----------|--------|
| 1 | `iPhone 15 - Register - No activation email` | Functional | High | 🟡 Draft — re-test WITHOUT Charles; only report if reproducible on a normal connection |

## TTL Feedback

### 2026-12-11 — Issue title correction (Michael Ephraim K. Palee)

> "Your title description will better be written as: Wrong warning message
> displayed during a 'Multi-city' search"

| Field | Value |
|-------|-------|
| **Issue** | Multi-city search shows a wrong warning message (reported on uTest — not logged locally yet) |
| **Environment** | Apple iPhone 15 — iOS 26.5, Safari |
| **TTL wording** | `Wrong warning message displayed during a "Multi-city" search` |
| **Problems with TTL wording** | 1) typo `dispalyed` → `displayed`; 2) 58 chars, over the ≤ 50 rule; 3) no `Device - Area -` prefix |
| **Corrected — follow TTL exactly** | `Wrong warning message displayed during a "Multi-city" search` (58) |
| **Final title applied on uTest** | `iPhone 15 - Flight search - Wrong warning message displayed during a "Multi-city" search` (86) |
| **Status** | 🟡 Edited in Edit Issue — Submit Issue + confirm requested info pending |

Edit steps: open the issue → **Actions → Edit Issue** → replace the title →
**Submit Issue** → then **"Confirm all requested info is added"** (or
**Actions → Send Requested Info**) so the status returns to `New` and the TTL
is notified. Without that click the report stays in `Info Requested`.

## Test Case

- **Status:** Case 4 (Flight Status & Booking Retrieval) executed — all steps passed; ready to submit on uTest
- **Location:** `test-case-04-flight-status.md`

## Timeline

| Date | Activity |
|------|----------|
| 2026-12-07 | Workspace created, test plan + test case + Charles setup prepared |
| 2026-12-08 | Case 4 (Flight Status & Booking Retrieval) executed — all steps passed |
| 2026-12-09 | TTL guidance: reset Charles/certs, no traffic exclusion, do not report Charles-only issues |
| 2026-12-11 | TTL feedback: correct issue title (Multi-city wrong warning) → edit + confirm pending |
| TBD | Submit Case 4 on uTest (Submit Results) |
| TBD | Finalize and submit 1 bug report (activation email candidate pending scope + 3/3) |
| TBD | Respond to TTL / receive pass grade |

## Resources

- **Skill:** `../../skills/utest-bug-reporting/SKILL.md`
- **Charles / proxy guide:** `../../Academy/guide-web-debugging-proxy.md`
- **Charles cycle notes:** `../../Academy/04-charles-proxy-testing.md`
- **uTest Academy:** https://www.utest.com/academy/

---

**Created:** 2026-12-07
**Last Updated:** 2026-12-11
