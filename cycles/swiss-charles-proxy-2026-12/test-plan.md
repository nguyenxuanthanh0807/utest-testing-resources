# Test Plan — SWISS (swiss.com) · Charles Proxy Testing

> uTest Academy practice cycle 4/6 · Training only (no payout)
> Pass requirement: **1 approved bug report + 1 approved test case**

## 1. Document Control

| Field | Value |
|-------|-------|
| **Cycle** | Charles Proxy Testing — uTest Academy (4/6) |
| **Test URL** | https://www.swiss.com/de/en/homepage |
| **Site / language** | SWISS Switzerland site, English (`/de/en/`) — the local site for the assigned location |
| **Test type** | Structured test case execution + exploratory testing |
| **Log format** | Charles Proxy session `.chls` / `.chlz` (not a device log) |
| **Prepared** | 2026-12-07 |
| **Version** | 1.0 |

> **Local-site rule:** test only the SWISS site that matches the assigned location. If the
> `/de/en/` site is available, use it. Do not switch to other country sites, and never use
> Google Translate or any translation tool. If the local site is unavailable, use the
> "Other countries" version only, and do not test other country-specific sites.

## 2. Objective

Verify that a regular user can, on the SWISS Switzerland site in English:

1. Create and manage an account, log in/out, and recover a password.
2. Search flights (one-way, round-trip, multi-city) with correct dates, passengers and cabin.
3. Progress through the booking flow — fare selection, passenger details, seat, baggage and
   payment setup — **up to the final confirmation step without completing a booking**.
4. Check flight status and retrieve an existing booking.
5. Interact with the SWISS Chat Assistant and get accurate, relevant answers.

The secondary objective is to find **valid, user-visible bugs** that block or degrade these
flows, and to capture each one with a clean, fully decrypted Charles Proxy session.

## 3. Scope

### 3.1 In scope

| Area | What to cover |
|------|---------------|
| **Account creation & profile** | Registration, email/verification, profile details, contact information, travel preferences, Miles & More / Travel ID integration, profile update, login/logout across sessions, forgot-password and reset flow |
| **Flight search** | One-way, round-trip, multi-city; different origins/destinations, dates, passenger counts (adults/children/infants), cabin class; airport autocomplete; date picker rules |
| **Booking flow** | Fare/package selection, passenger details, seat selection, extra baggage, payment **setup** up to the final confirmation step — **do not place the booking** |
| **Flight management & status** | Real-time flight status by flight number, route or airport; "My flights" / retrieve booking with booking details |
| **SWISS Chat Assistant** | Predefined options and free-text queries; response accuracy, handling of variations, natural-language understanding |
| **Cross-browser / mobile** | Chrome (primary), Firefox, Edge on Windows 11; Safari (primary), Chrome, Edge, Firefox on iPhone 15 |

### 3.2 Out of scope

- "Send feedback" and any partner/external website — e.g. Lufthansa Group for Business,
  Booking.com hotel links, rental cars, airport parking, tours & activities, SWISS eSIM.
- Field validation issues (see `Field_validation.png` in the cycle).
- Accessibility, usability and security issues.
- Landscape-mode issues on mobile, desktop view in a mobile browser, browser-window resize issues.
- Internet Explorer.
- Emulators / simulators (real devices only).
- Issues that are not on the in-scope SWISS website.
- Issues that are not visible to a regular user — **including errors that appear only in the
  Charles log**.

### 3.3 Explicitly forbidden

- ❌ Complete any order or make any purchase (no reimbursement).
- ❌ Add a debit/credit card or any payment method to the account.
- ❌ Use third-party apps during testing (Google Translate, translators, etc.).
- ❌ Use "tester", "test" or "qa" in names, comments or report content.
- ❌ Report more than **3** issues in this cycle.
- ❌ Report issues that cannot be reproduced more than twice.

## 4. Test Approach

| Layer | Description |
|-------|-------------|
| **Structured** | Execute `test-case.md` step by step, recording Pass/Fail and attaching evidence where a step fails. |
| **Exploratory** | Time-boxed sessions around the focus areas in section 6, following real user journeys. |
| **Cross-browser smoke** | Full flow on Chrome; smoke-check key flows on Firefox/Edge and on iPhone 15 Safari; one alternate mobile browser if time allows. |
| **Charles capture** | Recording ON for every exploratory session and every bug reproduction; clean log immediately before reproducing. |

### 4.1 Test data

- Use a personal/test email inbox that you control for registration and password reset.
- Use clearly fictional passenger details that do not belong to a real person.
- Never enter real card data. Stop at the payment-method selection screen.
- Do not save or share a real booking reference (PNR). Blur it if it appears in evidence.

## 5. Environments & Devices

| # | Environment | Role |
|---|-------------|------|
| E1 | Windows 11 Home — Chrome | Primary desktop |
| E2 | Windows 11 Home — Firefox | Secondary desktop |
| E3 | Windows 11 Home — Microsoft Edge | Secondary desktop |
| E4 | Apple iPhone 15 — iOS 26.5, MobiFone — Safari | Primary mobile |
| E5 | Apple iPhone 15 — iOS 26.5, MobiFone — Chrome | Secondary mobile |
| E6 | Apple iPhone 15 — iOS 26.5, MobiFone — Edge | Secondary mobile |
| E7 | Apple iPhone 15 — iOS 26.5, MobiFone — Firefox | Secondary mobile |

