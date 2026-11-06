# PoisonHelp — tư liệu sản phẩm & quy trình dựng video

Tài liệu này gồm hai phần: **(A)** tư liệu về ứng dụng và **(B)** cách dựng video giới thiệu 15 giây.
Mọi số liệu dưới đây lấy từ chính repo, đo bằng lệnh — không phải ước lượng.

---

# PHẦN A — Tư liệu về ứng dụng

## A1. Bài toán

Khi có người ngộ độc cấp tính (uống nhầm thuốc trừ sâu, ăn nhầm lá cây, hít khí độc), người nhà
thường mất những phút đầu tiên để tra Google — nơi đầy quảng cáo và bài viết không nguồn.
PoisonHelp đưa **đúng bước sơ cứu** ra trước mắt, **không cần mạng**, và giữ lại thông tin ca bệnh
để đưa nhân viên y tế.

Nguyên tắc thiết kế: app **không chẩn đoán**, **không thay bác sĩ**, mọi chất đều có nguồn.

## A2. Nền tảng & công nghệ

| Hạng mục | Giá trị |
|---|---|
| Ngôn ngữ / framework | Flutter 3.47.9 (Dart 3.13), Material 3 |
| Quản lý trạng thái | Provider + ChangeNotifier |
| Nền tảng phát hành | Android (APK release); iOS có cấu hình Codemagic nhưng **chưa build** |
| Bản web | Flutter web (CanvasKit), dùng để demo và nhúng vào trang giới thiệu |
| Dữ liệu | JSON offline trong `assets/poisons/` (44 chất, 12 nhóm, version `2026-11-05`) |
| Lưu trữ | `shared_preferences` (lịch sử ca, danh bạ người thân, nhãn widget) |
| AI (tuỳ chọn) | Gemini REST, key nạp bằng `--dart-define` hoặc `.env` |
| Kích thước | APK release **58,5 MB** · bản web **43 MB** |
| Kiểm thử | `flutter test` → **76 pass, 1 skipped** (test live Gemini bị skip mặc định) |

## A3. Bản đồ tính năng → file

### Sơ cứu & an toàn

| Tính năng | File | Ghi chú |
|---|---|---|
| Gọi 115 một chạm | `lib/ui/home_screen.dart`, `emergency_screen.dart` | `ACTION_DIAL`, không xin quyền `CALL_PHONE` |
| Chặn gây nôn theo chất | `lib/logic/contraindication.dart` + `lib/widgets/no_vomit_banner.dart` | acid/kiềm/xăng/dầu/dung môi/chất tẩy; cờ `neverInduceVomiting` trong JSON |
| Danh bạ khẩn cấp | `lib/data/emergency_contacts.dart`, `lib/ui/emergency_contacts_screen.dart`, `assets/data/emergency_contacts.json` | mỗi số **bắt buộc** `sourceUrl`, test chặn nếu thiếu |
| Phiên "Đang sơ cứu" | `lib/logic/first_aid_session.dart`, `lib/ui/first_aid/session_screen.dart` | checklist, chặn thoát nhầm, tự lưu ca |
| Đồng hồ 15 phút | `lib/ui/first_aid/countdown_screen.dart` | rung mỗi phút, `wakelock_plus` giữ sáng |
| SMS người thân | `lib/logic/guardian_sms.dart` | `sms:?body=`, mở app tin nhắn, **không tự gửi** |

### Ca bệnh & bằng chứng

| Tính năng | File | Ghi chú |
|---|---|---|
| Đính ảnh | `lib/data/case_images.dart` | lưu **tên file** trong `<appDocs>/case_images/` |
| Xuất phiếu PDF A5 | `lib/export/case_report.dart` | font NotoSans nhúng (bắt buộc để giữ dấu) |
| Chia sẻ / in | `lib/export/case_share.dart` | `share_plus` + `printing` |
| Lịch sử ca | `lib/data/history_service.dart`, `lib/ui/history_screen.dart` | tối đa 200 ca, parse dung sai |

### Tra cứu & AI

