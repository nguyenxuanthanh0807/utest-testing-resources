# Bug #7339772 — Agenda shows news instead of events

> ✅ **APPROVED** · Cycle #568581 · Build 5

## Form Fields (theo issue trên uTest)

| Field | Value |
|---|---|
| **Issue ID** | `#7339772` |
| **Title** | `Windows 11 - Agenda - Shows news not events` (43 ký tự) |
| **Status** | **Approved** (duyệt 16/12/2026 02:57) |
| **Value** | somewhat valuable |
| **Type** | Functional |
| **Frequency** | Every Time |
| **Severity / Priority** | Medium |
| **Source** | Exploratory (báo qua nút **Report Issue** của cycle) |
| **Environment** | Windows 11 Home - Chrome |
| **Build** | 5 |
| **Reported** | 15/12/2026 |

## Khu vực

Kering corporate site (`https://www.kering.com/en/`) → **Sustainability** → block **Agenda**
→ nút **SEE MORE** → trang Agenda.

## Mô tả (tóm tắt lại từ issue)

- **Expected:** Trang **Agenda** hiển thị danh sách **events** (sự kiện) đúng như tên gọi và
  như block Agenda giới thiệu.
- **Actual:** Trang Agenda hiển thị **news** (tin tức) thay vì events.
- **Reproducibility:** Every Time.

## Ghi chú

- Đây là bug duy nhất báo trong cycle (giới hạn tối đa 3 bug; cycle chỉ cần 1 bug approved).
- Nội dung issue gốc đầy đủ (steps, attachments) nằm trên uTest:
  `https://platform.utest.com/testcycles/568581/issues/7339772`
- Khi report, uTest hiển thị cảnh báo "Do not report duplicates" với 9 issue tương tự —
  issue vẫn được TTL duyệt **Approved**, không cần làm gì thêm.
- Không report thêm bug nào khác để tránh duplicate/reject.

## Liên quan tới test case #12641992

Bug được tìm thấy khi chạy **step 7 — Sustainability** (comment: "Click SEE MORE in the Agenda
block"). Test case đã submit với Results `Passed`, Time Spent `02:00`, Status `Pending`.
