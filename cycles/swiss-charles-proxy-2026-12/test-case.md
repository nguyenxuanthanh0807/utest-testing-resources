# Test Case — SWISS.com: Round-Trip Flight Search to Payment Step

## Cycle Information

| Field | Value |
|-------|-------|
| **Cycle** | Charles Proxy Testing — uTest Academy (4/6) |
| **Test URL** | https://www.swiss.com/de/en/homepage |
| **Site / language** | SWISS Switzerland site, English |
| **Primary environment** | Windows 11 Home — Chrome |
| **Secondary check** | Apple iPhone 15 — iOS 26.5, MobiFone — Safari |
| **Charles Proxy** | Running · SSL proxying Host `*` / Port `443` · recording ON |
| **Date executed** | TBD |
| **Preconditions** | Cache + cookies cleared · ad-blockers/script blockers disabled · not signed in · local site available · English UI |

## Objective

Verify that a guest user can search for a round-trip flight, refine the results, select a fare,
enter passenger details, add seat/baggage options, and reach the payment step with a total price
that is consistent with the selected fare — without completing the booking.

> ⚠️ **STOP at the payment step. Do NOT enter card details and do NOT click the final
> confirm/book button. No purchase, no payment method.**

## Test Data

| Item | Value |
|------|-------|
| Route | Zurich (ZRH) → London (LHR) — or another valid SWISS route available on the test date |
| Trip type | Round trip |
| Departure | ~30 days from the execution date |
| Return | 7 nights after departure |
| Passengers | 1 adult + 1 child (age 8) |
| Cabin | Economy |
| Passenger details | Fictional data only (no real person's data) |

## Steps and Expected Results

| # | Step | Expected Result | Status |
|---|------|-----------------|--------|
| 1 | Clear cache and cookies, then open https://www.swiss.com/de/en/homepage | Homepage loads fully: header navigation, flight-search widget (trip type, From, To, dates, passengers, cabin) and footer are visible; no blocking error | ⬜ |
| 2 | If a cookie banner or promotional overlay appears, accept/dismiss it | Overlay closes, the page remains usable, and the flight-search widget is still visible | ⬜ |
| 3 | In the flight-search widget, select **Round trip** | The Return date field becomes available and the widget keeps the selection | ⬜ |
| 4 | Type `Zurich` in the **From** field and select `Zurich (ZRH)` from the suggestions | Autocomplete lists matching cities/airports with codes; selecting an entry fills the field with `Zurich (ZRH)` | ⬜ |
| 5 | Type `London` in the **To** field and select `London Heathrow (LHR)` (or another London airport) | Matching suggestions appear; the selected airport and code are shown in the field | ⬜ |
| 6 | Open the departure calendar, choose a date ~30 days ahead; open the return calendar, choose 7 nights later | Calendar shows the correct month, the selected range is highlighted, the return date cannot be earlier than departure, and the widget shows both dates | ⬜ |
| 7 | Open the passengers selector and set **1 adult + 1 child (age 8)** | The selector asks for the child's age, the summary shows 2 passengers, and the values are retained after closing the selector | ⬜ |
| 8 | Confirm the cabin is **Economy** | The selected cabin is displayed in the widget and is not reset | ⬜ |
| 9 | Click **Search flights** (exact label as shown) | Results page loads within a reasonable time; the header shows ZRH → LHR, the selected dates, 2 passengers and Economy; outbound and return options with fares are listed | ⬜ |
| 10 | Apply one result filter (e.g. **Direct flights** or a departure-time filter) | The list updates, the active filter is visible, and the route/dates/passengers remain unchanged | ⬜ |
| 11 | Select one outbound flight and one return flight (e.g. an **Economy Light** fare) | Both selections are retained, the fare conditions and total price are shown, and the **Continue** button is enabled | ⬜ |
| 12 | Continue to the passenger-details step | Forms for the adult and the child are displayed with correct labels; the contact/email fields are present; no blocking error | ⬜ |
| 13 | Fill in the passenger details with fictional data and continue | Data is accepted, the step advances, and no field is silently cleared | ⬜ |
| 14 | On the seat-selection step (if offered), select a seat; otherwise skip | The seat map loads; selecting a seat updates the price; skipping still allows the flow to continue | ⬜ |
| 15 | On the extra-baggage step (if offered), add one bag; otherwise skip | Baggage options and prices are shown; the total updates consistently; the flow can continue | ⬜ |
| 16 | Continue to the payment step and review the summary | Payment options are displayed; the total price matches the fare summary from steps 11–15; no error page or endless spinner | ⬜ |
| 17 | **STOP** — do not enter card details and do not confirm the booking | No booking is created and no payment method is added | ⬜ |

## Charles Log Requirement for This Test Case

- [ ] Charles Proxy running with SSL proxying Host `*` / Port `443`
- [ ] Broom icon clicked immediately before step 1 (clean log)
- [ ] Recording ON for the whole flow
- [ ] Entries show decrypted icons (blue circle / lightning), **not** lock/red-cross icons
- [ ] `www.swiss.com` traffic visible in the session
- [ ] **File > Save Session** saved as `.chls` / `.chlz` after step 17
- [ ] No private traffic (email, banking, other sites) in the saved session

## Execution Result

| Field | Value |
|-------|-------|
| Result | ⬜ Pass ⬜ Fail |
| Failed step(s) | |
| Bug ID(s) | |
| Time spent | |
| Notes | |

## Additional Coverage Checklist (not part of the submitted test case)

### Account & Profile
- [ ] Create an account with email; verification email received
- [ ] Log in, close/reopen the browser, verify the session
- [ ] Log out; protected pages require login again
- [ ] Forgot password → reset link → new password → log in
- [ ] Update profile details and contact information; changes persist
- [ ] Update travel preferences
- [ ] Miles & More / Travel ID integration displays correctly
- [ ] Wrong credentials show a clear error, no crash

### Flight Search
- [ ] One-way search
- [ ] Round-trip search
- [ ] Multi-city search (2+ segments)
- [ ] Airport autocomplete by city, airport name and IATA code
- [ ] Passenger selector: adult/child/infant rules and summary
- [ ] Cabin class change updates results and fares
- [ ] Date picker: past dates, same-day return, month navigation
- [ ] Invalid/unserved route handled clearly
- [ ] Filters/sorting keep route, dates and passengers
- [ ] Browser back after search keeps a usable state

### Booking Flow (stop before confirmation)
- [ ] Fare/package change updates price and included services
- [ ] Passenger details for adult + child
- [ ] Seat selection loads and updates the price
- [ ] Extra baggage options and price
- [ ] Price consistency results → fare → passenger → payment
- [ ] Refresh/back on the payment step does not duplicate or lose the booking silently

### Flight Status & My Flights
- [ ] Flight status by flight number
- [ ] Flight status by route (from/to)
- [ ] Flight status by airport
- [ ] Retrieve a booking with valid details
- [ ] Invalid booking details show a clear error

### SWISS Chat Assistant
- [ ] Chat opens with a welcome message and predefined options
- [ ] Predefined option returns a relevant answer and working links
- [ ] Free-text question in English returns a relevant answer
- [ ] Same question with different wording/typos is understood
- [ ] Out-of-scope question gets a clear fallback and a route to human help
- [ ] Empty/very long message handled gracefully

### Cross-Browser & Mobile
- [ ] Homepage + search on Firefox and Edge match Chrome
- [ ] Homepage + search on iPhone 15 Safari (responsive, tappable, no overflow)
- [ ] Booking flow on iPhone 15 Safari up to payment is usable
- [ ] Chat Assistant works on iPhone 15 Safari

## Bug Hunting Checklist

- [ ] Website freezes or becomes unresponsive
- [ ] A step blocks the user from continuing the booking
- [ ] Search button/date/passenger changes do not apply or silently reset
- [ ] Flight results do not match the selected route, dates or passengers
- [ ] Price mismatch between results, fare summary, passenger step and payment step
- [ ] Payment step cannot be reached after a valid selection
- [ ] Login/logout or password-reset loop
- [ ] Flight status or booking retrieval returns wrong data
- [ ] Chat Assistant freezes, gives irrelevant answers, or loses the conversation

## Test Case Submission

| Field | Status |
|-------|--------|
| Test case executed | ⬜ |
| Evidence captured | ⬜ |
| Submitted (Submit Results) | ⬜ |
| Approved | ⬜ |

---

## Notes

- **Do NOT complete any booking or purchase.**
- **Do NOT add a payment method or card.**
- **Do NOT report field validation issues.**
- **Maximum 3 bug reports.**
- Need **1 approved bug + 1 approved test case** to pass.
- Use exact on-screen labels when recording steps; if a label differs, record what the UI actually shows.

---

**Created:** 2026-12-07
**Plan:** `test-plan.md`