| Tính năng | File | Ghi chú |
|---|---|---|
| Wiki 44 chất | `lib/data/poison_repo.dart`, `lib/ui/library_screen.dart`, `library_detail_screen.dart` | tìm theo tên + alias |
| Khai triệu chứng | `lib/logic/triage.dart`, `lib/ui/triage_wizard_screen.dart` | 16 câu hỏi, matching theo cụm từ; phủ **40/44** chất |
| Chat Gemini | `lib/logic/gemini_service.dart`, `lib/ui/chat_screen.dart` | `thinkingBudget: 0`, `maxOutputTokens: 1024` |
| Nhập giọng nói | `lib/widgets/mic_button.dart` | tự ẩn nếu máy không hỗ trợ |

### Android native

| Tính năng | File | Ghi chú |
|---|---|---|
| Widget 3×3 | `PoisonHelpWidgetProvider.kt` + `res/layout/widget_poisonhelp.xml` | 115 / khai triệu chứng / sơ cứu theo chất |
| Widget 4×2 "ca gần nhất" | `PoisonHelpWideWidgetProvider.kt` + `res/layout/widget_poisonhelp_4x2.xml` | đọc prefs `flutter.poisonhelp_last_case` |
| Quick Settings tile | `SosTileService.kt` | bấm là mở dialer 115 |
| Cầu nối Flutter ↔ native | `lib/main.dart`, `lib/data/home_widget.dart` | `MethodChannel("poisonhelp/widget")` |

## A4. Dữ liệu y tế

- 44 chất độc / 12 nhóm, mỗi chất có: `id, name, category, aliases, routes, earlySymptoms,
  severeSymptoms, firstAid, avoid, antidote, source, severity`, tuỳ chọn `neverInduceVomiting`.
- Quy trình nội dung: Google Docs (đội wiki) → `tools/sync_wiki.py` (validate 2 pha) → JSON.
- `source` là trường **bắt buộc**; thiếu thì màn chi tiết ghi "Chưa ghi nguồn".

Số liên hệ trong danh bạ khẩn cấp (đã đối chiếu trang chính thức ngày 2026-11-06):

| Đơn vị | Số | Nguồn |
|---|---|---|
| Cấp cứu 115 | 115 | ttcapcuu115.medinet.gov.vn |
| TT Chống độc — BV Bạch Mai | 0243 869 3731 (máy lẻ 6821) | chongdoc.org.vn |
| BV Chợ Rẫy — PK Chống độc | 028 3855 4137 | choray.vn |
| BV ĐK TW Cần Thơ — HS tích cực & Chống độc | 0292 382 1287 | bvtwct.vn |

> Số bệnh viện có thể thay đổi; app ghi rõ đây là thông tin tham khảo, 115 là số cấp cứu chính.

## A5. Kiến trúc & quy ước

```
lib/
├── data/      models.dart · poison_repo.dart · history_service.dart
│              case_images.dart · emergency_contacts.dart · home_widget.dart
├── logic/     triage.dart · contraindication.dart · first_aid_session.dart
│              guardian_sms.dart · gemini_service.dart
├── export/    case_report.dart (PDF) · case_share.dart
├── ui/        home · library(+detail) · emergency(+contacts) · triage(+result)
│              chat · history · settings · first_aid/{session,countdown}
├── widgets/   primary_button · disclaimer_banner · no_vomit_banner · mic_button
└── main.dart  dotenv → runApp; navigatorKey; MethodChannel widget
```

- Token thiết kế nằm duy nhất ở `lib/ui/theme.dart` (`AppColors`, `AppRadius`, `AppSpace`, `AppText`), lấy từ bộ Figma của dự án.
- Bố cục responsive: `< 900px` một cột; `≥ 900px` hai khung (rail trái + pane phải), chữ phóng 1,12×.
- `ExposureCase.fromJson` parse dung sai: ca lưu từ bản cũ (4 trường) vẫn đọc được.

## A6. Lệnh build & kiểm thử

```bash
source /d/Applications/task/env.sh
cd "/d/workspace Agent/poisonhelp"

flutter analyze                      # kỳ vọng: No issues found!
flutter test                         # 76 pass, 1 skipped (live Gemini)
flutter build apk --release          # build/app/outputs/flutter-apk/app-release.apk (58,5 MB)

# Bản web (BẮT BUỘC --base-href /app/ nếu nhúng vào site dưới /app/)
KEY=$(grep -o 'GEMINI_API_KEY=.*' .env | cut -d= -f2-)
flutter build web --release --base-href /app/ --dart-define=GEMINI_API_KEY="$KEY"

# Chụp lại bộ ảnh màn hình 2× dùng cho tài liệu/trang
flutter test test/screens_golden_test.dart --update-goldens
```

