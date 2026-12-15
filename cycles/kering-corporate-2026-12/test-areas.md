# Khoanh vùng test — chỗ nào CÒN TRỐNG (cycle #568581)

Cập nhật **15/12/2026** theo issues list mới nhất: **47 issue** (chi tiết: `issues-snapshot.md`).
Mục đích: test mà **không trùng** và **không rơi vào nhóm bị reject**.

---

## 1. CẤM CHẠM — đã bị reject, báo lại là mất công

| ID | Status | Vùng / hiện tượng |
|---|---|---|
| 7339214 | Rejected (WAD) | ESG disclosure — filter search dropdown |
| 7339650 | New (cùng chỗ) | ESG disclosure filter — **đang bị báo lại, chắc chắn WAD** |
| 7339168 | Rejected (WAD) | Ảnh mờ trong search results |
| 7339004 · 7339292 | WAD · New | Footer TikTok icon |
| 7339160 | Rejected (DNFI) | Link "Vestiaire Collective" 404 |
| 7339130 | Rejected (DNFI) | Link "internal policy" 404 |
| 7339123 | Rejected (DNFI) | Articles of association mở PDF cũ |
| 7339054 | Rejected (DNFI) | "Shareholders contacts" 404 |
| 7339057 | Rejected (DNFI) | Trang "Why develop an EP&L?" không mở |
| 7339108 | Rejected (DNFI) | Press News — filter "Last 3 months" |
| 7339136 | Rejected (DNFI) | Press Logo library — search "Saint Laurent" |
| 7339093 | Rejected (DNFI) | Founding year 1963 vs 1962 |
| 7339198 · 7339147 · 7339058 | Rejected (DNFI) | Talent — số job / APPLY no results / location sai vùng |
| 7339108 · 7339627 · 7339393 | — | 404 lẻ trên roadmap / nút PDF report |

**Quy tắc rút ra:** nhóm **404 lẻ · tài liệu cũ · "page không mở" · đếm job · ảnh mờ · icon mạng xã hội**
→ bỏ qua ngay, không test tiếp.

## 2. ĐÃ BỊ CHIẾM — không báo lại (kể cả biến thể)

| Khu vực | ID (status) |
|---|---|
| **Group** | 7339131 (New) Facebook share icon · 7339299 (New) "Kering at a glance" thiếu ở landing · 7339267 (New) Group history white space · 7339439 (New) Foundation tự chuyển EN→FR |
| **Houses** | 7339190 (**Approved**) Saint Laurent video · 7339366 (New) Qeelin logo X · 7339070 (Pending) Pomellato content không phải tiếng Anh · 7339159 (**Approved**) không scroll ở 100% zoom |
| **Talent** | 7339161 (**Approved**) số job · 7339223 (New) filter ngừng hoạt động sau reset · 7339145 (Pending) account creation · 7339174 (**Approved WNF**) ảnh mờ |
| **Sustainability** | 7339676 (New) search sidebar đè nội dung EP&L · 7339544 (New) trùng "Sustainability Lead" · 7339448 (New) typo "whithin" · 7339061 (Pending) ảnh không click được |
| **Finance** | 7339197 (**Approved**) sai tài liệu · 7339322 (New) dividend text vs chart · 7339304 (New) webcast dates · 7339285 (New) webcast access denied · 7339372 (New) Regulated info filter |
| **Press / News** | 7339361 (New) Press News back button loop · 7339436 (New) Instagram/YouTube handle · 7339393 (New) nút PDF 404 |
| **Search / Global** | 7339202 (**Approved**) trang "Page not found" · 7339173 (**Approved**) title "-" · 7339064 (Pending) search trùng kết quả · 7339671 (New) hyperlink Terms of use |
| **Mobile** | 7339450 (New) burger icon loop (iPhone) |

---

## 3. VÙNG TRỐNG — khoanh vùng để test (đã đối chiếu 47 issue)

> Mỗi dòng ghi rõ **vì sao không trùng**. Trước khi test, vẫn search từ khoá trong issues list.

### 3.1 Sustainability ⭐ ưu tiên 1 — nơi trống nhiều nhất

