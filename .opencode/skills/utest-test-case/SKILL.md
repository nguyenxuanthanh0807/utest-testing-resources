# uTest Test Case — `utest-test-case`

Tạo workspace và test case submission cho một cycle uTest, dựa trên brief của cycle
(description, scope, environments, attachments).

Bản adapt từ `test-case-generate` của NUS QA template, bỏ toàn bộ phần automation
và traceability vì uTest không có requirement/spec và **cấm tự động hoá app của khách**.

## When to Use

- Bắt đầu một cycle uTest mới và cần tạo `cycles/<cycle>/test-case.md`
- User nói "tạo test case cho cycle này", "làm workspace cycle", "viết test-case"
- Có brief cycle mới paste vào chat

Không dùng cho: viết bug report (dùng `utest-bug-reporting`), hay lập kế hoạch
nhiều vùng (dùng `utest-test-plan`).

## Workflow

### Step 1: Thu thập input

Từ brief cycle, lấy ra:

- Tên cycle, ngày, payout
- **In scope** / **Out of scope**
- Environments được cấp (device, OS, browser, mạng)
- Attachments (template, hình field validation, ...)
- Số bug tối đa được nộp
- Các lệnh cấm riêng của cycle (không mua hàng, không thêm payment method, ...)

Nếu brief thiếu thông tin, hỏi user trước khi viết.

### Step 2: Tạo thư mục cycle

```
cycles/<cycle-slug>/
```

`<cycle-slug>` = kebab-case, có năm-tháng, ví dụ:
`sourcing-meta-facebook-2026-12-r2`, `shoe-carnival-2026-11`.

Kiểm tra `cycles/` trước: nếu đã có cycle cùng scope thì cập nhật, đừng tạo trùng.

### Step 3: Viết `README.md` của cycle

Bắt buộc có:

| Mục | Nội dung |
|-----|----------|
| Overview | Bảng: tên cycle, platform, URL/app, ngày, environments, payout |
| Cycle Requirements | Cần gì để pass (số bug, số test case) |
| Focus Areas | Các vùng trong scope |
| High-Value Bug Targets | Lỗi đáng báo nhất |
| Out of Scope | Danh sách rõ ràng, kèm lý do |
| Do NOT / Do | Hai danh sách đối lập |
| Title Format | `Device - Area - Issue` (≤50 ký tự) |
| Workspace Files | Bảng file trong cycle |
| Status / Timeline | Trạng thái từng mục + mốc thời gian |

### Step 4: Viết `test-case.md`

Bắt buộc có:

```markdown
# Test Case — <tên case>

## Cycle Information
| Field | Value |   <- cycle, environment, ngày, preconditions

## Objective
1-2 câu: test cái gì, để làm gì.

## Test Data
| Item | Value |        <- dữ liệu cụ thể, không dùng dữ liệu người thật

## Steps and Expected Results
| # | Step | Expected Result | Status |

## Execution Result
| Field | Value |          <- Pass/Fail, step fail, bug ID, thời gian, ghi chú

## Test Case Submission
| Field | Status |          <- executed / evidence / submitted / approved
```

### Step 5: Rà soát trước khi giao

- [ ] Mỗi step là **một hành động nguyên tử**, expected result kiểm chứng được
- [ ] Dùng **đúng nhãn trên UI** (nếu chưa biết, ghi "exact label as shown")
- [ ] Có bước **STOP** nếu cycle cấm hoàn tất giao dịch
- [ ] Test data là dữ liệu giả, không dùng người thật
- [ ] Không có bước nào vi phạm Out of Scope
- [ ] Có bảng Submission để theo dõi trạng thái

## Output Location

```
cycles/<cycle-slug>/README.md
cycles/<cycle-slug>/test-case.md
```

## Constraints

- **Không** đề xuất automation, spec file, hay CI. uTest cấm automate app của khách.
- **Không** tạo ID kiểu `TC-XXX-NNN`: uTest không dùng, gây nhiễu.
- **Không** gộp nhiều test case vào một file.
- Số bug tối đa mỗi cycle theo AGENTS.md là **3**, trừ khi cycle nói khác.
- Không commit/push khi chưa được user đồng ý.
- Nếu cycle có cửa sổ thời gian (ví dụ claim slot rồi 1 giờ phải nộp), ghi rõ trong
  README và test-case.