> Claim a slot that matches one of these environments, and select only that environment in
> **My Environments** on every report. Never add an environment you did not use.

## 6. Test Scenarios by Focus Area

### A. Account creation & profile

| ID | Scenario | Expected |
|----|----------|----------|
| A1 | Register a new account with a valid email | Form accepts valid data, verification email arrives, account is created |
| A2 | Log in, close the browser, reopen and revisit the site | Session persists correctly or a clean login is offered; no broken state |
| A3 | Log out | User is logged out everywhere in the UI; protected pages require login again |
| A4 | Forgot password → reset link → set a new password → log in | Reset email arrives, link works once, new password is accepted, old password rejected |
| A5 | Update profile details (name, contact, address) | Changes save and persist after reload/logout |
| A6 | Update travel preferences | Preferences save and are reflected in the booking flow where applicable |
| A7 | Miles & More / Travel ID integration | Status and number display correctly; no error or duplicate account state |
| A8 | Log in with wrong credentials | Clear, non-blocking error; no crash, no information leak |

### B. Flight search

| ID | Scenario | Expected |
|----|----------|----------|
| B1 | One-way search ZRH → LHR | Results load for the correct route/date/passengers |
| B2 | Round-trip search with a return date | Both legs shown; return date cannot precede departure |
| B3 | Multi-city search with 2+ segments | All segments accepted and results match every segment |
| B4 | Airport autocomplete: city name, airport name, IATA code | Relevant matches with codes; selection fills the field correctly |
| B5 | Passenger selector: adults, children, infants | Correct age rules; summary matches selection; no reset |
| B6 | Cabin class change (Economy/Premium/Business/First) | Results and fares reflect the selected cabin |
| B7 | Date picker: past dates, same-day return, month navigation | Invalid dates blocked; month navigation and selected range correct |
| B8 | Search with an invalid/unserved route | Clear "no flights" handling; no crash or endless spinner |
| B9 | Apply filters/sorting on results | List updates correctly; route/dates/passengers are preserved |
| B10 | Browser back after searching | Search state is preserved or safely restored; no blank/error page |

### C. Booking flow (stop before confirmation)

| ID | Scenario | Expected |
|----|----------|----------|
| C1 | Select outbound + return fare | Both selections retained; total and fare conditions shown |
| C2 | Change fare/package | Price and included services update consistently |
| C3 | Passenger details for adult + child | Correct forms per passenger type; no blocking error |
| C4 | Seat selection (if offered) | Seat map loads; selection updates the price; skipping works |
| C5 | Extra baggage (if offered) | Options and prices are correct; total updates consistently |
| C6 | Price consistency across results → fare → passenger → payment | Same total (or a clearly explained change) at every step |
| C7 | Payment step reached | Payment options and total displayed; **stop here** — no card entry, no confirmation |
| C8 | Refresh/back on the payment step | Flow recovers safely; no duplicate booking and no lost state without warning |

### D. Flight management & status

| ID | Scenario | Expected |
|----|----------|----------|
| D1 | Flight status by flight number | Correct status, times and terminals for a valid flight |
| D2 | Flight status by route (from/to) | Matching flights listed with correct status |
| D3 | Flight status by airport | Arrivals/departures load and can be filtered |
| D4 | Retrieve a booking with valid booking details | Booking opens with correct itinerary and passenger summary |
| D5 | Retrieve with invalid details | Clear error; no crash, no data leak |

### E. SWISS Chat Assistant

| ID | Scenario | Expected |
|----|----------|----------|
| E1 | Open the chat from the site | Chat loads and shows a welcome message plus predefined options |
| E2 | Use a predefined option (e.g. baggage, check-in) | Relevant, accurate answer with working links |
| E3 | Ask a free-text question in plain English | Relevant answer; no generic/irrelevant fallback for a supported topic |
| E4 | Ask the same question with different wording/typos | Assistant still understands the intent |
| E5 | Ask an out-of-scope question | Clear, polite fallback and a route to human help |
| E6 | Send an empty message / very long message | Handled gracefully; no freeze or broken layout |

### F. Cross-browser & mobile

| ID | Scenario | Expected |
|----|----------|----------|
| F1 | Homepage + search on Firefox and Edge | Layout and search work the same as Chrome |
| F2 | Homepage + search on iPhone 15 Safari | Responsive layout; controls tappable; no horizontal overflow |
| F3 | Booking flow on iPhone 15 Safari up to payment step | Each step is usable; no blocked control |
| F4 | Chat Assistant on iPhone 15 Safari | Opens, scrolls, and answers correctly |
| F5 | Rotate the device / zoom the page (minor) | Note only; landscape and resize issues are minor/out of scope |

## 7. Charles Proxy Capture Protocol

