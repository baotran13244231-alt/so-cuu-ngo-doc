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

# PHẦN B — Cách dựng video (trailer 32 giây)

## B1. Kết quả

| Thông số | Giá trị |
|---|---|
| File | `D:\Applications\task\dist\poisonhelp-trailer-32s.mp4` (bản sao trong `media/`) |
| Độ phân giải / fps | 1920×1080 · 30 fps · 960 frame |
| Thời lượng | **32,000 s** |
| Dung lượng | ~2 MB (H.264, CRF 18, `yuv420p`, `+faststart`) |
| Âm thanh | Không có (trailer tĩnh; thêm nhạc theo mục B6) |
| Letterbox | 2 thanh đen 68px trên/dưới, giữ suốt video (cảm giác điện ảnh) |

> Bản 15s cũ (`poisonhelp-promo-15s.mp4`) vẫn giữ nguyên trong `media/`.

## B2. Ý đồ dựng

Toàn bộ là **đồ hoạ chuyển động + shot màn hình app thật** (golden test), dựng bằng
HTML + CSS + GSAP, chụp từng frame bằng Playwright rồi ghép bằng ffmpeg. Render lặp lại
cho ra đúng cùng kết quả (mọi thứ là hàm của thời gian).

**8 cảnh** (bản 15/11: thêm cảnh tính năng bổ sung + mỗi lần chuyển cắt sớm 0,25s),
tổng 32s, một hướng chuyển động duy nhất (trái →), cắt khi cả hai bên vẫn đang bay:

> **Bản 06/11 —ném mở dài 53,4s** (frame 1602, file `poisonhelp-trailer-final.mp4`):
> giữ nhịp cũ, kéo dài thời lượng từng cảnh để đọc đủ các tiêu đề chưa từng được voice.
> Bảng mốc: S1 0–4,35 · S2 –8,55 · S3 –19,43 · S4 –23,23 · S4b –26,60 · S5 –36,94 · S6 –45,98 · S7 –53,4.
> 12 voice (7 Kore + 1 Edge l5/l7/l8 + 4 Mỹ Duyên/VieNeu) — chi tiết ở B6.

| Cảnh | Thời gian | Nội dung | Chuyển động chính |
|---|---|---|---|
| 1 | 0 – 4,35s | Black open: "Khi ngộ độc xảy ra / **giây đầu tiên** / là giây đắt nhất." | 3 dòng trượt khỏi mặt nạ; thanh đỏ quét; tail lệch nhịp |
| 2 | 4,35 – 8,25s | Brand reveal: logo + "Sơ cứu ngộ độc — vừa tay, vừa thời điểm." | logo scale 0,96 → 1, rule quét, meta hiện muộn |
| 3 | 8,25 – 13,6s | Shot **màn home thật** (`test/goldens/01-home.png`) trên mock điện thoại | Ken Burns (scale 1,06 → 1,14 chạy 5,35s); 3 callout trượt vào cạnh phone |
| 4 | 13,6 – 17,0s | Shot **màn tra cứu thật** (`02-library.png`, đã crop 94px đầu để bỏ khối redact golden-test) | Ken Burns 3,4s; callout "44 chất · ghi nguồn" |
| 5 | 17,0 – 20,6s | **Cảnh tính năng bổ sung** (nền đen): Phiếu PDF · SMS người thân · Widget + QS tile · Hỏi AI | 4 thẻ sáng vào lệch nhịp, stagger 0,28s |
| 6 | 20,6 – 25,0s | Cảnh đỏ: "SƠ CỨU SAI BƯỚC / LÀ HẠI LẦN HAI." — chống chỉ định gây nôn là kiến thức y khoa theo từng chất, không phải tính năng; watermark chữ ✕ khổng lồ trong nền | băng nền trượt; 2 dòng headline lệch nhịp; ✕ scale-in; rule + sub + fine |
| 7 | 25,0 – 29,7s | Đồng hồ rửa mắt | vòng SVG `stroke-dashoffset 0 → 1351` chạy 3,4s; số đếm 15:00 → 00:00; 28,3s vòng chuyển đỏ + "GỌI 115 NẾU KHÓ THỞ" |
| 8 | 29,7 – 32s | Finale đen: logo, "Sẵn sàng trước lúc cần.", CTA + URL | logo scale, tagline + domain hiện lệch nhịp |

