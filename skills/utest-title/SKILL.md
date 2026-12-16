---
name: utest-title
description: Write and validate uTest bug titles within an 80-character budget. Includes the character-budget formula, per-device/per-area limits, shortening order, and approved real-world examples.
---

# Skill: uTest Bug Title — ngân sách 80 ký tự

**Kích hoạt:** Mỗi khi viết hoặc soát **Issue Title** trong form "Report Issue" của uTest.

---

## 0. Ba tầng giới hạn — đừng nhầm

| Tầng | Giới hạn | Ý nghĩa |
|------|----------|---------|
| Form uTest (`titleInput` maxlength) | **100** | Trần kỹ thuật — không bao giờ nên chạm tới |
| **Target của skill này** | **80** | Ngưỡng thực dụng: đủ chỗ cho Area + mô tả rõ ràng |
| Checklist Academy (một số cycle) | 50 | Chỉ áp dụng khi overview/cycle ghi rõ ≤50 |

**Vì sao 80 là hợp lý:**

- Bug `7335267` — title **88 ký tự** — đã được **Approved**
- Bug `7339285` — title **92 ký tự** — được uTest chấp nhận
- Form cho tới **100 ký tự**

→ Mặc định nhắm **≤ 80**. Nếu cycle ghi rõ 50 thì theo cycle.

---

## 1. Format bắt buộc

| Loại thiết bị | Format |
|---------------|--------|
| PC / Laptop | `Operating System - Area - Issue Description` |
| Mobile / Tablet | `Device Name - Area - Issue Description` |

**Dấu phân cách:** ` - ` (space + gạch nối + space). Không dùng `|`, `:`, `→`, `/`.

**Ví dụ đúng:**

```
Windows 11 - Finance - Shareholders contacts opens a 404 page
iPhone 15 - Coupons - Categories do not respond
```

---

## 2. Công thức ngân sách ký tự

```
len(Issue) ≤ 74 − len(Device) − len(Area)
```

Vì: `len(Device) + 3 + len(Area) + 3 + len(Issue) ≤ 80`

### Bảng tra nhanh

| Device (len) | Area 3 (PDP) | Area 4 (Shop/Cart) | Area 6 (Search) | Area 7 (Coupons) | Area 8 (Checkout) |
|---|---|---|---|---|---|
| iPhone 15 (9) | **62** | **61** | **59** | **58** | **57** |
| Windows 11 (10) | **61** | **60** | **58** | **57** | **56** |
| iPad Pro 12.9 (13) | **58** | **57** | **55** | **54** | **53** |
| Samsung Galaxy S23 (18) | **53** | **52** | **50** | **49** | **48** |

**Cách đọc:** hàng `Windows 11` + cột `Search` = **58** → phần Issue Description được tối đa 58 ký tự.

---

## 3. Thứ tự rút gọn (khi vượt 80)

Làm theo đúng thứ tự, dừng ngay khi đã ≤ 80:

1. **Đổi Area sang tên ngắn nhất vẫn đúng nghĩa**
   - `Product Details Page` → `PDP`
   - `Navigation Flow` → `Navigation`
   - `Registration Flow` → `Sign up`
   - `Search Results Page` → `Search`
2. **Bỏ mạo từ và tính từ thừa** — `The`, `a`, `an`, `currently`, `still`, `again`
3. **Giữ lại: DANH TỪ CHÍNH + KHUYẾT ĐIỂM**
   - `Back button` + `stays, not working`
   - `Shareholders contacts` + `opens a 404 page`
4. **Đổ chi tiết vào body** — title chỉ cần đủ để nhận diện bug, không cần đủ để tái hiện
5. **KHÔNG viết tắt khó hiểu** — `BB stays on Shop pg`, `PDP→Shop btn stuck` là sai

---

## 4. Ví dụ ĐẠT (bug thật, đã đếm chính xác)

```
✓ Windows 11 - Agenda - Shows news not events                                (43)
✓ iPhone 15 - Coupons - Categories do not respond                            (47)
✓ Windows 11 - Activities - Search Hanoi shows Hue                           (48)
✓ iPhone 15 - Shop - Unresponsive back button stays on Shop page             (62)
✓ Windows 11 - OTP Verification - Expired OTP code is still accepted         (66)
✓ Windows 11 - PLP - Product images not displaying for specific products     (70)
```

**Trường hợp vượt 80 nhưng vẫn được duyệt** (dùng khi không thể cắt thêm mà vẫn rõ nghĩa):

```
~ iPhone 15 - Flight search - Wrong warning message displayed during
  a "Multi-city" search                                                      (88)  Approved
```

---

## 5. Ví dụ SAI

```
✗ Back button stays on Shop page
  → thiếu Device + Area

✗ iPhone 15 - Shop - The back button remains displayed in the header next to
  the menu icon after returning from the product details page
  → 121 ký tự, phải cắt còn ≤ 80

✗ iPhone 15 - Shop - BB stays on Shop pg
  → viết tắt khó hiểu

✗ iPhone 15 - Cart - Developer must hide the back button
  → mô tả GIẢI PHÁP, không mô tả triệu chứng

✗ Windows 11 - Finance - 404
  → quá ngắn, không nhận diện được bug
```

---

## 6. Bảng Area ngắn ↔ dài

| Nên dùng | Tránh dùng |
|---|---|
| `PDP` | `Product Details Page` |
| `Search` | `Search Results Page` |
| `Navigation` | `Navigation Flow` |
| `Sign up` | `Registration Flow` |
| `Cart` | `Shopping Cart Page` |
| `Checkout` | `Checkout Process` |
| `Publications` | `Financial Publications Library` |

---

## 7. Checklist trước khi paste vào form

- [ ] Đúng format `Device - Area - Issue` (hoặc `OS - Area - Issue` cho PC)
- [ ] **≤ 80 ký tự** (hoặc ≤50 nếu cycle ghi rõ)
- [ ] Đã **đếm bằng lệnh/tool**, không đoán bằng mắt
- [ ] Không viết tắt khó hiểu
- [ ] Mô tả **triệu chứng**, không mô tả giải pháp
- [ ] Chi tiết đầy đủ nằm trong **body**, không nhồi vào title

---

## 8. Mẹo đếm ký tự

**PowerShell:**

```powershell
'Windows 11 - Agenda - Shows news not events'.Length
```

**JavaScript (Console):**

```js
'Windows 11 - Agenda - Shows news not events'.length
```

**Không dùng** website đếm ký tự online — sẽ gửi nội dung bug ra ngoài.

---

## 9. Quan hệ với `utest-bug-reporting`

| Skill | Phạm vi |
|-------|---------|
| `utest-bug-reporting` | Toàn bộ quy trình report: dup-check, form fields, attachments, pre-submit gate |
| **`utest-title`** (skill này) | Chỉ tập trung **Issue Title** + ngân sách ký tự |

Khi viết report đầy đủ: chạy `utest-bug-reporting` trước, dùng skill này cho mục **Title**.
