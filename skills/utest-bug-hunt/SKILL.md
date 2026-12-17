---
name: utest-bug-hunt
description: Find and qualify bug candidates for a uTest cycle before writing a report. Covers full duplicate check (including rejected issues), paired-comparison hunting, real-browser verification, by-design test, evidence gate, and stop rules to maximize approval rate.
---

# uTest Bug Hunt - `utest-bug-hunt`

Find bug candidates for a uTest cycle that will survive review. Optimize for approval rate, not bug count. One approved bug is worth more than five rejected ones.

This skill encodes the checks that separate a reportable bug from a wasted submission: full duplicate check, browser verification, paired comparison, by-design rebuttal, and an evidence gate.

## When to Use

- The user asks to hunt bugs, find bug candidates, or "săn bug" for a uTest cycle.
- The user asks whether a finding is worth reporting.
- Before running `utest-bug-reporting` on any candidate (and alongside `utest-triage`).

## Inputs

- Cycle URL and issue list URL (e.g. `https://platform.utest.com/testcycles/<id>/issues`).
- Target site URL and the slot/environment the user claimed.
- The user's prep notes, if any (treat as hypotheses, not facts).
- Browser transport: Playwright MCP (primary) or chrome-devtools MCP (console/network).

## Tooling & Access (repo setup)

- **Browser:** use Playwright MCP for click/type/evaluate/snapshot and chrome-devtools MCP for console/network/screenshot. Never replace browser verification with curl or static HTML.
- **Phase 0 issues list:** uTest requires a logged-in session. If the MCP browser profile is not logged in, stop and ask the user to log in once — or read the user's exported `cycles/<cycle>/issues-snapshot.md`. Never guess the issue list; if the dump is partial, say so and do not claim a clean duplicate check.
- **PDF comparison:** open the PDF in the browser and compare with screenshots (record URL + page number). If text extraction tooling (Python/pypdf, pdftotext) is not installed, compare visually and say so.
- **Red-box evidence:** use `skills/utest-bug-hunt/scripts/annotate-red-box.ps1` (PowerShell + System.Drawing) to draw the highlight rectangle, or annotate manually.

## Hard Rules

1. Never conclude from static HTML or curl output. Verify in a real browser DOM.
2. Never conclude after a single read. Sites render client-side with debounce. Re-read after at least 2 later tool calls or until the network is quiet.
3. Every finding must cite a comparison pair (A vs B): two pages, two languages, two data sources, card vs destination, or brand A vs brand B.
4. Every finding must pass the by-design test (Phase 4). If it fails, drop it.
5. Check all existing issues first, including Rejected and Resolved, on every page.
6. Never report anything in the rejected classes list (Phase 1).
7. Do not submit to uTest. Output candidates for the user to reproduce on their slot.
8. Title format: `Windows 11 - Area - Issue`, at most 80 characters, counted (or at most 50 if the cycle explicitly requires it — see `utest-title`).
9. Stop after 3 consecutive clean checks and report status. Never pad with weak candidates.

## Phase 0 - Harvest issues (mandatory, before any testing)

- Open the cycle issues list (logged-in browser MCP, or `cycles/<cycle>/issues-snapshot.md` if the user exported it). Include every status: New, Approved, Rejected, Pending, Resolved, Disputed, Under Review.
- Dump every issue: ID, title, status, tester, area. Keep it as a table or JSON for the whole session.
- Build two lists: occupied areas (any issue exists) and rejected classes (with IDs).
- If the dump is incomplete (missing pages, missing statuses), say so and do not claim a clean duplicate check.

## Phase 1 - Pick targets

- Prefer areas with zero issues.
- Exclude the rejected classes seen in this cycle:
  - 404 links and "page does not open"
  - outdated documents or PDFs
  - job counts and list counts
  - old news or filter by period
  - logo search returning no result
  - footer or social icons
  - blurred images
  - filter dropdown marked WAD
  - minor visual, content, accessibility, usability, security, validation, console-only issues
  - bugs on brand-owned sites (gucci.com, ysl.com, ...)
- Exclude areas whose existing issue has the same root cause, even if the symptom differs (permutation).
- If a pattern is consistent across sibling pages, treat it as by-design and move on.

## Phase 2 - Hunt by paired comparison

Do not inspect one page in isolation. For each target, look for at least one of these pairs:

- listing page vs detail page (same card, same title)
- hub page vs child page
- English page vs its FR / IT / CN / JP counterpart
- website figure vs PDF or report figure
- card text vs destination page title or h1
- brand A page vs brand B page
- current year data vs previous year data

## Phase 3 - Verify in a real browser

- Use the real browser. Extract structured data with page eval, not long snapshots.
- Read the page again after 2 more tool calls before concluding anything.
- For every candidate record: exact URL, observed value (status, lang, date, count, href), and the expected value with proof it exists.
- Do not trust a scan heuristic alone. Example: a string scan flagged every page as soft-404 because the 404 template lives in the JS bundle.

## Phase 4 - By-design test (3 questions, all must pass)

1. Does the correct or expected version actually exist? (translated page, alternative page, correct document)
2. Do sibling pages behave the same way?
3. Is the behavior consistent across the whole site or language set?

If the behavior is consistent across the site or across languages, mark it by-design and drop it.

## Phase 5 - Evidence gate

A candidate is reportable only when all are true:

- exact URL recorded
- expected exists and was opened
- actual observed and reproduced at least twice
- repro steps work on the user's slot environment
- title within limit (≤80 characters default, or ≤50 if the cycle says so), counted
- checked against the full issue dump, including rejected
- not in a rejected class

## Phase 6 - Output format

For each candidate:

- Title (with character count)
- URL
- Steps to reproduce
- Expected result
- Actual result
- Evidence already collected
- Confidence: high / medium / low
- Reject risk and the counter-argument to use
- Duplicate check result

If no candidate passes the gate, say "no reportable bug found" and list what was checked and ruled out.

## Case Library

Good outcomes:

- Agenda vs News: identical 4 articles in the same order, while Agenda promises events. The comparison pair proves the wrong data source. → Approved #7339772 (Kering cycle #568581).
- Share link on article page (absolute URL) vs listing page (relative URL): proves the listing is broken, not by design.
- EN page links to `/fr/` while the EN page exists and loads: proves wrong locale link.

Bad outcomes (avoid):

- Language switcher judged from static HTML. The real menu linked to the translated page. A browser check avoided a reject.
- Press pagination: every list page on the site shows 12-15 items with no pagination. Site-wide pattern, by design. → Draft not submitted (Kering cycle #568581).
- Finance section untranslated on CN / JP / IT: identical on all three sites. By design.
- Search sort or filter "broken": read once while still loading. It worked after the debounce.