## A7. Bảo mật & quyền

- Không xin `CALL_PHONE`, không xin `SEND_SMS`, không xin danh bạ, không xin vị trí.
- Quyền đang dùng: `INTERNET`, `ACCESS_NETWORK_STATE`, `RECORD_AUDIO` (chỉ cho micro).
- API key Gemini: không commit (`gitignore`), nạp bằng `.env` (mobile) hoặc `--dart-define` (web).
  **Hạn chế đã biết:** trên bản web, key nằm trong JS nên ai mở DevTools cũng đọc được; giải pháp đúng là proxy phía server (chưa làm).

## A8. Trạng thái & việc còn lại

Đã xong: 44 chất, triage phủ 40/44, chặn gây nôn, danh bạ, ảnh + PDF, phiên sơ cứu, đồng hồ,
SMS, widget 3×3/4×2, tile, micro, web 2 khung, trang giới thiệu, video 15s.

Chưa xong: iOS build (cần macOS/Codemagic) · proxy Gemini · PWA offline · dark mode ·
tài liệu bàn giao dạng poster/slide · kiểm thử native trên máy thật (widget/tile/mic).

---

# PHẦN B — Cách dựng video 15 giây

## B1. Kết quả

| Thông số | Giá trị |
|---|---|
| File | `D:\Applications\task\dist\poisonhelp-promo-15s.mp4` (bản sao trong `media/`) |
| Độ phân giải / fps | 1920×1080 · 30 fps · 450 frame |
| Thời lượng | **15,000 s** |
| Dung lượng | 955 KB (H.264, CRF 18, `yuv420p`, `+faststart`) |
| Âm thanh | Không có (theo yêu cầu "motion graphic") |

## B2. Ý đồ dựng

Không dùng cảnh quay thật; toàn bộ là **đồ hoạ chuyển động** dựng bằng HTML + CSS + GSAP,
rồi chụp từng frame và ghép bằng ffmpeg. Lý do: chữ tiếng Việt nét ở mọi frame, màu khớp
bảng màu app, và **render lặp lại cho ra đúng cùng kết quả** (mọi thứ là hàm của thời gian).

Bốn cảnh, tổng 15s, tất cả chuyển động cùng một hướng (trái → sang trái) để mắt không bị
"nhảy" giữa các cảnh:

| Cảnh | Thời gian | Nội dung | Chuyển động chính |
|---|---|---|---|
| 1 | 0 – 3,8s | "Ba giây đầu / quyết định / tất cả." | 3 dòng trượt lên khỏi mặt nạ (`yPercent 112 → 0`, `power4.out`, stagger 0,11s); gạch đen quét `scaleX 0 → 1`; dòng phụ hiện muộn |
| 2 | 3,8 – 7,4s | 3 thẻ tính năng: Gọi 115 · Chặn gây nôn · Phiếu PDF | thẻ vào từ phải `x 260 → 0`, stagger 0,12s; thoát sang trái |
| 3 | 7,4 – 11,6s | "Rửa mắt 15 phút. Đừng đếm bằng cảm giác." | vòng SVG `stroke-dashoffset 0 → 1194` chạy 3,3s; số đếm 15:00 → 00:00 bằng proxy object; 11,1s vòng chuyển đỏ + "GỌI 115 NẾU KHÓ THỞ" |
| 4 | 11,6 – 15s | Nền than, logo, tagline, domain | logo scale 0,94 → 1; tagline và domain hiện lệch nhịp |

Nguyên tắc áp dụng từ `motion-doctrine`: một hướng chuyển động duy nhất; cắt cảnh khi cả hai bên
**vẫn đang chuyển động** (exit `power2.in`, entry `power4.out`); không có hiệu ứng "thở" lấp thời gian;
mỗi cảnh có ít nhất một thứ đang bay khi pause ở giây bất kỳ.

## B3. Quy trình đã làm (theo thứ tự)

1. **Khởi tạo dự án HyperFrames**
   `npx hyperframes init promo` → `media/promo/` với `index.html`, `compositions/`, `assets/`.
2. **Viết 4 composition** (`compositions/s1..s4.html`) theo đúng contract: mỗi file bọc `<template>`,
   root `#root`, mọi phần tử có thời gian đều mang `class="clip" data-start data-duration`,
   và đăng ký `window.__timelines["sN"] = tl`.
