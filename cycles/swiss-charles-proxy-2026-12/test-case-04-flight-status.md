# Test Case 04 — SWISS Flight Status & Booking Retrieval

> Case này kiểm tra **Flight Status** (theo số hiệu / route / sân bay) và **My Flights**
> (retrieve booking). Không đặt vé, không huỷ/đổi booking.
> Cột **Actual Result** / **Status** chỉ điền sau khi thực thi thật.

## Test Case Details

| Field | Value |
|-------|-------|
| **Test Case Title** | SWISS.com — Flight status lookup and booking retrieval |
| **Test URL** | https://www.swiss.com/de/en/homepage |
| **Environment** | Windows 11 Home — Chrome (primary) · Apple iPhone 15 — iOS 26.5, MobiFone — Safari (secondary) |
| **Site language** | English |
| **Preconditions** | Cache + cookies cleared · ad-blockers disabled · not signed in · local SWISS site available · Charles Proxy running (SSL `*` / `443`, recording ON) when capturing |
| **Test data** | A valid SWISS flight number for the selected date (e.g. `LX 318` if operating) · route `Zurich (ZRH) → London (LHR)` · airport `Zurich (ZRH)` · invalid booking reference + last name (for error handling) · **your own** booking details only if you have one |
| **Estimated time** | 20–30 minutes |

> ⚠️ Do **not** use another person's booking reference. If you have no booking, test only
> the invalid-details error handling and mark the valid-retrieval step as **Not executed**.

## Pre-Execution Checklist

- [ ] Charles recording ON, SSL proxying `*` / `443` (if capturing)
- [ ] Broom icon clicked to clear the old session
- [ ] Screen recording started (microphone OFF)
- [ ] Browser cache/cookies cleared; ad-blocker disabled
- [ ] Signed out of any SWISS/Miles & More account
- [ ] A valid SWISS flight number for today/tomorrow ready
- [ ] No booking will be created, changed or cancelled

## Part A — Flight status by flight number

| # | Action Performed | Expected Result | Actual Result | Status |
|---|------------------|-----------------|---------------|--------|
| 1 | Open https://www.swiss.com/de/en/homepage | Homepage loads; navigation and flight-search widget are visible | | ⬜ |
| 2 | Open the **Flight status** entry (site menu, e.g. under *Book & Manage* or *Fly*) | Flight status page opens with search options (flight number / route / airport) | | ⬜ |
| 3 | Select **By flight number** | The flight-number input and date field are shown | | ⬜ |
| 4 | Enter a valid SWISS flight number (e.g. `LX 318`) and today's or tomorrow's date | The fields accept the input; no validation error for a valid flight | | ⬜ |
| 5 | Submit the search | A result is shown with the correct flight number, route, date, scheduled time and current status | | ⬜ |
| 6 | Compare the result with the flight number/date entered | Route, date and flight number match the search; no unrelated flight is shown | | ⬜ |
| 7 | Enter an invalid flight number (e.g. `LX 99999`) and search | A clear "no flight found" message is shown; no crash, blank page or endless spinner | | ⬜ |

## Part B — Flight status by route

| # | Action Performed | Expected Result | Actual Result | Status |
|---|------------------|-----------------|---------------|--------|
| 8 | Select **By route** | From/To fields and a date field are shown | | ⬜ |
| 9 | Enter `Zurich (ZRH)` → `London (LHR)` and today's date | Autocomplete accepts both airports and the date | | ⬜ |
| 10 | Submit the search | A list of matching flights is shown with flight numbers, times and statuses | | ⬜ |
| 11 | Apply an available filter (e.g. arrivals/departures or airline) | The list updates correctly; the route and date remain unchanged | | ⬜ |
| 12 | Search a route with no flights on that date | A clear "no flights" message is shown; no crash or blank page | | ⬜ |

## Part C — Flight status by airport

| # | Action Performed | Expected Result | Actual Result | Status |
|---|------------------|-----------------|---------------|--------|
| 13 | Select **By airport** | Airport field and arrivals/departures selector are shown | | ⬜ |
| 14 | Enter `Zurich (ZRH)` and select **Departures** for today | A list of departing flights loads with times, destinations and statuses | | ⬜ |
| 15 | Switch to **Arrivals** | The list updates to arriving flights; no stale departure data remains | | ⬜ |
| 16 | Change the date and search again | The list updates for the new date; no old results remain | | ⬜ |
| 17 | Enter an invalid airport code | A clear error/no-results message is shown; no crash | | ⬜ |

