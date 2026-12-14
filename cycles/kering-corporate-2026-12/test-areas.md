# Khu vực đã bị chiếm vs còn trống — Kering Cycle #568581

Nguồn: issues list của cycle (`/testcycles/568581/issues`), snapshot **2026-12-14 21:15**, 28 issue.
Cập nhật lại danh sách này **ngay trước khi submit** vì cycle này có ~25 issue mới trong 3 giờ đầu.

> ⚠️ Tỉ lệ reject hiện tại: **13/28** (12 × `DNFI`, 1 × `WAD`). Các nhóm hay bị DNFI:
> link 404, tài liệu/PDF lỗi thời, "page không mở", số job không khớp, tin cũ. **Tránh các nhóm này.**

---

## A. Đã có người báo — KHÔNG báo lại (kể cả biến thể)

### Group
| ID | Status | Hiện tượng |
|---|---|---|
| 7339131 | New | Facebook sharing icon trong News section mở trang lỗi |
| 7339130 | Rejected | link "internal policy" mở 404 |
| 7339093 | Rejected | Founding year hiện 1963 thay vì 1962 |
| 7339117 | New | Ảnh Group page mờ/không load (mobile) |

### Houses
| ID | Status | Hiện tượng |
|---|---|---|
| 7339190 | New | Saint Laurent — brand preview video không play khi chọn |
| 7339070 | New | Pomellato sales page — nội dung trang |
| 7339159 | New | Không scroll được tới search results ở 100% zoom |

### Talent
| ID | Status | Hiện tượng |
|---|---|---|
| 7339161 | New | Số lượng job position hiển thị sai |
| 7339198 | Rejected | South America link ghi 47 job nhưng trang chỉ liệt kê 6 |
| 7339147 | Rejected | APPLY của job Decarbonation mở trang "No results" |
| 7339058 | Rejected | Job card hiện location Trung Đông sai vùng |
| 7339145 | New | Tạo account reload về sign-in |
| 7339174 | New | Ảnh trang Discover "Who we are" bị mờ |

### Sustainability
| ID | Status | Hiện tượng |
|---|---|---|
| 7339214 | New | ESG disclosure page — Filter Search Dropdown không hoạt động |
| 7339160 | Rejected | link "Vestiaire Collective" mở 404 |
| 7339057 | Rejected | Trang "Why develop an EP&L?" không mở được |
| 7339061 | New | Ảnh trên Sustainability content page không click được |

### Finance
| ID | Status | Hiện tượng |
|---|---|---|
| 7339197 | New | Financial Publications — press release mở sai tài liệu |
| 7339123 | Rejected | Articles of association mở PDF cũ (April 2025) |
| 7339054 | Rejected | "Shareholders contacts" DISCOVER mở 404 |

### Press
| ID | Status | Hiện tượng |
|---|---|---|
| 7339136 | Rejected | Logo library — search "Saint Laurent" ra "No result." |
| 7339108 | Rejected | Press News — filter "Last 3 months" hiện tin 2016–2025 |
| 7339202 | New | Press/Search liên quan — mở trang "Page not found" |

### Search / Global UI / Footer
| ID | Status | Hiện tượng |
|---|---|---|
| 7339064 | New | Search trả cùng kết quả cho 2 query khác nhau |
| 7339173 | New | Search — tiêu đề tài liệu hiện "-" |
| 7339168 | New | Ảnh trong search results "fashion" bị mờ |
| 7339116 | New | Privacy Policy — country-specific resident links không mở |
| 7339004 | Rejected | (Android) Footer — social media icons không hoạt động |

**Nhóm cấm dẫm chân (theo cụm):** 404 link chết · PDF/tài liệu lỗi thời · ảnh mờ · số job không khớp · APPLY sai trang · search trùng kết quả · ESG filter dropdown · logo library search · Press News period filter.

---

## B. Còn trống — chưa ai báo, mình đã xác nhận URL chạy được

### Group
- `/en/group/discover-kering/`, `/our-strategy/`, `/kering-at-a-glance/`
- **Timeline lịch sử** `/en/group/culture-and-heritage/group-history/` — chưa ai test interaction
- `/en/group/culture-and-heritage/40-rue-de-sevres/` + subpages (architecture / gardens / spaces)
- `/en/group/kering-for-women/women-in-motion/` (nhiều subpage: festivals, photography, mentorship)
- `/en/group/european-heritage-days/`, `/en/group/ten-years-of-empowering-imagination/`
- Kering Foundation: `/en/group/kering-for-women/kering-foundation/`
- Gợi ý: mở từng subpage, so **mô tả/năm/nhân sự** với nội dung; kiểm tra các nút share/bookmark; kiểm tra next/prev của timeline

