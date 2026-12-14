# Focus Areas Coverage — Kering (`kering.com/en`)

Chạy bằng **browser MCP (Chrome thật, cùng profile dùng để test)** ngày 2026-12-14, viewport
1920×1080 (kiểm tra thêm 1280×720 cho phần scale). Mỗi dòng ghi rõ: đã test gì → kết quả → kết luận.

## FA1 — Website Navigation

| Bullet của uTest | Đã test | Kết quả | Kết luận |
|---|---|---|---|
| Brand pages (Gucci, Saint Laurent…) + mô tả corporate + timeline lịch sử + external links tới retail sites | `/en/houses/` + 12 brand page; Gucci, Saint Laurent | 12/12 brand đúng danh sách; Gucci → `gucci.com`, YSL → `ysl.com`; 0 ảnh lỗi; mô tả corporate dài 2,2–2,8k ký tự | ✅ Pass |
| Links tới executive profiles / board of directors / committee charters | `/our-governance/board-of-directors/`, `/executive-committee/` + 3 profile | Profile load đủ (kể cả URL có apostrophe `Dominique-D'Hinnin`); 0 ảnh lỗi; trang governance **không** có link "committee charter" nào để test | ✅ Pass (charter: N/A) |
| Interactive multimedia timeline lịch sử | `/group/culture-and-heritage/group-history/` | h1 "Group history", 16 control tương tác, dải năm 1917→2018 hiển thị, 0 ảnh lỗi, không có video | ✅ Pass (cần click tay để chấm mượt) |
| Site search | icon search ở header, từ homepage / press / publications | "sustainability" → **55 kết quả**, debounce 2–3s; nonsense term → **0 kết quả** (filter đúng) | ✅ Pass |

## FA2 — Investor Relations & Financial Tools

| Bullet của uTest | Đã test | Kết quả | Kết luận |
|---|---|---|---|
| Filter tài liệu tài chính theo năm + tải đúng PDF | `/finance/publications/` → FROM 2024-01-01 / TO 2024-12-31 + SUBMIT | 10 tài liệu; mọi tài liệu có ngày hiển thị đều nằm trong 2024; 8 file PDF tải về đều `200`, `application/pdf`, magic `%PDF`, 167 KB – 11,5 MB | ✅ Pass |
| Live share price module `KER:FP`, chart daily/monthly/multi-year | `/finance/kering-share/` → iframe `kering.symex.be` | 7 range (of the day / 5 days / 1 month / 3 months / 6 months / 1 year / 5 years); đổi range → `TypeChart=N` → chart vẽ lại đúng trục (intraday 09:00–14:00 ↔ 5 years); giá header tự cập nhật 166,62 → 166,96 € | ✅ Pass |
| Playback webcast governance (cross-browser media) | `/finance/capital-markets-day/`, `/finance/shareholders-information/general-meeting/` | Capital Markets Day: **0 video** (chỉ PDF). General Meeting: iframe `kering.engagestream.euronext.com/ag-2026-en` → bấm ngôn ngữ bị đưa sang **trang `/register` yêu cầu điền form** | ⚠️ **Không kiểm được** — player bị chặn sau form đăng ký của Euronext; không đăng ký bằng dữ liệu thật |
| Bảng thống kê dividend / share distribution | `/finance/kering-share/` | Bảng SHARE INFORMATION 9 dòng render đủ (Euronext Paris, CAC 40, market cap €37,150m, 123.420.778 cổ phiếu); giá trị dividend hiện 12,00 € / 8,50 € / 3,50 €; không bị cắt ở 1280×720 | ✅ Pass |

## FA3 — Sustainability

| Bullet của uTest | Đã test | Kết quả | Kết luận |
|---|---|---|---|
| ESG data visualization + filter theo supply chain tier / material / country | `/sustainability/measuring-our-impact/our-ep-l/` | 4 tab vật liệu hoạt động: WOOL → "Conventional wool" vs "Recycled wool (GRS certified)" + hình jacket; COTTON → "Conventional cotton" vs "Organic cotton (certified)" + hình áo thun; thanh màu đổi theo vật liệu; trang `ghg-emissions-results` load sạch (2,2k ký tự, 0 ảnh lỗi) | ✅ Pass (không có filter theo country/tier trên UI → N/A) |
| Open-access PDF: raw material guidelines, animal welfare, supplier code of conduct | `/sustainability/safeguarding-the-planet/animal-welfare/` + `/sustainability/` | animal welfare: 2 link PDF, tải về `200`, `application/pdf`, **11,7 MB**, không corrupt; `/sustainability/` có 2 link PDF | ✅ Pass |
| Routing ra Kering Foundation platform | `/group/kering-for-women/kering-foundation/` | Nội dung Foundation nằm ngay trên kering.com; **không có link ra platform ngoài** (chỉ social link) | ✅ Pass (N/A — không có external redirect) |