Nguyên tắc `motion-doctrine` không đổi: một hướng chuyển động; exit `power2.in`, entry `power4.out`;
không có hiệu ứng "thở" lấp thời gian.

Shot app thật: các golden test có khối đen redact (che nội dung động khi test). Chỉ dùng được:
- `01-home.png` — sạch, dùng nguyên.
- `02-library.png` — chỉ bẩn dải trên ~94px, đã crop thành `assets/shots/library.png`.
- 03/04/05/06/07 — bị redact rải rác ở giữa, không dùng.
- Ảnh trong mock điện thoại để `width: 100%; height: auto` (giữ tỉ lệ gốc);
  **đừng cắm `height` cứng** — bản đầu để `height:1738px` cứng và ảnh bị bóp méo dọc.

## B3. Quy trình đã làm (theo thứ tự)

1. **Khởi tạo dự án HyperFrames**
   `npx hyperframes init promo` → `media/promo/` với `index.html`, `compositions/`, `assets/`.
2. **Font tiếng Việt**: copy `NotoSans-Regular/Bold.ttf` vào `assets/fonts/` và khai báo `@font-face`
   — font bundled của HyperFrames không đảm bảo đủ dấu tiếng Việt ở mọi weight.
3. **Chuyển hướng render** (từ bản 15s): CLI cần `chrome-headless-shell`, bước cài hỏng trên máy này,
   nên cả nội dung lẫn render đều đi qua **`standalone.html`** — một trang độc lập với một timeline
   GSAP duy nhất (mỗi cảnh đặt tại mốc thời gian tuyệt đối). `compositions/s1..s4.html` của bản 15s
   đã lỗi thời so với trailer, giữ lại chỉ làm tham khảo.
4. **Chuẩn bị shot thật**: copy `test/goldens/01-home.png` → `assets/shots/home.png`;
   crop `02-library.png` bỏ 94px đầu → `assets/shots/library.png`.
5. **Render từng frame** (`render.mjs`, 960 frame):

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

7. **Ghép bằng ffmpeg** (ffmpeg nằm ở `hermes/tools/ffmpeg-9.0.1-win32-x64/bin/`):

```bash
FF="C:/Users/gia bao/AppData/Local/hermes/tools/ffmpeg-9.0.1-win32-x64/bin/ffmpeg.exe"
"$FF" -y -framerate 30 -i frames/f%04d.png \
  -c:v libx264 -preset slow -crf 18 -pix_fmt yuv420p -movflags +faststart \
  poisonhelp-trailer-32s.mp4
```

8. **Kiểm chứng**: `ffprobe` → 1920×1080, 30/1, 960 frame, 32,000s; soi frame đại diện từng cảnh.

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
node serve.mjs                                    # server tĩnh Node, không cần Python
                                                  # (WindowsApps python.exe chỉ là stub Store)

SCROLLCRAFT_CHROME="C:/Users/gia bao/AppData/Local/hermes/tools/chromium-1208/chrome-win64/chrome.exe" \
PLAYWRIGHT_BROWSERS_PATH= node render.mjs         # 960 frame → ./frames

FF="C:/Users/gia bao/AppData/Local/hermes/tools/ffmpeg-9.0.1-win32-x64/bin/ffmpeg.exe"
"$FF" -y -framerate 30 -i frames/f%04d.png -c:v libx264 -preset slow -crf 18 \
  -pix_fmt yuv420p -movflags +faststart \
  "D:/Applications/task/dist/poisonhelp-trailer-32s.mp4"