| # | Vùng | Việc làm | Vì sao không trùng |
|---|---|---|---|
| S1 | **Độ chính xác số liệu EP&L** | So số trên `/our-ep-l/ep-and-l-results/`, `/ghg-emissions-results/`, `/raw-materials-results/` với **PDF impact report 2025** | 7339650 là filter; 7339676 là layout; 7339544/7339448 là typo governance → **chưa ai so số** |
| S2 | Biodiversity 4 stage | `/safeguarding-the-planet/biodiversity-strategy/stage-1-avoid/` … `stage-4-transform/` | Chưa có issue nào |
| S3 | Water strategy | `/safeguarding-the-planet/water-strategy/` | Chưa có |
| S4 | Regenerative Fund | `/regenerative-fund-for-nature/`, `/faq/`, `/current-projects/` | Chưa có |
| S5 | People in supply chain | `/people-in-the-supply-chain/human-rights-in-the-supply-chain/`, `/preserving-craftsmanship/`, `/women-in-the-supply-chain/` | Chưa có |
| S6 | Innovating for tomorrow | `/innovating-for-tomorrow/` + `circularity-ambition`, `new-business-models`, `production-processes`, `raw-materials`, `upcycling-and-recycling` | Chưa có |
| S7 | Mitigating climate change | `/mitigating-climate-change/climate-strategy/`, `/reduce/`, `/restore-and-regenerate/` | Chưa có |
| S8 | Made to Matter | `/made-to-matter/historic-commitment/`, `/progress-report-2017-2020/`, `/2020-2023-progress-report/` | 7339627 chỉ là nút "See more" roadmap |
| S9 | News & resources | `/news-and-resources/publications-and-videos/`, `/fashion-and-biodiversity/`, `/fashion-our-future-podcast/`, `/agenda/` | Chưa có |
| S10 | ESG performance | `/measuring-our-impact/esg-performance/` | Khác 7339650 (disclosures filter) |

### 3.2 Group

| # | Vùng | Việc làm | Vì sao không trùng |
|---|---|---|---|
| G1 | **Women in Motion** (≈15 subpage) | `key-dates`, `honoring-talented-women`, `a-tribune-for-women`, `kering-and-the-cannes-festival`, `kyotographie`, `tokyo-international-film-festival`, `rencontres-d'arles`, `soeurs-jumelles`, `palm-springs`, `l-art-dans-la-ville`, `mentorship-program-in-china`, `west-bund`, `vivian-maier-retrospective` | Chưa ai chạm |
| G2 | **40 rue de Sèvres** | `/culture-and-heritage/40-rue-de-sevres/` + `architecture/`, `gardens/`, `spaces/`, `the-garden-of-paul-haim/`, `sculpting-paradise-…/` | Chưa có |
| G3 | Trang kỷ niệm / chiến dịch | `ten-years-of-empowering-imagination`, `kering-of-granite-and-dreams`, `european-heritage-days`, `creativity-is-our-legacy` | Chưa có |
| G4 | Governance nội dung | `/group/our-governance/ethics-and-business-conduct/` (charter/PDF) | Chỉ có typo + trùng tên (7339544, 7339448) |
| G5 | Group news list | `/group/news/` — phân trang / nội dung card | Chưa ai báo (Press News mới có) |
| G6 | Kering at a glance (trang riêng) | `/group/discover-kering/kering-at-a-glance/` — số liệu, nhân sự, quốc gia | 7339299 nói thiếu **ở landing page** |

### 3.3 Houses

| # | Vùng | Việc làm | Vì sao không trùng |
|---|---|---|---|
| H1 | **10 brand page còn lại** | Bottega Veneta, Balenciaga, McQueen, Brioni, Boucheron, Pomellato, DoDo, Ginori 1735, Kering Eyewear, Gucci — mô tả + link domain | Tránh: video (7339190), Qeelin logo (7339366), Pomellato language (7339070) |
| H2 | Category landing | `/houses/fashion-and-leather-goods/`, `/houses/jewelry/`, `/houses/others/` | Chưa có |
| H3 | Block "Latest news" trong brand page | Mở 1–2 tin mỗi brand | Chưa có |

### 3.4 Talent

| # | Vùng | Việc làm | Vì sao không trùng |
|---|---|---|---|
| T1 | **14 brand careers page** | `/talent/job-offers/<brand>-careers/` — nội dung + số job + link | Chưa có (chỉ số job tổng bị báo) |
| T2 | 5 region page còn lại | `africa`, `asia`, `europe`, `northern-america`, `oceania` — job có đúng region | **Tránh South America** (7339223, 7339198) |
| T3 | Job detail | Nội dung job, nút BACK TO JOB OFFERS, nút APPLY (chỉ xem redirect) | 7339147 là APPLY no results (đã reject) → chỉ báo nếu lỗi khác |
| T4 | Life at Kering stories | 6 bài: Selina, Chenling, Gucci marketing, Balenciaga stock, Bottega planner, Kering Eyewear… | Chưa có |
| T5 | Empowering talent | `working-at-kering`, `managing-dynamic-careers`, `getting-the-balance-right`, `kering-keys-programs`, `empowering-young-talent`, `kering-accademia-per-le-eccellenze` | Chưa có |
| T6 | Keyword + filter kết hợp | Keyword `advisor` (432 job) + filter France → job có đúng cả 2 điều kiện | 7339223 là filter **ngừng chạy**; đây là **thuộc tính sai** |

### 3.5 Finance

