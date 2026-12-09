# uTest Test Plan — `utest-test-plan`

Lập test plan cho một cycle uTest nhiều vùng, để biết test gì, theo thứ tự nào, và
bằng chứng nào phải thu.

Bản adapt từ `test-plan-create` của NUS QA template. Bỏ Context Map kiểu
`requirements/` + `automation/`, thay bằng bản đồ vùng chức năng của app và
environment matrix của uTest.

## When to Use

- Cycle có nhiều vùng chức năng và cần chia thứ tự ưu tiên
- User nói "lập test plan cho cycle này", "plan testing cho <app>"
- Trước khi viết test case, cần chốt scope và cách tiếp cận

Không dùng cho: tạo `test-case.md` (dùng `utest-test-case`), hay phân loại một lỗi
cụ thể (dùng `utest-triage`).

## Workflow

### Step 1: Thu thập input

- Brief cycle (in scope, out of scope, environments)
- Attachments: hình field validation, danh sách lỗi cấm báo
- Cycle trước cùng app (nếu có) để tránh test lại vùng đã ổn
- Yêu cầu của TTL/TE trong chat hoặc announcement

### Step 2: Chốt metadata

| Field | Giá trị |
|-------|---------|
| Cycle | Tên + slug thư mục |
| Level | `Feature` (một vùng) hoặc `Cycle` (toàn bộ) |
| Status | `Draft` đến khi user xác nhận, sau đó `Approved` |
| Version | `1.0`, tăng khi sửa |
| Owner | Tên user hoặc `QA` |

### Step 3: Scope

- **In scope:** hành vi, màn hình, luồng cụ thể — lấy từ brief
- **Out of scope:** liệt kê rõ và **lý do** (field validation, accessibility,
  usability, security, third-party, môi trường không có)
- **Giả định và câu hỏi mở:** mỗi câu hỏi phải được trả lời trước khi plan
  rời `Draft`

### Step 4: Rủi ro và ưu tiên

- Điều gì quan trọng nhất: đăng nhập, thanh toán, dữ liệu người dùng, luồng chính
- Điều gì dễ vỡ: vùng vừa thay đổi, tích hợp bên thứ ba, vùng từng có bug
- Gán P0–P3 (Critical→P0, High→P1, Medium→P2, Low→P3)

### Step 5: Chiến lược test

- Kiểu: functional, regression, smoke, exploratory
- Cách làm: **manual trên device thật** (uTest không cho automation)
- Thứ tự: smoke trước, regression sau, exploratory cuối
- Phân bổ thời gian theo cửa sổ cycle

### Step 6: Bản đồ vùng và environment

**Environment Matrix** (bắt buộc):

| Environment | Thiết bị | OS | Trình duyệt | Mạng | Ưu tiên |
|-------------|----------|----|-------------|------|---------|

**Coverage Map:**

| Vùng | Trong scope? | Test case | Trạng thái | Ghi chú |
|------|--------------|-----------|-----------|---------|

**Gaps:** vùng trong scope nhưng chưa có test case — liệt kê tên + ưu tiên.
Không tự bịa ID.

### Step 7: Kế hoạch bằng chứng

Với mỗi vùng, ghi rõ cần thu gì:

| Loại | Yêu cầu |
|------|---------|
| Screenshot | Khoanh đỏ vùng lỗi |
| Video | Toàn bộ repro, không tiếng ồn |
| Log | `.txt` / `.log` / `.chls` tuỳ cycle, đã blur PII |

### Step 8: Exit criteria

- Số test case phải pass
- Số bug tối đa được nộp (mặc định 3)
- Điều kiện dừng sớm: hết thời gian, mất environment, bị block

### Step 9: Ghi file

```
cycles/<cycle-slug>/test-plan.md
```

Checklist:

- [ ] Có bảng environment matrix
- [ ] Out of scope có lý do
- [ ] Mỗi vùng in-scope được map tới test case hoặc ghi là gap
- [ ] Có kế hoạch bằng chứng
- [ ] Có exit criteria
- [ ] Không mâu thuẫn với AGENTS.md (không mua hàng, không field validation, ≤3 bug)

## Output Location

`cycles/<cycle-slug>/test-plan.md`

## Constraints

- Không tạo file test case trong skill này, chỉ liệt kê kịch bản dự kiến.
- Không đề xuất automation, MCP, hay proxy tool nếu cycle không yêu cầu.
- Không bịa số liệu coverage; ghi `chưa test` khi chưa test.
- Không commit/push khi chưa được user đồng ý.
