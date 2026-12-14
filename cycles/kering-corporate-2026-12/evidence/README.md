# Evidence — Kering cycle #568581 (test case #12641992)

## Test case (Step 3–9)

```
tc-12641992-step03-about-winver.png
tc-12641992-step04-group-01-discover.png
tc-12641992-step04-group-02-news.png
tc-12641992-step05-houses-01-landing.png
tc-12641992-step05-houses-02-<brand>.png
tc-12641992-step06-talent-01-life-at-kering.png
tc-12641992-step06-talent-02-job-offers.png
tc-12641992-step07-sustainability-01-made-to-matter.png
tc-12641992-step07-sustainability-02-ep-l.png
tc-12641992-step08-finance-01-kering-share.png
tc-12641992-step08-finance-02-publications.png
tc-12641992-step09-press-01-resources.png
tc-12641992-step09-press-02-news-or-logo-library.png
tc-12641992-submitted.png        # xác nhận đã Submit Results + Finish
```

Đếm: Step 3 = **1** ảnh, Step 4–9 = **2** ảnh mỗi nav → **≥ 13 ảnh**.

## Bug report

```
bug-01-<slug>/
├── report.md
├── screenshot.png      # khung đỏ quanh defect
├── recording.mp4       # gitignored (file lớn)
└── console.txt
```

Ghi chú nhanh khi đang chạy: `draft/` cho ảnh vừa chụp chưa phân loại.

## Quy ước

- Ảnh test case: **full màn hình**, thấy URL bar + nội dung trang, đọc được tiêu đề category.
- Ảnh bug: có **khung đỏ** quanh defect.
- Video: `.mp4`, không tạp âm (Xbox Game Bar `Win + Alt + R`).
- Console log: `.txt`/`.log`, DevTools → Console → Save as…, đã blur PII.
- Blur PII ở **mọi** file: tên user Windows, email, tên job listing, avatar, SĐT, địa chỉ.
- `*.mp4` đã nằm trong `.gitignore` — không commit video.