| # | Vùng | Việc làm | Vì sao không trùng |
|---|---|---|---|
| F1 | Key figures | `/finance/about-kering/` — số liệu các năm | Chưa có |
| F2 | Breakdown of share capital | `/finance/about-kering/breakdown-of-share-capital/` | Chưa có |
| F3 | Financial calendar | `/finance/financial-calendar/` — ngày sự kiện, có ngày nào sai/quá khứ không | Chưa có |
| F4 | Debt financing | `/finance/debt-financing-and-other-information/` — tài liệu tải được | Chưa có |
| F5 | UK tax strategy | `/finance/uk-tax-strategy/` | Chưa có |
| F6 | Shareholders information | `/shareholders-information/your-publications/`, `/being-a-shareholder/`, `/general-meeting/` (9 PDF) | Tránh webcast (7339304, 7339285) |
| F7 | Capital Markets Day / Jewelry Day | `/finance/capital-markets-day/` + `/kering-jewelry-day/` — PDF tải đúng | Chưa có |
| F8 | Kering share — bảng share information | Market cap / số cổ phiếu / indices | **Tránh dividend** (7339322) |

### 3.6 Press

| # | Vùng | Việc làm | Vì sao không trùng |
|---|---|---|---|
| P1 | **Special reports** | `/press/special-reports/finance/`, `/sustainability/`, `/culture-heritage-creativity/` | Chưa có |
| P2 | Resources (media kit) | `/press/resources/` nội dung | Logo library search đã bị reject → chỉ test phần khác |
| P3 | News detail | Nội dung bài, ảnh, block liên quan | Tránh nút PDF (7339393) + Instagram/YouTube (7339436) |
| P4 | Press News pagination | `bug-01-press-pagination` (draft) | Chưa ai báo pagination — **rủi ro TB–cao** vì cùng trang đã có 7339361 |

### 3.7 Global / UI

| # | Vùng | Việc làm | Vì sao không trùng |
|---|---|---|---|
| U1 | **Language switcher ở trang con** | Đổi `fr` ở `/finance/publications/`, `/press/news/`, `/sustainability/`, `/talent/job-offers/`, 1 brand page | 7339439 là Foundation **tự** chuyển ngôn ngữ, không phải switcher |
| U2 | Search overlay — nhiều section | Tick 2 section cùng lúc (SUSTAINABILITY + FINANCE) → kết quả đúng 2 nhóm | 7339064 là 2 query khác nhau trả cùng kết quả |
| U3 | Search overlay — BY DATE | Sort cũ→mới, kiểm tra thứ tự thật | Chưa có |
| U4 | Cookie Settings modal | Bật/tắt category → reload xem lưu đúng | Chưa có |
| U5 | Legal / Credits | Nội dung trang `/en/legal/`, `/en/credits/` | 7339671 chỉ là 1 hyperlink ở Terms of use |

---

## 4. Bảng ưu tiên (thời gian còn lại tới 17/12 16:00)

| Hạng | Vùng | Vì sao chọn | Rủi ro trùng |
|---|---|---|---|
| 1 | **S1 — số liệu EP&L vs PDF** | Trống nhất, đúng focus area, TTL verify được | Rất thấp |
| 2 | **U1 — language switcher** | Trống, dễ chứng minh, ảnh 1 phát là rõ | Thấp (phải nói rõ khác 7339439) |
| 3 | **G1 — Women in Motion (15 subpage)** | Nhiều trang, chưa ai chạm, dễ có lỗi nội dung/ảnh | Rất thấp |
| 4 | **T1 — 14 brand careers page** | Chưa ai chạm | Thấp |
| 5 | **F3/F7 — financial calendar + CMD PDF** | Chưa ai chạm, kiểm tra được bằng mắt | Thấp |
| 6 | **H1 — 10 brand page** | Chưa ai chạm (trừ 3 chỗ đã bị báo) | Thấp |
| 7 | **P1 — Press special reports** | Chưa ai chạm | Thấp |
| 8 | U2/U3 — search filter & sort | Chưa ai chạm | Thấp |
| — | Press News pagination (bug-01) | Đã có bằng chứng sẵn | **TB–cao** — chỉ nộp nếu không tìm được gì khác |

---

## 5. Quy trình 3 phút trước khi test một vùng

1. Mở `platform.utest.com/testcycles/568581/issues`
2. **Search Title Only** = từ khoá vùng đó (vd. `women`, `calendar`, `switcher`, `careers`)
3. Ctrl+F + bấm pager `1 2` để quét hết 47 issue
4. Nếu vùng đã có issue → bỏ, sang vùng khác
5. Nếu chưa → test, ghi vào `run-log.md` mục Findings Log

## 6. Luật khi đã tìm được hiện tượng

