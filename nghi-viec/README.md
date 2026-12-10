# Nghỉ việc & Bảo hiểm thất nghiệp (BHTN)

> Thư mục lưu toàn bộ thông tin cần cho việc nghỉ việc và làm hồ sơ hưởng trợ cấp thất nghiệp.
> Cập nhật: 10/12/2026 — đã gộp các điểm mới Hằng gửi (làm online qua VNeID, khai báo tìm việc hàng tháng online).

---

## Trạng thái

| Mục | Trạng thái |
|---|---|
| Ngày chấm dứt HĐLĐ | ____ / ____ / ______ |
| Hạn nộp hồ sơ BHTN | ____ / ____ / ______ (trong 3 tháng kể từ ngày chấm dứt HĐLĐ) |
| Hồ sơ BHTN | ⬜ Chưa nộp · 🟨 Đang chuẩn bị · 🟩 Đã nộp |
| Quyết định hưởng TCTN | ⬜ Chưa có · 🟩 Đã có (Số QĐ: __________) |
| Khai báo tìm việc tháng 1 | ⬜ Chưa · 🟩 Xong — ngày hẹn: __________ |
| Khai báo tìm việc tháng 2 | ⬜ Chưa · 🟩 Xong — ngày hẹn: __________ |
| Khai báo tìm việc tháng 3 | ⬜ Chưa · 🟩 Xong — ngày hẹn: __________ |

---

## Các file trong thư mục này

| File | Dùng để |
|---|---|
| **`huong-dan-bhtn.md`** | ⭐ Hướng dẫn đầy đủ: điều kiện, hồ sơ, 2 quy trình online (nộp hồ sơ + khai báo hàng tháng) |
| `links.md` | Link video hướng dẫn Hằng gửi + cổng dịch vụ công chính thức |
| `images/` | Ảnh hướng dẫn Hằng gửi (chụp từ TTDVVL & BHXH TP.HCM) |
| `ho-so-ca-nhan/` | Giấy tờ cá nhân (sổ BHXH, quyết định thôi việc…) — **không commit lên Git** |

---

## 2 điểm mới so với file note cũ

| # | Note cũ | Cập nhật (12/2026) |
|---|---|---|
| 1 | Phải ra Trung tâm Dịch vụ việc làm nộp hồ sơ trực tiếp | ✅ Nộp được **online qua app VNeID** (định danh mức 2) → Cổng Dịch vụ công quốc gia `dichvucong.gov.vn` |
| 2 | Mỗi tháng phải lên Trung tâm Dịch vụ việc làm khai báo tìm việc mới được nhận tiếp tiền | ✅ Khai báo **online** được luôn, vẫn trong **3 ngày làm việc** quanh ngày hẹn ghi trong Phụ lục quyết định |

> Căn cứ: Nghị định **374/2025/NĐ-CP** (hiệu lực 01/01/2026) — Điều 21 cho phép thông báo tìm kiếm việc làm hằng tháng **trực tiếp hoặc qua Cổng Dịch vụ công Quốc gia**.

---

## Checklist giấy tờ cần chuẩn bị

- [ ] CCCD gắn chip (còn hạn) + tài khoản VNeID đã **định danh mức 2**
- [ ] Sổ BHXH (bản gốc) hoặc xác nhận thời gian đóng BHXH/BHTN
- [ ] Quyết định thôi việc / Thông báo chấm dứt HĐLĐ (bản chụp rõ, không mờ)
- [ ] Số tài khoản ngân hàng **chính chủ** (trùng tên trên CCCD)
- [ ] Số điện thoại đang dùng (nhận SMS kết quả)
- [ ] Ảnh chụp chữ ký trên nền trắng (để chèn vào Mẫu 24 khi khai báo hàng tháng)

---

## Mốc thời gian quan trọng

| Mốc | Thời hạn | Ghi chú |
|---|---|---|
| Nộp hồ sơ hưởng TCTN | **3 tháng** kể từ ngày chấm dứt HĐLĐ | Quá hạn = mất quyền hưởng đợt này |
| Trung tâm xử lý | **20 ngày làm việc** | Kết quả trả qua Cổng + SMS |
| Nhận tiền tháng đầu | **5 ngày làm việc** sau khi có quyết định | Chuyển khoản vào STK đã khai |
| Khai báo tìm việc hàng tháng | **3 ngày làm việc** theo ngày hẹn trong Phụ lục | Trễ = mất tiền tháng đó |
| Bị chấm dứt hưởng | Không khai báo **3 tháng liên tục** | Mất toàn bộ phần còn lại |

---

## Việc cần làm ngay

1. [ ] Cài app **VNeID**, kiểm tra đã định danh mức 2 chưa
2. [ ] Xin công ty: quyết định thôi việc + chốt sổ BHXH (chụp rõ nét)
3. [ ] Lưu ảnh hướng dẫn của Hằng vào `images/`
4. [ ] Đọc `huong-dan-bhtn.md` trước khi nộp
5. [ ] Nộp hồ sơ online trong 3 tháng kể từ ngày nghỉ
6. [ ] Khi có quyết định: ghi **ngày hẹn khai báo từng tháng** vào bảng Trạng thái ở trên + đặt nhắc lịch điện thoại

---

## ⚠️ Bảo mật

- **Không** đưa ảnh CCCD, sổ BHXH, số tài khoản, quyết định cá nhân lên Git/GitHub.
- Giấy tờ cá nhân để trong `ho-so-ca-nhan/` (đã ignore trong `.gitignore`).
- Ảnh hướng dẫn trong `images/` chỉ nên là ảnh chụp màn hình hướng dẫn, **không có thông tin cá nhân**.