### Houses
- 11 brand page **còn lại** (Bottega Veneta, Balenciaga, McQueen, Brioni, Boucheron, Pomellato, DoDo, Qeelin, Ginori 1735, Kering Eyewear, Gucci) — mỗi brand có **preview video riêng** (Saint Laurent đã bị báo → **brand khác là permutation, KHÔNG báo**, trừ khi lỗi khác loại)
- `/en/houses/fashion-and-leather-goods/`, `/en/houses/jewelry/`, `/en/houses/others/` (landing category)
- Link ra site brand (gucci.com, ysl.com, bvlgari…) — kiểm tra **đúng domain** (mình đã test 2, còn 10)

### Talent
- 6 region page: `africa / asia / europe / northern-america / oceania / south-america` (số lượng job đã bị báo → chọn hướng khác)
- 14 brand careers page: `gucci-careers / saint-laurent-careers / bottega-veneta-careers / balenciaga-careers / mcqueen-careers / brioni-careers / boucheron-careers / pomellato-careers / qeelin-careers / dodo-careers / ginori-1735-careers / kering-eyewear-careers / kering-careers`
- `/en/talent/empowering-talent/*` (working-at-kering, managing-dynamic-careers, kering-keys-programs, empowering-young-talent)
- `/en/talent/life-at-kering/*` (các câu chuyện nhân sự)
- Gợi ý: chọn country filter + brand filter cùng lúc, kiểm tra kết quả có thuộc cả 2 điều kiện; sort job list nếu có; mở job detail → kiểm tra nút share/back

### Sustainability
- EP&L subpages: `/our-ep-l/methodology/`, `/our-ep-l/results/`, `/our-ep-l/ghg-emissions-results/`, `/our-ep-l/raw-materials-results/`, `/our-ep-l/ep-and-l-results/`, `/our-ep-l/what-is-an-ep-l/`
- Biodiversity 4 stage: `/biodiversity-strategy/stage-1-avoid/` … `/stage-4-transform/`
- `/mitigating-climate-change/` + `climate-strategy` / `reduce` / `restore-and-regenerate`
- `/safeguarding-the-planet/water-strategy/`, `/regenerative-fund-for-nature/`, `/regenerative-fund-for-nature/faq/`, `/current-projects/`
- `/people-in-the-supply-chain/human-rights-in-the-supply-chain/`, `/preserving-craftsmanship/`, `/women-in-the-supply-chain/`
- `/measuring-our-impact/esg-disclosures/`, `/esg-performance/`
- PDF guidelines: raw materials, supplier code of conduct (animal welfare mình đã test OK)
- Gợi ý: với mỗi trang dữ liệu, đối chiếu **số liệu trên trang vs số trong PDF/impact report**; kiểm tra chart có trục/nhãn/năm; kiểm tra bảng có bị cắt khi cửa sổ hẹp (chỉ ghi nhận, resize là OOS)

### Finance
- `/en/finance/regulated-information/`, `/financial-calendar/`, `/about-kering/breakdown-of-share-capital/`, `/debt-financing-and-other-information/`, `/uk-tax-strategy/`
- `/en/finance/shareholders-information/being-a-shareholder/`, `/general-meeting/` (PDF list — 9 file)
- `/en/finance/capital-markets-day/`, `/capital-markets-day/kering-jewelry-day/`
- `/en/finance/publications/` — filter **BY DOCUMENT** (11 loại) và **BY EVENT**; gợi ý **`webcasts` → hiện 0 tài liệu** (ứng viên bug, chưa ai báo)
- `/en/finance/kering-share/` — bảng dividend history, share performance, custom date range
- Gợi ý: kết hợp filter loại tài liệu + khoảng ngày, đối chiếu số file trả về; kiểm tra tên tài liệu vs nội dung PDF

### Press
- `/en/press/special-reports/` + `/special-reports/finance/`, `/sustainability/`, `/culture-heritage-creativity/`
- `/en/press/resources/` (media kit), `/press/resources/logo-library/` (search đã bị báo → tránh)
- `/en/press/contacts/`
- **TOPIC dropdown** ở Press News (GROUP / HOUSES / TALENT / SUSTAINABILITY / FINANCE / PRESS) — chưa ai báo
- Gợi ý: chọn TOPIC rồi kiểm tra kết quả có đúng chủ đề; kiểm tra số lượng vs danh sách

### Global UI / Navigation
- **Language switcher ở trang con** — ở `/en/finance/publications/`, switcher chỉ trỏ `/fr/`, `/it/`, `/cn/`, `/jp/` (trang chủ) → mất ngữ cảnh (ứng viên bug, chưa ai báo)
- `/en/sitemap/` — 117 link nội bộ, mình đã quét: **0 link chết** → đừng tốn thời gian
- Footer: `/en/legal/`, `/en/credits/`, `/en/legal/unsubscribe-form/`, `/en/legal/third-party-privacy-policy/`, `/en/legal/recruitment-privacy-policy/`
- Search overlay: sort **BY DATE**, filter **BY SECTION** kết hợp 2 section, kết quả dài (55 → 42)