- Phải **repro ≥ 2/3** trước khi viết report
- Trùng nguyên văn → **+1 confirm**, dán ID vào Actual Result, không tạo mới
- Cùng root cause khác trang → **không báo**
- Viết đúng kiểu 6 issue đã được **Approved**: 1 câu cụ thể, thấy rõ trên UI, ảnh khung đỏ rõ
- Title `Windows 11 - Area - Issue` ≤ 50 ký tự; đủ 3 file (screenshot + mp4 + console txt)
- Ghi dòng `Duplicate check: searched "…" on 15/12; closest: <ID> — khác ở chỗ …`

---

## 7. Nhật ký quét tự động 15/12 — kết quả ÂM (đừng làm lại)

### 7.1 Đối chiếu số liệu EP&L với PDF impact report

Đã tải `260603_KERING_DD_25_FULL_Light_fd5000f7a4.pdf` (8,4 MB, **75 trang**), extract text bằng
pdfjs, so từng con số với 3 trang web:

| Chỉ số | Web | PDF impact report 2025 | Kết luận |
|---|---|---|---|
| Tổng GHG 2025 (market-based) | 1.860.845 tCO₂e | 1.860.845 | ✅ khớp |
| Scope 1+2 (energy use) | 41.802 t (~2%) | 41.802 (−4% vs 2022) | ✅ khớp |
| Scope 3 | 1.819.043 t | 1.819.043 | ✅ khớp |
| Scope 1&2: 2022 / 2033 target | 43.503 / 19.750 | 43.503 / 19.750 | ✅ khớp |
| Scope 3 FLAG: 2022 / 2025 / 2033 | 477.786 / 341.825 / 289.538 | giống hệt | ✅ khớp |
| GHG theo tier | 45,2 / 18,4 / 7,6 / 9,8 / 17,3 / 0,9 / 0,9 | 45 / 18 / 8 / 10 / 17 / 1 / 1 | ✅ khớp (làm tròn) |
| Land use theo tier | 89,5 / 1,6 / 1,4 / 6,6 / 0,8 / 0,1 / 0 | 90 / 2 / 1 / 6 / 1 / 0 / 0 | ≈ lệch 0,6% ở Tier 1 (làm tròn) |
| Water withdrawal theo tier | 50 / 19,9 / 6,4 / 4,3 / 17,2 / 2,1 / 0 | 50 / 20 / 7 / 4 / 17 / 2 / 0 | ≈ lệch 0,6% ở Tier 2 (làm tròn) |

→ **Không có bug số liệu.** Chênh lệch chỉ do làm tròn → thuộc nhóm "minor content" (OOS).

### 7.2 Quét 75 trang thuộc các vùng trống — 0 lỗi

| Nhóm | Số trang | Kết quả |
|---|---|---|
| Women in Motion (13) + 40 rue de Sèvres (6) | 19 | 0 ảnh lỗi, 0 trang trắng. 2 URL trả 502 **một lần** (`key-dates`, `cannes-festival`) nhưng retry **3/3 = 200** → lỗi biên tạm thời, không báo |
| 14 brand careers + 4 region | 18 | 0 ảnh lỗi, đều có h1 + nội dung |
| Sustainability subpages (biodiversity 4 stage · water · regenerative fund + FAQ + projects · supply chain 3 · innovating 5 · climate 3 · historic commitment · esg performance · publications-and-videos · fashion-and-biodiversity · podcast · agenda) | 25 | 0 ảnh lỗi, 0 trang trắng |
| Finance (about-kering · breakdown share capital · financial calendar · debt financing · uk tax strategy · your-publications · being-a-shareholder · CMD · jewelry day) + Press (3 special reports + resources) | 13 | 0 ảnh lỗi, 0 trang trắng |

### 7.3 Search section filter — KHÔNG phải bug

Đo bằng `POST /api/search-content/` (cách nhau 2,5s để tránh cache):
- `cannes` → 51 · `cannes` + Finance → **1** · `cannes` + Houses → 31 → filter **chạy đúng**
- Trường hợp "lọc không đổi số" trước đó (sustainability + `dd` = 55 = baseline) là do
  **category chồng nhau**, không phải lỗi
- Lưu ý: gọi API từ trang chủ trả **rỗng**, phải gọi từ `/press/news/` mới có kết quả

### 7.4 Còn lại thật sự phải làm bằng mắt

Sau 75 trang + PDF + search filter, thứ duy nhất automation **không** chấm được:
1. Nội dung chữ đúng/sai (năm, tên người, giải thưởng) trên Women in Motion & 40 rue de Sèvres
2. Ngày trong `financial-calendar` có hợp lý không (quá khứ/tương lai)
3. Thuộc tính job (brand/quốc gia) trong job detail
4. Chất lượng ảnh/video cảm nhận bằng mắt
5. Interaction: timeline Group history, tab EP&L, cookie settings

---

**Snapshot:** 15/12/2026 · **Nguồn:** issues list cycle #568581 (47 issue)