3. **Font tiếng Việt**: copy `NotoSans-Regular/Bold.ttf` vào `assets/fonts/` và khai báo `@font-face`
   — font bundled của HyperFrames không đảm bảo đủ dấu tiếng Việt ở mọi weight.
4. **Chạy `hyperframes check`**: `lint`, `layout`, `motion`, `contrast` **đều pass**;
   riêng `runtime` fail vì CLI không cài được `chrome-headless-shell` (lỗi giải nén, lặp lại 2 lần).
5. **Chuyển hướng render**: gộp 4 cảnh thành **một trang độc lập** `standalone.html` với một
   timeline GSAP duy nhất (mỗi cảnh đặt tại mốc thời gian tuyệt đối), rồi render bằng Playwright.
6. **Render từng frame** (`render.mjs`):

```js
// rút gọn
const page = await browser.newPage({ viewport: { width: 1920, height: 1080 }, deviceScaleFactor: 1 });
await page.goto("http://127.0.0.1:4530/standalone.html");
await page.waitForFunction(() => window.__ready === true);
await page.evaluate(() => document.fonts.ready);   // chờ font Việt nạp xong

for (let i = 0; i < 450; i++) {
  await page.evaluate((t) => { window.__master.pause(); window.__master.seek(t, false); }, i / 30);
  await page.evaluate(() => new Promise(r => requestAnimationFrame(() => requestAnimationFrame(r))));
  await page.screenshot({ path: `frames/f${String(i).padStart(4, "0")}.png` });
}
```

7. **Ghép bằng ffmpeg**:

```bash
ffmpeg -y -framerate 30 -i frames/f%04d.png \
  -c:v libx264 -preset slow -crf 18 -pix_fmt yuv420p -movflags +faststart \
  poisonhelp-promo-15s.mp4
```

8. **Kiểm chứng**: `ffprobe` → 1920×1080, 30/1, 450 frame, 15,000s; soi frame 1,5s và 10s bằng
   mắt: dấu tiếng Việt đúng, đồng hồ 10s hiển thị `05:27` (khớp phép tính 900 × (1 − 2,1/3,3)).

## B4. Vì sao không dùng thẳng `hyperframes render`

CLI cần `chrome-headless-shell` và tự tải về; trên máy này bước cài đặt hỏng
(`the archive downloaded, but chrome-headless-shell\win64-…\chrome-headless-shell.exe …`),
kể cả khi bỏ biến `PLAYWRIGHT_BROWSERS_PATH`. Vì vậy:

- Giữ nguyên source HyperFrames (dùng lại được khi CLI sửa lỗi, hoặc trên máy khác).
- Render bằng Chromium sẵn có của máy (`hermes/tools/chromium-1208`) qua Playwright —
  cùng HTML, cùng GSAP, cùng kết quả.
- Hệ quả: **không** có bước `check` runtime và không có Studio preview; mọi kiểm chứng là
  `ffprobe` + soi frame.

## B5. Dựng lại video từ đầu

```bash
cd "/d/workspace Agent/poisonhelp/media/promo"
python -m http.server 4530                     # phục vụ standalone.html + assets
npm i playwright-core                          # nếu chưa có

SCROLLCRAFT_CHROME="C:/Users/gia bao/AppData/Local/hermes/tools/chromium-1208/chrome-win64/chrome.exe" \
PLAYWRIGHT_BROWSERS_PATH= node render.mjs      # 450 frame → ./frames

ffmpeg -y -framerate 30 -i frames/f%04d.png -c:v libx264 -preset slow -crf 18 \
  -pix_fmt yuv420p -movflags +faststart ../../../dist/poisonhelp-promo-15s.mp4
```

Muốn đổi nội dung: sửa chữ trong `standalone.html` (phần markup) và mốc thời gian trong
`master.*` ở cuối file; muốn đổi nhịp: sửa các số `duration`/vị trí tuyệt đối trong timeline.

## B6. Muốn có tiếng

- Nhạc nền: thêm `<audio>` hoặc ghép sau bằng ffmpeg
  (`ffmpeg -i video.mp4 -i music.mp3 -shortest -c:v copy -c:a aac out.mp4`).
- Hiệu ứng âm thanh cho điểm nhấn (gạch quét, đồng hồ hết giờ) nên đặt đúng frame: 0,95s,
  7,9–11,2s (tick mỗi 0,5s), 11,1s (cảnh báo).