Apply this for **every** bug report.

1. Clear browser cache + cookies; disable ad-blockers/script blockers.
2. Charles: click the **broom** icon to clear the log; confirm **recording is ON**.
3. Start the screen recording (microphone OFF, no background noise).
4. Reproduce the bug **from the homepage**, using the exact steps you will write in the report.
5. Reproduce two more times to confirm the frequency (Every Time = 3/3).
6. Stop the recording, then **File > Save Session** → `.chls` / `.chlz`.
7. Take a screenshot and draw a red rectangle around the defect.
8. Blur PII in all three files (email, name, phone, address, photo, booking reference).
9. Verify the log contains `www.swiss.com` traffic and that entries are decrypted.

### 7.1 Log acceptance checklist

- [ ] SSL proxying enabled: Host `*`, Port `443`
- [ ] Entries show decrypted icons (blue circle / lightning), **not** a lock or red cross
- [ ] `www.swiss.com` (and the relevant subdomains) present in the session
- [ ] Only the reproduction session is included — no email, banking or other private traffic
- [ ] File saved as `.chls` / `.chlz`
- [ ] Screenshot + video + log all have PII blurred

## 8. Defect Management

### 8.1 Title format (≤ 50 characters)

| Platform | Format | Example |
|----------|--------|---------|
| PC | `Operating System - Area - Issue Description` | `Windows 11 - Flight search - Search button dead` |
| Mobile | `Device Name - Area - Issue Description` | `iPhone 15 - Payment - Total price not updated` |

### 8.2 Form fields

| Field | Rule |
|-------|------|
| **Type** | Crash / Functional / Performance / Visual / Content |
| **Frequency** | Must match the real reproduction rate (Every Time = 3/3) |
| **Priority** | Critical for a blocked booking/crash; High for a dead feature; Medium with workaround; Low for cosmetic |
| **Source** | Structured when found while running the test case; Exploratory otherwise |
| **My Environments** | Only the environment actually used and claimed |

### 8.3 Report body

```
Environment: [Device] - [OS] - https://www.swiss.com/de/en/homepage (website) - [Browser]
Site language: English

Steps to Reproduce:
1. ...
2. ...
3. ...

Expected Result:
...

Actual Result:
...

Reproducibility: Reproduced X/3 attempts.

Attachments:
- Screenshot (.png) - defect highlighted with a red rectangle
- Screen recording (.mp4) - full repro, no background noise
- Charles Proxy session (.chls) - decrypted, contains www.swiss.com traffic
```

### 8.4 Report limits and quality gates

- Maximum **3** bug reports in the cycle; quality over quantity.
- Each bug must reproduce at least **3/3** or be honestly reported as Occasionally.
- Do not report field validation, accessibility, usability or security issues.
- Do not report issues visible only in the Charles log.
- Every failed test-case step must reference the reported bug.

## 9. Schedule

| Day | Activity |
|-----|----------|
| Day 1 | Accept invitation, claim the matching slot, clear cache/cookies, verify Charles + SSL, run `test-case.md` |
| Day 2 | Exploratory sessions A–F on Chrome + iPhone Safari; capture candidate bugs |
| Day 3 | Reproduce each candidate 3/3, capture screenshot/video/Charles log, blur PII, submit 1–3 reports |
| Day 4 | Submit test case results, respond to TTL, verify approvals |

## 10. Risks & Mitigations

| Risk | Mitigation |
|------|------------|
| Local site unavailable or wrong language | Test only the matching local/English site; never use a translator |
| Charles entries remain encrypted | Recheck SSL Proxy Settings (`*` / `443`), reinstall/trust the root certificate, restart |
| Log too large | Clear the log immediately before reproducing; save only the reproduction session |
| Mobile has no network behind the proxy | Add the iPhone IP in `Proxy > Access Control Settings`; keep PC and phone on the same Wi-Fi |
| Payment step requires a card | Stop at payment-method selection; never add a card |
| Duplicate/known bug | Search existing issues before submitting; add a confirm instead of a duplicate |
| Accidental purchase | Never click the final confirm/book button; no card data is ever entered |

## 11. Deliverables

| Deliverable | Location | Status |
|-------------|----------|--------|
| Test plan | `test-plan.md` | ✅ Done |
| Executable test case | `test-case.md` | ✅ Prepared, not executed |
| Charles setup + capture guide | `charles-setup.md` | ✅ Done |
| Bug report template | `bug-report-template.md` | ✅ Done |
| Bug reports (max 3) | `bug-XX-<name>/report.md` | ⬜ 0 / 3 |
| Test case submitted on uTest | uTest platform | ⬜ |

## 12. Exit Criteria

- Test case executed end-to-end and submitted with **Submit Results**.
- 1–3 valid bug reports submitted, each with the 3 required attachments.
- No unanswered info request older than 48 hours.
- **Pass condition:** 1 approved bug report + 1 approved test case.

---

**Created:** 2026-12-07
**Reference:** `../../skills/utest-bug-reporting/SKILL.md`, `../../Academy/04-charles-proxy-testing.md`
