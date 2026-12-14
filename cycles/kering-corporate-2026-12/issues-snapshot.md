# Issues snapshot — Cycle #568581 (uTest Academy Challenge, Group 1)

Lấy trực tiếp từ `https://platform.utest.com/testcycles/568581/issues` (MCP, session đã đăng nhập)
ngày **2026-12-14 ~21:15**. Tổng cộng lúc lấy: **28 issue** (2 trang, 25 + 3).

> Mục đích: tra duplicate **trước khi** submit. Lấy lại snapshot mới ngay trước khi bấm Report Issue
> vì cycle này issue mới xuất hiện liên tục (25 issue mới trong ~3 giờ đầu).

## Toàn bộ issue (mới → cũ)

| ID | Status | Title |
|---|---|---|
| 7339214 | New | Windows 11 Pro - ESG disclosure page - Filter Search Dropdown is not Functioning |
| 7339202 | New | Windows 11 Pro-Search - A page opens that displays a "Page not found" error |
| 7339198 | **Rejected (DNFI)** | macOS Sonoma 14.5 - Talent - South America link says 47 jobs but page lists 6 |
| 7339197 | New | Windows 10 Pro - Financial Publications - Press release shows wrong document |
| 7339190 | New | Windows 11 Pro - Saint laurent page - Brand preview video fails to play when selected |
| 7339174 | New | Iphone 11promax - Talent - The image in the ''Discover'' page under "Who we are" appears blurred |
| 7339173 | New | Linux Fedora - Search - Document title is displayed as "-" instead of its actual title |
| 7339168 | New | Windows 10 Pro - Search results page - Images in search results for "fashion" are blurred out |
| 7339161 | New | Windows 11 Pro-Talent - Incorrect number of possible job positions |
| 7339160 | **Rejected (DNFI)** | Windows 11 - Sustainability - "Vestiaire Collective" link opens a 404 page |
| 7339159 | New | Windows11-Houses- Unable to scroll to search results at 100% zoom |
| 7339147 | **Rejected (DNFI)** | macOS Sonoma 14.5 - Talent - APPLY for Decarbonation job opens "No results" page |
| 7339145 | New | Windows 10 - Account creation - Creating an account reloads sign in interface |
| 7339136 | **Rejected (DNFI)** | Windows 11 - Press Logo library - Searching "Saint Laurent" shows "No result." |
| 7339131 | New | Windows 11 - Group - Facebook sharing icon in the News section opens an error page |
| 7339130 | **Rejected (DNFI)** | macOS Sonoma 14.5 - Group - "internal policy" link opens a 404 page |
| 7339123 | **Rejected (DNFI)** | macOS Sonoma 14.5 - Finance - Articles of association opens outdated April 2025 PDF |
| 7339117 | New | Iphone 11pro max - Group - Group page image stay blurred and never load on mobile |
| 7339116 | New | Samsung Galaxy A05 - Privacy Policy - Country-Specific Resident links are not opening |
| 7339108 | **Rejected (DNFI)** | Windows 11 - Press News - "Last 3 months" filter shows news from 2016 to 2025 |
| 7339093 | **Rejected (DNFI)** | macOS Sonoma 14.5 - Group - Founding year shown as 1963 instead of 1962 |
| 7339070 | New | Windows 11 pro - Pomellato sales page - The content ... |
| 7339064 | New | Windows11 - Search - The search displayed the same results for both "Bal..." queries |
| 7339061 | New | Windows 11 Pro - Content Page - Images are not clickable on the Sustainability... |
| 7339058 | **Rejected (DNFI)** | macOS Sonoma 14.5 - Talent - Job cards show Middle East locations under ... |
| 7339057 | **Rejected (DNFI)** | Windows 11 - Sustainability - "Why develop an EP&L?" page never opens |
| 7339054 | **Rejected (DNFI)** | Windows 11 - Finance - "Shareholders contacts" DISCOVER button opens a 404 page |
| 7339004 | **Rejected (WAD)** | Techno Spark 50 5g - Footer - Social media icons are not working |

## Nhận xét quan trọng

- **13 / 28 issue đã bị reject** trong ~3 giờ đầu: 12 × `DNFI`, 1 × `WAD` (Works As Designed).
  Tức là TTL đang reject rất nhanh, chủ yếu với: link 404, tài liệu cũ, "page không mở",
  số liệu job không khớp, tin cũ.
- Các nhóm **đã bị chiếm** (đừng báo nữa): ESG filter dropdown, search trả kết quả trùng nhau,
  ảnh mờ, job count, APPLY no results, logo library search, 404 links, Facebook share icon,
  brand preview video, blurred images, document title "-".
- Các nhóm **dễ bị reject** (đúng như pattern DNFI ở trên): 404 chết, PDF/tài liệu lỗi thời,
  "link không mở", số job không khớp.

## Duplicate check cho bug đề xuất của mình

**Bug:** `Windows 11 - Press - Older articles unreachable` (Press News chỉ 12 bài, không có
pagination; `?page=2` vẫn trả dữ liệu).

| Tiêu chí | Kết quả |
|---|---|
| Issue trùng nguyên văn? | **Không có** — không ai báo "thiếu pagination" / "không xem được tin cũ" |
| Issue cùng khu vực? | **Có: 7339108** (Press News – filter "Last 3 months" hiện tin 2016–2025) → **đã bị Rejected (DNFI)** |
| Rủi ro bị coi là permutation? | **Trung bình–cao**: cùng trang Press News, cùng chủ đề "danh sách tin + filter" |
| Rủi ro "by design"? | **Cao**: trang có filter BY PERIOD (Last 3 months / 6 months / Last year), nên TTL có thể nói "dùng filter để xem tin cũ" |

### Kết luận

- Nếu vẫn muốn nộp bug này: phải nhấn mạnh **thiếu control phân trang của toàn bộ archive**
  (filter period tối đa chỉ 1 năm), kèm bằng chứng `?page=2` trả 12 tin cũ hơn → backend có phân
  trang, UI không có đường tới. Và phải **confirm 3/3** trước.
- Cân nhắc phương án an toàn hơn: tìm bug **không thuộc nhóm DNFI** (404 / tài liệu cũ / số liệu
  job) và **chưa ai báo**. Ứng viên chưa bị chiếm:
  1. Filter tài liệu theo loại **`webcasts`** ở `/en/finance/publications/` → trả **0 tài liệu**
     trong khi loại này có trong danh sách filter.
  2. **Language switcher** ở trang con (vd. `/en/finance/publications/`) chỉ trỏ về trang chủ
     `/fr/`, `/it/`, `/cn/`, `/jp/` → mất ngữ cảnh trang đang xem.
  3. **Period filter Press News trả danh sách y hệt nhau** cho Last 3/6/12 months
     (nhưng đây gần với 7339108 đã bị reject → rủi ro duplicate).

## Cách tự check lại trước khi submit

1. Mở `https://platform.utest.com/testcycles/568581/issues`
2. Ô **Search Title Only** → nhập từ khoá chính (vd. `press`, `pagination`, `older`, `webcasts`)
3. Bấm **›** để sang trang 2 (danh sách chỉ ~25–28 issue nên check hết rất nhanh)
4. Nếu thấy issue cùng hiện tượng → **+1** issue đó, ghi lại ID, **không** tạo mới

---

**Snapshot by:** MCP browser (uTest session) · **Thời điểm:** 2026-12-14 21:15
