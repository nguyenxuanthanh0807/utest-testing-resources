# uTest Triage — `utest-triage`

Quyết định một hiện tượng quan sát được **có nên báo bug trên uTest hay không**, và
nếu có thì xếp vào loại nào. Chạy skill này **trước** `utest-bug-reporting`.

Bản adapt từ `test-triage` của NUS QA template. Bỏ phần heal automation (uTest không
có automation), giữ lại phần giá trị nhất: **phân loại và chặn báo sai**.

## When to Use

- Vừa thấy một hành vi lạ trong lúc test và chưa chắc có phải bug
- User nói "cái này có báo được không", "phân loại lỗi này", "triage"
- Đã có bug draft và cần kiểm tra trước khi submit

Không dùng cho: viết nội dung bug report đầy đủ (dùng `utest-bug-reporting`).

## Workflow

### Step 1: Tái hiện

- Thử lại **ít nhất 2 lần** trên cùng environment
- Ghi lại: số lần thử, số lần tái hiện, điều kiện khác nhau (mạng, tài khoản, dữ liệu)
- Nếu **không tái hiện được sau 2 lần** → **không báo** (AGENTS.md)

### Step 2: Phân loại

| Loại | Dấu hiệu | Hành động |
|------|----------|-----------|
| **Product bug** | App làm sai so với kỳ vọng, dữ liệu và môi trường bình thường | Báo bug |
| **Environment** | Timeout hàng loạt, sai host, hết phiên, deploy đang chạy | Không báo, ghi chú, thử lại sau |
| **Dữ liệu / tài khoản** | Tài khoản hết hạn, dữ liệu test bị trùng, coupon đã dùng | Không báo, đổi dữ liệu |
| **Mạng** | Chỉ lỗi khi mạng yếu / chuyển 3G-WiFi | Không báo, ghi chú điều kiện |
| **Thiết bị / OS** | Chỉ lỗi trên một model hoặc một bản OS cụ thể | Báo nếu tái hiện ổn định, ghi rõ model + OS |
| **Hành vi đúng thiết kế** | Khớp tài liệu, khớp sản phẩm đang chạy thật | Không báo |
| **Không chắc** | Không phân loại được | **Hỏi TTL/TE**, không đoán |

### Step 3: Cổng out-of-scope

Kiểm tra với danh sách Out of Scope của cycle. **Không báo** các nhóm sau trừ khi
cycle nói rõ là trong scope:

- Field validation (sai định dạng, thiếu dấu, giới hạn ký tự)
- Accessibility
- Usability / UX
- Security
- Lỗi trên site/app bên thứ ba
- Lỗi chỉ thấy trong log, không thấy trên UI
- Landscape / responsive trên desktop thu nhỏ

### Step 4: Kiểm tra trùng và hạn mức

**Bắt buộc, không được bỏ qua — đây là lý do reject số 1 ở cycle Academy (`DNFI`):**

- **Issues List của cycle** trên uTest: `https://platform.utest.com/testcycles/<CYCLE_ID>/issues`
  → search theo danh từ chính của hiện tượng, Ctrl+F, quét **hết các trang**, đọc cả issue đã
  `Rejected` / `Rejected (DNFI)` / `Rejected (WAD)`
- File local trong `cycles/<cycle>/bug-*/report.md` (tránh tự trùng với chính mình)
- Đã đạt **3 bug** của cycle chưa? (AGENTS.md)
- Đã từng nộp bug này cho cycle khác chưa?

Quy tắc: trùng nguyên văn hoặc cùng root cause → **+1 (confirm)** issue đó và ghi ID vào Actual
Result, **không** tạo issue mới. Biến thể cùng bug ở trang khác = **permutation = không báo**.

Nếu trùng hoặc vượt hạn mức → **không báo thêm**.

### Step 5: Nếu báo — chốt metadata

| Field | Cách chọn |
|-------|-----------|
| **Type** | Crash / Functional / Performance / Visual / Content |
| **Frequency** | Khớp tỉ lệ thật: Every Time (3/3), Occasionally (2/3), Hardly Ever (1/3), Once |
| **Priority** | Critical (chặn hoàn toàn) / High (chặn luồng chính) / Medium (có workaround) / Low (thẩm mỹ) |
| **Source** | Structured (theo test case) / Exploratory (tự do) |

Title: `Device - Area - Issue` — **≤ 50 ký tự**, đếm ký tự trước khi nộp.

### Step 6: Kiểm tra bằng chứng

- [ ] Screenshot có khoanh đỏ vùng lỗi
- [ ] Video quay đủ repro, không tiếng ồn
- [ ] Log đúng định dạng cycle yêu cầu
- [ ] PII đã blur ở **cả 3** file (email, tên, SĐT, địa chỉ, ảnh)
- [ ] Không có chữ "test" / "qa" / "tester" trong tên, comment, nội dung

### Step 7: Kết luận

Trả về một trong hai:

```
BÁO BUG
- Type / Frequency / Priority / Source
- Title (≤50 ký tự, đã đếm)
- Lý do trong scope
- Bằng chứng còn thiếu
```

```
KHÔNG BÁO
- Lý do (loại nào ở Step 2 hoặc out-of-scope nào ở Step 3)
- Nếu do môi trường: điều kiện thử lại
```

## Constraints

- Không bao giờ hạ mức một bug thật thành "lỗi môi trường" khi chưa có bằng chứng.
- Không báo bug chỉ để đủ số.
- Không sửa lại hiện tượng cho dễ báo (không đổi dữ liệu để lỗi trông rõ hơn).
- Không đoán khi không phân loại được, hỏi TTL/TE.
- Không commit/push khi chưa được user đồng ý.
