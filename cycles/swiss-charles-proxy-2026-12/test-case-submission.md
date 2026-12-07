# Test Case Submission — SWISS Round-Trip Flight Search to Payment Step

> Bản này dùng để **dán trực tiếp vào form test case trên uTest**.
> Cột **Actual Result** và **Status** chỉ điền **sau khi thực thi thật** — không điền trước.

## Test Case Details

| Field | Value |
|-------|-------|
| **Test Case Title** | SWISS.com — Round-trip flight search to payment step (guest user) |
| **Test URL** | https://www.swiss.com/de/en/homepage |
| **Environment** | Windows 11 Home — Chrome (primary) · Apple iPhone 15 — iOS 26.5, MobiFone — Safari (secondary) |
| **Site language** | English |
| **Preconditions** | Cache + cookies cleared · ad-blockers/script blockers disabled · not signed in · local SWISS site available · Charles Proxy running with SSL proxying Host `*` / Port `443` and recording ON |
| **Test data** | Route ZRH → LHR · Round trip · Departure ~30 days ahead · Return 7 nights later · 1 adult + 1 child (age 8) · Economy · fictional passenger details |
| **Estimated time** | 20–30 minutes |

## Pre-Execution Checklist

- [ ] Charles Proxy recording ON and SSL proxying configured (`*` / `443`)
- [ ] Broom icon clicked to clear the previous session
- [ ] Screen recording started (microphone OFF)
- [ ] Browser cache and cookies cleared
- [ ] Ad-blocker / script blocker disabled
- [ ] Not signed in to a SWISS account
- [ ] No payment card details prepared — the test stops at the payment step

## Test Steps

| # | Action Performed | Expected Result | Actual Result | Status |
|---|------------------|-----------------|---------------|--------|
| 1 | Open https://www.swiss.com/de/en/homepage | Homepage loads fully: header navigation, flight-search widget (trip type, From, To, dates, passengers, cabin) and footer are visible; no blocking error | | ⬜ |
| 2 | If a cookie banner or promotional overlay appears, accept/dismiss it | The overlay closes, the page stays usable, and the flight-search widget is still visible | | ⬜ |
| 3 | In the flight-search widget, select **Round trip** | The Return date field becomes available and the selection is retained | | ⬜ |
| 4 | Type `Zurich` in the **From** field and select `Zurich (ZRH)` from the suggestions | Autocomplete lists matching cities/airports with codes; selecting an entry fills the field with `Zurich (ZRH)` | | ⬜ |
| 5 | Type `London` in the **To** field and select `London Heathrow (LHR)` (or another London airport) | Matching suggestions appear; the selected airport and code are shown in the field | | ⬜ |
| 6 | Open the departure calendar and choose a date ~30 days ahead; open the return calendar and choose 7 nights later | The calendar shows the correct month, the selected range is highlighted, the return date cannot be earlier than departure, and both dates are shown in the widget | | ⬜ |
| 7 | Open the passengers selector and set **1 adult + 1 child (age 8)** | The selector asks for the child's age, the summary shows 2 passengers, and the values are retained after closing the selector | | ⬜ |
| 8 | Confirm the cabin is **Economy** | The selected cabin is displayed in the widget and is not reset | | ⬜ |
| 9 | Click **Search flights** (use the exact label shown on screen) | Results page loads within a reasonable time; the header shows ZRH → LHR, the selected dates, 2 passengers and Economy; outbound and return options with fares are listed | | ⬜ |
| 10 | Apply one result filter (e.g. **Direct flights** or a departure-time filter) | The list updates, the active filter is visible, and route/dates/passengers remain unchanged | | ⬜ |
| 11 | Select one outbound flight and one return flight (e.g. an **Economy Light** fare) | Both selections are retained, fare conditions and total price are shown, and **Continue** is enabled | | ⬜ |
| 12 | Continue to the passenger-details step | Forms for the adult and the child are displayed with correct labels; contact/email fields are present; no blocking error | | ⬜ |
| 13 | Fill in the passenger details with fictional data and continue | The data is accepted, the step advances, and no field is silently cleared | | ⬜ |
| 14 | On the seat-selection step (if offered), select a seat; otherwise skip | The seat map loads; selecting a seat updates the price; skipping still allows the flow to continue | | ⬜ |
| 15 | On the extra-baggage step (if offered), add one bag; otherwise skip | Baggage options and prices are shown; the total updates consistently; the flow can continue | | ⬜ |
| 16 | Continue to the payment step and review the summary | Payment options are displayed; the total price matches the fare summary from steps 11–15; no error page or endless spinner | | ⬜ |
| 17 | **STOP** — do not enter card details and do not confirm the booking | No booking is created and no payment method is added | | ⬜ |

## Execution Summary

| Field | Value |
|-------|-------|
| **Overall Result** | ⬜ Passed ⬜ Failed |
| **Failed step(s)** | |
| **Bug ID(s)** | |
| **Time spent** | |
| **Environment used** | Windows 11 Home — Chrome |
| **Charles session file** | `swiss-testcase-<date>.chls` |

## Evidence

| Evidence | Required? | Status |
|----------|-----------|--------|
| Highlighted screenshot(s) of any failed step | Yes, if a step fails | ⬜ |
| Screen recording of the full flow | Per cycle requirement | ⬜ |
| Charles Proxy session (`.chls` / `.chlz`) | Yes | ⬜ |

## Notes for the Tester

- Record the **exact on-screen label** if it differs from the wording above.
- **Actual Result** must describe only what was observed — no guessing at the cause and no suggested fix.
- A failed step must reference the reported bug ID.
- If a step cannot be executed because the flow is blocked, mark it **Fail** and report the blocking bug.
- **Do NOT** complete the booking, enter card data, or add a payment method.
- **Do NOT** report field validation, accessibility, usability or security issues.
- Maximum **3** bug reports in this cycle.

## Pre-Submit Checklist

- [ ] Every step has an Actual Result and a Status
- [ ] Failed steps reference a bug ID
- [ ] Overall result selected
- [ ] Time spent entered
- [ ] Screenshot + video + Charles log attached if a step failed
- [ ] PII blurred in all attachments (email, name, phone, address, photo, PNR)
- [ ] No "tester" / "test" / "qa" wording in names or comments
- [ ] **Submit Results** clicked, then **Finish**

---

**Cycle:** Charles Proxy Testing — SWISS (uTest Academy 4/6)
**Created:** 2026-12-07
**Related:** `test-case.md` (working copy) · `test-plan.md` (full plan)
