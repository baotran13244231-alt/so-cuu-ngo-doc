# REPORT — poisonhelp-landing

## Đã ship

- Trang một trang: `builds/poisonhelp-landing/index.html` (+ `scrollcraft.css/js` engine byte-identical với repo).
- 6 act: claim (kinetic+parallax) → vấn đề (pin) → rail màn hình (pan) → năng lực (flow/in) → **đồng hồ 15:00 scrub** (pin) → tải (flow).
- Ảnh: 6 ảnh chụp thật của app (golden test 390×844), icon app, QR trỏ về trang.
- APK thật: `download/poisonhelp-2.1.apk` (61.311.503 bytes), tải được qua link công khai.

## Verify (bằng tool, không phải tự khai)

- `shoot.mjs --steps 10` → `no dead scroll detected`, `all cues clear 4.5:1`, contact sheet `lab/shots/sheet.png`.
- `measure.mjs`:
  - desktop 1440×900: hero đúng **900px**, `railOverflow = 880px` (> nửa viewport → pan có travel thật), `docW = 1440` (không tràn ngang).
  - mobile 390×844: `railOverflow = 1441px`, `docW = 390`.
- Tunnel công khai: `curl` thấy `<title>` đúng, APK tải đủ **61.311.503 bytes**.
- Browser thật: `sc-ready` + 6 act + đồng hồ `15:00` ở đầu trang.

## Lỗi đã gặp và sửa

1. `html.sc-ready` không xuất hiện → thiếu `ScrollCraft.mount(document.body)`. Engine **không tự mount**.
2. Ảnh điện thoại cao 860px dù khung 266px → `<img width height>` giữ height cố định; phải đặt `height:auto`.
3. `serve.mjs` từ chối chạy khi stdin không phải tty → chạy với `pty: true`.
4. Gọi `node` bằng đường dẫn MSYS → node hiểu thành `C:\c\Users\…`; phải dùng đường dẫn `C:/…`.
5. Mobile: ảnh đứng trước chữ (order:-1) làm headline dưới màn hình đầu → bỏ order, chữ trước.

## Cập nhật: bỏ ảnh chụp, dựng mock HTML

Theo yêu cầu người dùng (ảnh chụp bị lỗi khi thu nhỏ), toàn bộ 5 màn hình đã được dựng lại
bằng HTML/CSS (`.mini`) với kích thước tính theo `cqw`, nên chữ nét ở mọi kích thước và
không còn file PNG nào trong `assets/` (chỉ còn `icon.png`, `qr.png`). Đã xoá lightbox vì
không còn ảnh để phóng. Rail rộng hơn (374px desktop) → `railOverflow` tăng lên 1194px.

## Cập nhật: bỏ tải APK, nhúng bản web chạy thật

- Bỏ nút "Tải APK" trên thanh tiêu đề, bỏ 2 card nền tảng, QR, và dòng colophon
  ("44 chất · 12 nhóm · 76 test", "đồ án môn học, ĐH Trà Vinh").
- Act cuối giờ là **nhúng bản web thật**: `app/` = Flutter web build với
  `--base-href /app/`, nằm trong iframe 370×664 + nút "Mở toàn màn hình".
- Verify: `frames` của Playwright có `http://…/app/`, 0 `pageerror`; ảnh
  `D:/Applications/task/dist/shot-demo.png` cho thấy app render trong iframe;
  qua tunnel `/app/` trả 200 và `main.dart.js` tải đủ 3,8 MB.

## Không verify được
- Widget/tile trên Android thật (không có máy).
- Font Be Vietnam Pro khi mạng trường chặn Google Fonts → rơi về system-ui (vẫn hiển thị đúng dấu).
