# uTest Testing Resources

> Comprehensive testing resources for uTest mobile and browser testing cycles.

## 📁 Repository Structure

```
testing-resources/
├── skills/
│   ├── utest-bug-reporting/     # Skill: Hướng dẫn log bug uTest
│   ├── utest-test-case/         # Skill: tạo test case + workspace cycle
│   ├── utest-test-plan/         # Skill: lập test plan cho cycle
│   ├── utest-title/             # Skill: viết & soát Issue Title (≤80 ký tự)
│   ├── utest-bug-hunt/          # Skill: săn bug có đối chứng, tối ưu approval rate
│   └── utest-triage/            # Skill: phân loại trước khi báo bug
│       └── SKILL.md
├── Academy/                     # Tài liệu uTest Academy (tiếng Việt)
│   ├── README.md
│   ├── 00-quy-dinh-chung.md
│   ├── guide-bug-report.md
│   ├── guide-utest-mobile-app.md
│   └── ...
├── cycles/                      # Theo từng test cycle
│   ├── shoe-carnival-2026-11/   # Cycle 3 - Mobile (đã tạo workspace)
│   │   ├── README.md
│   │   ├── test-case.md
│   │   ├── bug-01-back-button/
│   │   └── bug-02-coupons/
│   ├── booking-charles-proxy-2026-11/   # Cycle 4 - Booking.com prep (tham khảo)
│   │   ├── README.md            # Tổng quan cycle
│   │   ├── test-case.md         # Test case submission
│   │   └── charles-setup.md     # Charles setup + capture checklist
│   ├── swiss-charles-proxy-2026-12/     # Cycle 4 - SWISS
│   │   ├── README.md            # Tổng quan cycle
│   │   ├── test-plan.md         # Test plan đầy đủ
│   │   ├── test-case.md         # Test case submission
│   │   ├── charles-setup.md     # Charles setup + capture checklist
│   │   └── bug-report-template.md
│   └── sourcing-meta-facebook-2026-12-r2/  # Sourcing - payment instrument (hiện tại)
│       ├── README.md            # Tổng quan cycle
│       ├── prep-checklist.md    # Việc cần chuẩn bị trước khi accept slot
│       ├── check-card.ps1       # Kiểm tra thẻ (Luhn, Visa/Napas, hạn dùng)
│       ├── submission-pack.md   # Field map + quy trình mã hoá + email mẫu
│       ├── test-case.md         # Checklist nộp file Excel mã hoá
│       ├── encrypt-and-verify.ps1 # Mã hoá 1 lệnh + tự kiểm tra
│       └── verify-encryption.ps1 # Kiểm tra file đã mã hoá trước khi upload
├── nghi-viec/                   # Nghỉ việc & Bảo hiểm thất nghiệp
│   ├── README.md                # Tổng quan + checklist + mốc thời gian
│   ├── huong-dan-bhtn.md        # Hướng dẫn nộp hồ sơ & khai báo tìm việc online
│   ├── links.md                 # Video hướng dẫn + cổng dịch vụ công
│   ├── images/                  # Ảnh hướng dẫn (không có PII)
│   └── ho-so-ca-nhan/           # Giấy tờ cá nhân — gitignored
└── README.md                    # File này
```

## 🎯 Quick Start

### Khi có task uTest mới

1. **Mở workspace:** `F:\testing-resources`
2. **Đọc skill:** `skills/utest-bug-reporting/SKILL.md`
3. **Tạo cycle folder:** `cycles/<cycle-name>/`
4. **Test trên device thật** (iPhone/Android)
5. **Lưu bug report + evidence** vào cycle folder
6. **Submit lên uTest**
7. **Commit + push** lên GitHub

### Workflow chi tiết

| Bước | Hành động | Ở đâu |
|------|-----------|-------|
| 1 | Nhận task từ uTest | uTest.com |
| 2 | Mở OpenCode session | `F:\testing-resources` |
| 3 | Đọc skill + Academy | `skills/`, `Academy/` |
| 4 | Tạo cycle folder | `cycles/<cycle-name>/` |
| 5 | Test trên device | Device thật |
| 6 | Viết bug report | `cycles/<cycle-name>/bug-XX/` |
| 7 | Thu thập evidence | Screenshot + Video + Log |
| 8 | Submit lên uTest | uTest.com |
| 9 | Commit + push | GitHub |

## 📋 Bug Report Checklist

Trước khi submit, kiểm tra:

- [ ] Title đúng format `Device - Area - Issue` (≤50 ký tự)
- [ ] Đã đếm ký tự của title
- [ ] Type / Frequency / Priority / Source đã chọn đúng
- [ ] Frequency khớp tỉ lệ repro thật
- [ ] Đủ 3 file: screenshot + video + log
- [ ] PII đã blur ở cả 3 file
- [ ] Không lộ từ "tester"/"test"/"qa"
- [ ] Reproduce được trên 2 lần

## 📚 Learning Resources