```

Muốn đổi nội dung: sửa chữ/markup trong `standalone.html` và mốc thời gian trong `master.*`
ở cuối file; muốn đổi nhịp: sửa `duration`/vị trí tuyệt đối trong timeline, nhớ chỉnh `DURATION`
trong `render.mjs` đúng bằng tổng thời lượng (hiện 32).

## B6. Âm thanh (đã lồng — bản 32s có tiếng)

Ba lớp: **voice (Gemini TTS) + SFX (bundled skill) + BGM (Openverse CC0)**, mix bằng ffmpeg.

**Voice** — 7 câu trên 8 cảnh (cảnh tính năng l5 bỏ giọng), sinh bằng
`gemini-3.8-flash-tts` / giọng `Kore`, key `GEMINI_API_KEY` trong `.env` của dự án.
Mỗi file trim rìa (`silenceremove -45dB`) + `atempo` để khít khung:

| line | atempo | start | nội dung |
|---|---|---|---|
| l1 | 1,0 | 0,45s | Giây đầu tiên, là giây đắt nhất. |
| l2 | 1,15 | 4,50s | Sơ cứu ngộ độc, vừa tay, vừa thời điểm. |
| l3 | 1,15 | 8,45s | Mở app, tra cứu theo chất, hướng dẫn từng bước. |
| l4 | 1,30 | 13,75s | 44 chất, quy trình riêng từng chất. |
| l6 | 1,0 | 20,85s | Sơ cứu sai bước, là hại lần hai. |
| l7 | 1,25 | 25,25s | Rửa mắt đủ mười lăm phút. Khó thở, gọi 115. |
| l8 | 1,45 | 29,75s | Sẵn sàng trước lúc cần. |

Bản gốc dài hơn khung cảnh → em viết lại câu ngắn hơn và regen 2 lượt (quota Gemini
TTS free tier: 3 req/phút, **10 req/ngày, reset 15:00 VN**, lượt call 429 vẫn tính quota).

**Bổ sung 06/11:** quota ngày đó cạn nên l5 chưa có giọng + l7/l8 bị nén nhanh (1,25×/1,45×).
Đã lập Task Scheduler **"PoisonHelp voice regen"** chạy hằng ngày 15:06
(`media/promo/run_regen.ps1`) → regen 3 câu l5/l7/l8 với chữ ngắn hơn (`audio_fix3.json`) →
xử lý khít khung → rebuild mix (thêm l5 tại 17,2s) → mux đè video. Xong ghi
`regen_done.txt` + log ở `regen.log`; các lần chạy sau bỏ qua.

**BGM** — "Slow Sad Mood Orchestral Strings Choir…" — szegvari, Freesound **CC0**
(`assets/bgm/strings-choir.mp3`, 82s, cắt 32s, fade in 1,5s / out 2,5s, volume 0,16).

**SFX** — gói bundled của skill `media-use` (volume 0,12–0,55):
- `impact-bass-1` 0,1s (hook) · `whoosh-cinematic` vào S2 · `whoosh-short` tại mỗi lần chuyển 8,17/13,52/16,92/24,92s
- `impact-bass-2` 20,55s (đấm cảnh đỏ) · `sparkle` ×4 17,35→18,22s (4 thẻ tính năng, stagger 0,28s)
- `click-soft` mỗi 0,5s từ 25,5→28,0s (tick đồng hồ) · `ping` 28,3s (cảnh báo) · `chime` 29,95s (finale)

**Mix + mux**:

```bash
FF="C:/Users/gia bao/AppData/Local/hermes/tools/ffmpeg-9.0.1-win32-x64/bin/ffmpeg.exe"
# 1. voice đã xử lý trong assets/voicemix/, filter graph trong mix_filter.txt
"$FF" -y -i assets/voicemix/l1.wav ... -i assets/mix32s.wav
# 2. normal hoá + ghép vào video:
"$FF" -y -i poisonhelp-trailer-32s.mp4 -i assets/mix32s.wav \
  -map 0:v -map 1:a -af loudnorm=I=-14:TP=-1.5:LRA=11 -ar 48000 \
  -c:v copy -c:a aac -b:a 192k -movflags +faststart finals.mp4
```

Credit đầy đủ trong `media/promo/assets/CREDITS.md`.

**Bổ sung 06/11 chiều — bản 53,4s:**
- Thêm 4 giọng **Mỹ Duyên** (VieNeu-TTS v3 Turbo local, Offline, Apache-2.0, model ở
  `vendor/VieNeu-TTS-main`, cache HF tại `~/.cache/huggingface`) cho các dòng chưa từng được đọc:
  `m3` (callout màn home tại 14,2s), `m6` (giải thích cảnh đỏ tại 30,6s),
  `m7` (đồng hồ tại 41,2s), `m8` (CTA finale tại 48,3s). Xử lý trim rìa + atempo 1,1.
- Timeline dựng lại (S2–S7 out time), render 1602 frame, `render.mjs DURATION=53.4`.
- File: `poisonhelp-trailer-final.mp4` (dist + media), voice cả 11 câu.
- Old scheduled task phải REMOVE trước khi timeline đổi — regen Google l5/l7/l8 bây giờ chỉ cần thêm vào mix.