---

## B2. Đã quét bằng MCP ngày 14/12 — SẠCH, đừng quay lại

| Vùng | Đã kiểm | Kết quả |
|---|---|---|
| Publications — **11 loại tài liệu** | Bật từng loại + SUBMIT, đối chiếu file trả về | `press release` 8 · `financial documents/urd` 8 · `presentations` 8 · `webcasts` **0** · `comparative information` 1 · `results` 7 · `sales` 5 · `roadshow/CMD` 7 · `other operations` 8 · `houses news` 8 · `esg` 8 → filter chạy đúng, file khớp loại. `webcasts` = 0 là do **không có tài liệu loại này** (trang CMD/GM chỉ có PDF), không phải lỗi |
| Publications — phân trang | So `/publications` vs `?page=2` | Cả hai trả **cùng 8 tài liệu**; không có pager (`› »` là nút của date-picker). Đây là **pattern thiết kế giống Press News**: mặc định 8 mới nhất + filter để lọc. Không đủ mạnh để báo |
| Press News — **TOPIC (thematics)** | Bật TOPIC → chọn `finance` | Hoạt động: URL `?thematics=finance`, danh sách đổi sang tin tài chính. Sạch |
| EP&L data pages | `/results/`, `/ghg-emissions-results/`, `/raw-materials-results/`, `/ep-and-l-results/` | Chart SVG render (11–31 chart/trang), **0 ảnh lỗi**, số liệu có mặt. Bảng breakdown GHG: 45.2+18.4+7.6+9.8+17.3+0.9+0.9 = **100.1%** (sai số làm tròn, không báo) |
| Language switcher | `/en/finance/publications/` | Switcher chỉ trỏ `/fr/`, `/it/`, `/cn/`, `/jp/` = **trang chủ**, mất ngữ cảnh trang đang xem. Đây là **ứng viên còn lại**, nhưng rủi ro "by design" |

> Kết luận sau khi quét: **không tìm được bug mới đủ mạnh** trong các vùng tĩnh. Các lớp bug còn lại
> là loại **phải tương tác/so sánh bằng mắt** → cần bạn test tay (mục C).

---



## C. Chọn test gì tiếp — cần test TAY (MCP không chấm được)

> **Cập nhật 14/12 22:00:** các vùng đã quét sạch bằng MCP nằm ở mục B2. Dưới đây là loại bug
> **phải so sánh bằng mắt / đối chiếu 2 nguồn số liệu / kiểm tra nội dung đúng-sai** — MCP không
> tự kết luận được.

| Ưu tiên | Vùng | Việc cụ thể | Vì sao |
|---|---|---|---|
| 1 | Sustainability | Mở `impact-report` 2025 (PDF) rồi so **từng con số** trên `/our-ep-l/ep-and-l-results/` và `/ghg-emissions-results/` với PDF (tổng tCO₂e, % theo tier) | Focus area ghi "accuracy of statistical tables"; chưa ai báo; MCP chỉ thấy số có mặt |
| 2 | Finance | `/finance/kering-share/` — bảng dividend lịch sử: so với thông cáo "Interim dividend" trong Publications; thử custom date range 1995→2026 | Chưa ai báo |
| 3 | Global | Language switcher ở 5 trang con (`/finance/publications/`, `/press/news/`, `/sustainability/`, `/talent/job-offers/`, 1 brand page) | Ứng viên còn lại; cần chứng minh tính hệ thống |
| 4 | Talent | Filter **country + brand cùng lúc** (vd. France + Gucci) → đối chiếu từng job có đúng quốc gia/brand | Số job đã bị báo → chỉ báo lỗi **thuộc tính**, không báo lỗi đếm |
| 5 | Press | `/press/special-reports/*` (finance / sustainability / culture) — mở từng report, kiểm tra ảnh/PDF | Chưa ai báo |
| 6 | Houses | 10 brand page còn lại: mô tả corporate + link ra site brand đúng brand không | Chưa ai báo (tránh phần video đã bị báo) |


---

## D. Trước khi bấm Report Issue — 3 phút

1. Mở `/testcycles/568581/issues`
2. Nhìn pager `‹ 1 2 ›` — chỉ 2 trang, quét hết
3. Ctrl+F theo từ khoá hiện tượng của mình (`video`, `filter`, `404`, `count`, `image`, `search`…)
4. Nếu trùng → **+1** issue đó và ghi ID vào Actual Result của step test case
5. Ghi hiện tượng vào `run-log.md` mục **Findings Log** trước khi quyết định báo

---

**Snapshot:** 2026-12-14 21:15 · **Nguồn:** issues list cycle #568581 (MCP browser)