## Part D — My Flights / booking retrieval

| # | Action Performed | Expected Result | Actual Result | Status |
|---|------------------|-----------------|---------------|--------|
| 18 | Open **My flights** / **Manage booking** | The booking-retrieval form opens (booking reference + last name) | | ⬜ |
| 19 | Enter an invalid booking reference and a last name, then submit | A clear "booking not found" message is shown; no personal data is exposed; no crash | | ⬜ |
| 20 | If you have your own booking: enter your booking reference and last name | The booking opens with the correct itinerary and passenger summary | | ⬜ |
| 21 | Review the retrieved booking without changing it | Details are correct; no other passenger's data is shown; no booking is modified or cancelled | | ⬜ |
| 22 | If you have no booking: skip step 20–21 and mark them **Not executed** | No false result is recorded | | ⬜ |

## Part E — Cross-browser / mobile check

| # | Action Performed | Expected Result | Actual Result | Status |
|---|------------------|-----------------|---------------|--------|
| 23 | Repeat the flight-status lookup on iPhone 15 Safari (or the claimed mobile browser) | The page is usable in portrait; fields and buttons are reachable; results match the desktop check | | ⬜ |
| 24 | Repeat the booking-retrieval error check on mobile | Error handling works the same; no layout block prevents submission | | ⬜ |

## Execution Summary

| Field | Value |
|-------|-------|
| **Overall Result** | ⬜ Passed ⬜ Failed |
| **Failed step(s)** | |
| **Bug ID(s)** | |
| **Time spent** | |
| **Environment used** | Windows 11 Home — Chrome |
| **Charles session file** | `swiss-flightstatus-<date>.chls` |

## Charles Log Requirement

- [ ] SSL proxying Host `*` / Port `443`
- [ ] Recording ON for the whole flow
- [ ] Entries decrypted (blue circle / lightning), no lock/red cross
- [ ] `www.swiss.com` traffic present (and the flight-status domain if different)
- [ ] **File > Save Session** after step 24
- [ ] No private traffic (email, banking, other sites) in the saved session
- [ ] PII redacted (booking reference, name, email, phone)

## Bug Hunting Checklist

- [ ] Flight-status search button does nothing / infinite loading
- [ ] Wrong route, date, time or status for a valid flight number
- [ ] Date change is ignored; results stay on the old date
- [ ] Route search returns flights for a different route
- [ ] Airport search does not switch between arrivals and departures
- [ ] "No results" state is missing (blank page instead)
- [ ] Invalid input causes a crash, error page or endless spinner
- [ ] My Flights fails with valid details (if a personal booking exists)
- [ ] Invalid booking details expose personal data
- [ ] Any step freezes the page or blocks the user
- [ ] Mobile portrait: controls unreachable / submit button hidden (functional, not resize/landscape)

## Notes

- **Do NOT** create, change or cancel a booking.
- **Do NOT** use another person's booking reference.
- **Do NOT** report field validation / accessibility / usability / security issues.
- **Do NOT** report Cloudflare challenge / proxy errors — those are setup issues.
- Blur PII (booking reference, name, email, phone) in screenshot/video/Charles log.
- A failed step must reference the reported bug ID.
- Maximum **3** bug reports in this cycle.

## Pre-Submit Checklist

- [ ] Every executed step has an Actual Result and a Status
- [ ] Skipped steps are marked **Not executed**, not Passed
- [ ] Failed steps reference a bug ID
- [ ] Overall result selected
- [ ] Time spent entered
- [ ] Screenshot + video + Charles log attached if a step failed
- [ ] PII blurred/redacted in all attachments
- [ ] **Submit Results** clicked, then **Finish**

---

**Cycle:** Charles Proxy Testing — SWISS (uTest Academy 4/6)
**Created:** 2026-12-08
**Related:** `test-case.md` · `test-case-02-account.md` · `test-plan.md`