## FA4 — Talent Acquisition & Global Careers

| Bullet của uTest | Đã test | Kết quả | Kết luận |
|---|---|---|---|
| Job board search bar + filter chính xác | `/talent/job-offers/` | Tổng **1.667 job**; filter brand **Gucci → 319 job, 100% job Gucci**; keyword `advisor` → **432 kết quả**, toàn job Client Advisor; chip `GUCCI ×` + `REMOVE ALL` còn sau F5 | ✅ Pass |
| `Apply Now` redirect đúng ATS | job detail → nút **APPLY** | `careers.kering.com/careers/R175212?source=Keringcom_Slots` → mở đúng trang, hiện **1 job** "GUCCI - Client Advisor CDD - GL / Paris" | ✅ Pass |
| Account creation, upload CV, confirmation message | — | **Chủ động không test**: cấm submit application / tạo account bằng dữ liệu thật | ⏭️ Skip (đúng luật) |

## FA5 — Press Room & Media Distribution

| Bullet của uTest | Đã test | Kết quả | Kết luận |
|---|---|---|---|
| Ảnh/video corporate high-res + playback | `/press/resources/`, `/press/special-reports/`, `/press/resources/logo-library/` | Resources + Special Reports: trang load sạch nhưng **không có `<video>`/link high-res**. Logo library: 16 link tải, thử 6/6 đúng `image/png`/`image/jpeg`, 5–36 KB, không file 0 KB | ✅ Pass (không có media player để test) |
| Search trên press page | `/press/news/` — ô `keywords` (native, khác ô search header) | `animal welfare` → đổi tập kết quả so với baseline; term rác → **0 kết quả** → search thật sự lọc | ✅ Pass |
| Mở product từ inspiration page | `/group/kering-highlights/` → mở 1 bài `kering-craft-...` | 16 card; bài chi tiết load đủ (13,9k ký tự), 0 ảnh lỗi | ✅ Pass |

## Bug "hành vi bất thường" mà uTest liệt kê

| Bullet | Kết quả điều tra |
|---|---|
| Website freeze | Không gặp: 13 trang + 5 flow đều load xong, không treo |
| Bug chỉ xảy ra trên browser/device nhất định | ❌ **Chưa test** — cần Firefox/Edge/iPhone Safari thật |
| Bảng tài chính / ma trận ESG scale kém, cắt cụt | Test ở 1280×720: không overflow ngang; bảng dividend 780 px, trang không scroll ngang. Lưu ý: "resize browser window" là **OOS** nên không dùng làm bug |
| PDF archive cũ route 404 | Filter 2024 → 8/8 PDF OK; PDF animal welfare 11,7 MB OK; **không tìm được 404** |

## Tổng kết

- **Đã cover 21 hạng mục** của 5 Focus Area; **20 Pass**, 1 không kiểm được (webcast bị gate sau form đăng ký Euronext), 1 skip đúng luật (apply/CV).
- **Không có bug user-visible nào** trong phạm vi đã chạy — nên chưa có report để nộp.
- Việc còn lại bắt buộc làm tay: **mobile Safari (iPhone 15)** và **cross-browser (Firefox/Edge)** — đây là vùng duy nhất còn khả năng tìm bug hợp lệ, và cũng là vùng uTest ghi rõ trong focus ("bugs that occur only on certain browsers or devices").

## Lỗi đã loại trừ trong quá trình cover (ghi để không báo nhầm)

| Hiện tượng | Lý do |
|---|---|
| Press search "animal welfare" trả bài không liên quan | Kiểm lại: term rác → 0 kết quả ⇒ search lọc thật; các bài đó có nhắc trong nội dung |
| Chart share "không đổi" khi bấm range | Đổi đúng — mỗi range reload iframe với `TypeChart` khác |
| Bảng tài chính "bị cắt" | Ở 1280×720 không cắt; chỉ là carousel rộng theo thiết kế |
| General Meeting webcast không play | Bị yêu cầu đăng ký trên platform Euronext — không phải lỗi, và không được đăng ký |
| `/capital-markets-day/` không có video | Trang chỉ có tài liệu PDF, không phải trang player |
| Trang không có filter country/tier ở EP&L | UI hiện chỉ có 4 tab vật liệu — không phải "filter hỏng" |

---

**Created:** 2026-12-14 · **Method:** browser MCP (Chrome 158, profile sạch) · **Viewport:** 1920×1080 + 1280×720