### Skills uTest
| Skill | Location | Dùng khi |
|-------|----------|----------|
| `utest-bug-reporting` | `skills/utest-bug-reporting/SKILL.md` | Viết bug report: title, form fields, body, attachments |
| `utest-test-case` | `skills/utest-test-case/SKILL.md` | Tạo workspace cycle + `test-case.md` từ brief |
| `utest-test-plan` | `skills/utest-test-plan/SKILL.md` | Lập `test-plan.md` cho cycle nhiều vùng |
| `utest-triage` | `skills/utest-triage/SKILL.md` | Phân loại trước khi báo bug, chặn báo sai |
| `utest-title` | `skills/utest-title/SKILL.md` | Viết & soát Issue Title trong ngân sách 80 ký tự |
| `utest-bug-hunt` | `skills/utest-bug-hunt/SKILL.md` | Săn bug theo cặp đối chứng + by-design test + evidence gate (kèm `TEACHING-GUIDE.md`) |

> Bản adapt từ NUS QA template (`test-case-generate`, `test-plan-create`, `test-triage`),
> đã bỏ phần automation vì uTest cấm tự động hoá app của khách.

### uTest Academy Materials
- **Location:** `Academy/`
- **Contents:** Bug report guides, test cycle process, mobile testing, web debugging

### External Resources
- [uTest Academy](https://www.utest.com/academy/)
- [awesome-testing](https://github.com/TheJambo/awesome-testing)
- [howtheytest](https://github.com/abhivaikar/howtheytest)

### Nghỉ việc & BHTN
- **Location:** `nghi-viec/`
- **Contents:** điều kiện hưởng, hồ sơ, nộp online qua VNeID, khai báo tìm việc hàng tháng online, link video hướng dẫn

## 🔧 Tools

### Charles Proxy Log (web cycles)
| Item | Value |
|------|-------|
| Format | `.chls` / `.chlz` (Save Session) |
| SSL proxying | Host `*`, Port `443` |
| Verify decrypted | 🔵 / ⚡ icons — not 🔒 / ❌ |
| Guide | `Academy/guide-web-debugging-proxy.md` |

### iOS Device Log Collection
| Tool | Platform | Status |
|------|----------|--------|
| **3uTools** | Windows | ✅ Approved by TTL |
| **iMazing** | Windows/Mac | Alternative |
| **idevicesyslog** | Windows/Mac/Linux | Command line |

### PII Blurring
- **StripPii** (iOS/Mac) - Blur, frosted glass, keyword redact
- **Photoshop/GIMP** - Manual blur

## 📊 Current Cycle Status

### Kering Corporate Website — uTest Academy Cycle 5/6 (Dec 2026) · đang chạy

| Item | Status |
|------|--------|
| Cycle | `#568581` — Test URL https://www.kering.com/en/ |
| Window | 2026-12-14 18:00 → 2026-12-17 16:00 (giờ VN) |
| Workspace | ✅ Created (`cycles/kering-corporate-2026-12/`) |
| Test plan | ✅ Prepared (`test-plan.md`) |
| Test case | ✅ Prepared (`test-case.md`) — chưa execute |
| Bug report template | ✅ Prepared (`bug-report-template.md`) |
| Bug reports | 0 / 3 (cần 1 approved) |
| **Cycle Status** | **In Progress** |

### Sourcing — Meta/Facebook — Dec 2026 Round II · sourcing

| Item | Status |
|------|--------|
| Workspace | ✅ Created (`cycles/sourcing-meta-facebook-2026-12-r2/`) |
| Environment | Vietnam — DEBIT — VISA — VIETINBANK |
| Prep checklist | ✅ Prepared (`prep-checklist.md`) |
| Submission pack | ✅ Prepared (`submission-pack.md`) |
| Encryption verifier | ✅ Ready (`verify-encryption.ps1`) |
| One-command encrypt | ✅ Ready (`encrypt-and-verify.ps1`, tested) |
| Encrypted-file tool | ✅ LibreOffice 25.2.5.2 |
| Test case checklist | ✅ Prepared (`test-case.md`) |
| Bug reports | N/A — no issues to report on this project |
| Payout | VND 336,200.36 |
| **Cycle Status** | **Preparing** |

### Charles Proxy Testing — SWISS (Dec 2026) · cycle 4/6

| Item | Status |
|------|--------|
| Workspace | ✅ Created (`cycles/swiss-charles-proxy-2026-12/`) |
| Test plan | ✅ Prepared (`test-plan.md`) |
| Charles setup checklist | ✅ Prepared (`charles-setup.md`) |
| Test case | ✅ Prepared, not executed |
| Bug reports | 0 / 3 |
| **Cycle Status** | **In Progress** |

### Charles Proxy Testing — Booking.com (Nov 2026) · cycle 4/6 prep

| Item | Status |
|------|--------|
| Workspace | 🗄️ Kept for reference (`cycles/booking-charles-proxy-2026-11/`) |
| Test case | Not started |
| Bug reports | 0 / 3 |
| **Cycle Status** | **Superseded by SWISS cycle** |

### Shoe Carnival Mobile Testing (Nov 2026) · cycle 3/6

| Item | Status |
|------|--------|
| Bug #1 (Back button) | Draft |
| Bug #2 (Coupons categories) | Draft |
| Test case | In Progress |
| **Cycle Status** | **Paused** |

## 🔒 Security Notes

- **Never commit PII** (emails, names, phones, addresses)
- **Blur PII** in all screenshots, videos, and logs
- **Regenerate tokens** after sharing in conversations
- **Use SSH keys** for GitHub authentication

---

## 📝 Contributing

1. Fork this repository
2. Create a new cycle folder for each test cycle
3. Follow the bug report checklist
4. Submit a pull request

---

**Maintained by:** nguyenxuanthanh0807
**Last Updated:** 2026-12-08