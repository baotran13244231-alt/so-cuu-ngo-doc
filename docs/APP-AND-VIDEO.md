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
| Gọi 115 một chạm | `lib/features/home/home_screen.dart`, `emergency_screen.dart` | `ACTION_DIAL`, không xin quyền `CALL_PHONE` |
| Chặn gây nôn theo chất | `lib/logic/contraindication.dart` + `lib/widgets/no_vomit_banner.dart` | acid/kiềm/xăng/dầu/dung môi/chất tẩy; cờ `neverInduceVomiting` trong JSON |
| Danh bạ khẩn cấp | `lib/data/emergency_contacts.dart`, `lib/features/emergency/emergency_contacts_screen.dart`, `assets/data/emergency_contacts.json` | mỗi số **bắt buộc** `sourceUrl`, test chặn nếu thiếu |
| Phiên "Đang sơ cứu" | `lib/logic/first_aid_session.dart`, `lib/features/emergency/session_screen.dart` | checklist, chặn thoát nhầm, tự lưu ca |
| Đồng hồ 15 phút | `lib/features/emergency/countdown_screen.dart` | rung mỗi phút, `wakelock_plus` giữ sáng |
| SMS người thân | `lib/logic/guardian_sms.dart` | `sms:?body=`, mở app tin nhắn, **không tự gửi** |

### Ca bệnh & bằng chứng

| Tính năng | File | Ghi chú |
|---|---|---|
| Đính ảnh | `lib/data/case_images.dart` | lưu **tên file** trong `<appDocs>/case_images/` |
| Xuất phiếu PDF A5 | `lib/export/case_report.dart` | font NotoSans nhúng (bắt buộc để giữ dấu) |
| Chia sẻ / in | `lib/export/case_share.dart` | `share_plus` + `printing` |
| Lịch sử ca | `lib/data/history_service.dart`, `lib/features/home/history_screen.dart` | tối đa 200 ca, parse dung sai |

### Tra cứu & AI

| Tính năng | File | Ghi chú |
|---|---|---|
| Wiki 44 chất | `lib/data/poison_repo.dart`, `lib/features/library/library_screen.dart`, `library_detail_screen.dart` | tìm theo tên + alias |
| Khai triệu chứng | `lib/logic/triage.dart`, `lib/features/triage/triage_wizard_screen.dart` | 16 câu hỏi, matching theo cụm từ; phủ **40/44** chất |
| Chat Gemini | `lib/logic/gemini_service.dart`, `lib/features/home/chat_screen.dart` | `thinkingBudget: 0`, `maxOutputTokens: 1024` |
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

- Token thiết kế nằm duy nhất ở `lib/theme.dart` (`AppColors`, `AppRadius`, `AppSpace`, `AppText`), lấy từ bộ Figma của dự án.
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

> **Bản 06/11 tối —ném mở dài 75,0s** (frame 2250, file `poisonhelp-trailer-final.mp4`):
> giữ nhịp cũ, kéo dài từng cảnh ĐỦ đợi câu thoại cuối nói xong 0,55s mới cắt (sửa "đang nói mà chuyển cảnh").
> Bảng mốc: S1 0–7,15 · S2 –15,74 · S3 –27,05 · S4 –37,10 · S4b –44,02 · S5 –55,15 · S6 –67,70 · S7 –75,00.
> 16 voice (6 Kore natural + l3 nén 1,25× + 2 Edge l7/l8 + 8 Mỹ Duyên/VieNeu) — chi tiết ở B6.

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

**Bổ sung 06/11 chiều — bản 53,4s → tối cùng ngày lên 68,4s (audit tiếng nói):**
- Thêm 4 giọng **Mỹ Duyên** (VieNeu-TTS v3 Turbo local, Offline, Apache-2.0, model ở
  `vendor/VieNeu-TTS-main`, cache HF tại `~/.cache/huggingface`) cho các dòng chưa từng được đọc:
  `m3` (callout màn home tại 20,3s), `m6` (giải thích cảnh đỏ tại 42,0s),
  `m7` (đồng hồ tại 52,6s), `m8` (CTA finale tại 63,2s). Xử lý trim rìa + atempo 1,1.
**Audit đầy đủ 06/11 tối — 4 câu tiêu đề còn thiếu, thêm 4 giọng Mỹ Duyên nữa (tổng 16 voice):**
- `m1` 2,45s @3,45s — S1 tail1 "Nhưng người nhà thường dành nó để lướt Google." (câu đắt của hook)
- `m2` 2,86s @10,90s — S2 n2c "Hoạt động offline — mọi nguồn y tế đều ghi rõ." (44 chất/12 nhóm do l4 đọc ở S4)
- `m4` 4,22s @29,40s — S4 k4b+k4c "Triệu chứng, sơ cứu, giải độc — mọi chất đều ghi nguồn y tế."
- `m9` 2,82s @57,26s — S6 đuôi sub6 "Màn hình không tắt, đủ mười lăm phút mới dừng."
- Bỏ qua có chủ đích: e1/kick1 (label, nội dung đã đọc ở m1/m2), `fine5` (l4+m2 đã đọc tương đương),
  4 dòng `.cs` chi tiết card S4b (l5 đọc gộp 4 tiêu đề), URL finale.
- Timeline dựng lại lần 3 ("cắt sau khi voice dứt 0,55s"), render 2250 frame, `render.mjs DURATION=75.0`, mix `mix75s.wav` (36 inputs).
- File: `poisonhelp-trailer-final.mp4` (dist + media), 68,4s, mọi tiêu đề quan trọng đều có tiếng.
- Old scheduled task phải REMOVE trước khi timeline đổi — regen Google l5/l7/l8 bây giờ chỉ cần thêm vào mix.

---


# PHẦN C — Video launch 97 giây (motion graphics, 08/11/2026)

Bản dựng lại cho **app v1.5**: 13 cảnh, mỗi cảnh một tính năng thật (cứu hộ một chạm, phiếu ca
mã QR, thời gian vàng) thay cho bản 90s cũ. Nguồn: `media/promo/launch.html`. Giọng:
**Mỹ Duyên** (VieNeu local, 11 câu) + **Kore** (Gemini, hook + finale + disclaimer). Palette chỉ
4 màu: `#ffffff` · `#fef9e2` · `#1b6c7b` · `#c52222` + chữ đen.

| Thông số | Giá trị |
|---|---|
| File | `D:\Applications\task\dist\poisonhelp-launch-97s.mp4` (bản sao trong `media/`) |
| Khung / fps | 1920×1080 · 30 fps · 2919 frame |
| Thời lượng | **97,300 s** |
| Dung lượng | ~5–6 MB (H.264 CRF 18, AAC 192k, `+faststart`) |
| Âm thanh | 14 voice + BGM + SFX, `assets/mix-launch.wav` (44 input), loudnorm `I=-14:TP=-1.5:LRA=11` |

**Sự thật được phép nói trên hình**: chỉ **147 chất**, luôn kèm "còn cập nhật / cập nhật qua mạng".
Không ghi số bản, không "sắp ra mắt", không đếm số nhóm chất (nhóm còn tăng).

**13 cảnh** (mốc cắt = câu thoại cuối dứt + ≥0,55s; voice vào sau cut 0,40s):

| # | Thời gian | Nền | Nội dung | Voice |
|---|---|---|---|---|
| S1 | 0 – 4,00 | trắng | "Ba giây đầu tiên / **quyết định tất cả**." + vòng đếm 3→1 | k1 Kore @0,55 |
| S2 | – 10,73 | `#fef9e2` | 3 vấn đề bị gạch đỏ + "Mỗi phút chờ đợi…" | v2 @4,40 |
| S3 | – 18,16 | trắng | Logo + badge **ĐÃ PHÁT HÀNH · ANDROID** + đếm **147** / liên tục / 0đ | v3 @11,13 |
| S4 | – 27,13 | `#fef9e2` | Lưới 6 lối vào, ô Gọi 115 đỏ + pulse | v4 @18,56 |
| S5 | – 33,35 | trắng | Search gõ "cloramin" + 4 dòng kết quả có nguồn + 3 chip | v5 @27,53 |
| S6 | – 40,82 | trắng | **Cứu hộ một chạm**: thẻ bản đồ + pin, 4 dòng GPS/SMS/đọc to/115 | v6 @33,75 |
| S7 | – 47,97 | `#fef9e2` | 6 bước tick dần, progress 0/6→6/6 ("không gây nôn" chỉ là 1 dòng) | v7 @41,22 |
| S8 | – 54,81 | trắng | Vòng 15:00→00:00 + chip đỏ "GỌI 115 NẾU KHÓ THỞ" | v8 @48,37 |
| S9 | – 62,70 | `#fef9e2` | 2 thẻ ảnh → **phiếu ca có MÃ QR** ("bác sĩ quét, đọc offline") + chip SMS | v9 @55,21 |
| S10 | – 70,16 | teal | "Offline hoàn toàn" + 0đ dữ liệu + 3 số chống độc | v10 @63,10 |
| S11 | – 75,26 | trắng | Bong bóng Hỏi AI + thẻ **Kiến thức nền** + 3 ca trong lịch sử | v11 @70,56 |
| S12 | – 81,66 | `#fef9e2` | **Thời gian vàng**: paracetamol 08:00→03:23, thanh giảm dần, nguồn NHSAAA | v12 @75,66 |
| S13 | – 97,30 | trắng | Logo + "Sẵn sàng trước lúc cần." + **Tải APK · 59,6 MB** + Dùng thử trên web + URL + disclaimer | k12 @82,71 · k13 @89,63 |

**Kỹ thuật**: mốc cảnh nằm trong object `CUT` ở đầu JS của `launch.html`, mọi tween dùng
`L(scene, offset)` nên đổi nhịp chỉ sửa một chỗ. Chuyển cảnh bằng panel wipe `#wipe` trượt
trái→phải 0,56s; chỉ có entry animation, không có exit tween; scene trước bị ẩn đúng lúc panel phủ
kín. `#wipe` **không được** có `transform` trong CSS — GSAP `xPercent` sẽ cộng dồn và panel đứng
che màn hình (lỗi đã gặp ở bản đầu).

**Voice**: Mỹ Duyên sinh local rồi xử lý `silenceremove -42dB` + `atempo=1,13` + `apad 0,2` →
`assets/voicemix-mg/`; Kore trim-only `-45dB`. Regenerate: `gen_mg_voice2.py` / `gen_mg_voice3.py`
(uv run trong `vendor/VieNeu-TTS-main`, `PYTHONIOENCODING=utf-8`).

```bash
cd "/d/workspace Agent/poisonhelp/media/promo"
node serve.mjs &
PAGE=launch.html DURATION=97.3 OUT_DIR=frames-launch node render.mjs
powershell -File mix_launch.ps1                   # → assets/mix-launch.wav (44 input)
"$FF" -y -framerate 30 -i frames-launch/f%04d.png -i assets/mix-launch.wav \
  -c:v libx264 -preset slow -crf 18 -pix_fmt yuv420p \
  -af loudnorm=I=-14:TP=-1.5:LRA=11 -c:a aac -b:a 192k -movflags +faststart \
  "D:/Applications/task/dist/poisonhelp-launch-97s.mp4"
```

Soi nhanh từng cảnh trước khi render dài: `TIMES="3,9.5,17,…" node preview.mjs` → `preview-mg/`.
Bản 90s cũ (`poisonhelp-launch-90s.mp4`, 12 cảnh, số liệu v1.4) vẫn giữ trong `dist/` + `media/`
làm lưu trữ, không dùng để phát hành nữa.

# PHẦN D — Video launch v2 (one-motif, 08/11/2026)

Bản **thay thế** cho PHẦN C: cùng 97,30s, cùng 14 voice, cùng mốc cắt — chỉ hình là mới, dựng theo
hướng thiết kế **one-motif** (skill `design-taste-frontend`, seed **1263126278**, sheet lưu ở
`media/promo/.taste-skill/direction.json`). Nguồn: `media/promo/launch-v2.html`.

**Ý tưởng một câu**: lấy đúng **hình thoi cảnh báo GHS** trên nhãn hoá chất làm hình khối duy nhất
của cả bộ — nó là iris chuyển cảnh, là mảng nền bị cắt, là khung số **147**, là con dấu trên phiếu ca,
là dấu đầu dòng, là ô tick, và là tấm thiệp cuối. Không dùng hình khối thứ hai.

| Thông số | Giá trị |
|---|---|
| File | `D:\Applications\task\dist\poisonhelp-launch-v2.mp4` (bản sao trong `media/`) |
| Khung / fps | 1920×1080 · 30 fps · 2919 frame · 97,300 s |
| Dựng | GSAP timeline `master`, `CUT` + `L(scene, offset)` giữ nguyên như v1 |
| Chuyển cảnh | `trans(t, inCol, accent, mode)` — thoi GHS phóng 0,34s rồi tan 0,30s; 6 kiểu: `grow`, `spin` (xoay -55°→0), và 4 gốc góc màn hình `tl/tr/bl/br` (wipe chéo) |
| Ảnh | **UI thật** crop từ `test/goldens/*.png` (780×1688) → `assets/ui/` |
| Âm thanh | `assets/mix-launch-v2.wav`, 43 input, loudnorm `I=-14:TP=-2:LRA=11` |

**13 cảnh** (mốc y hệt PHẦN C, nền đổi):

| # | Thời gian | Nền | Nội dung mới |
|---|---|---|---|
| S1 | 0 – 4,00 | `#fef9e2` | Thoi đỏ khổng lồ cắt mép phải + 2 dòng hook trượt lên |
| S2 | – 10,73 | trắng | 3 câu vấn đề, mỗi câu một thoi đỏ thay gạch chân |
| S3 | – 18,16 | teal | **Icon app 142px** trên tên **"Sơ cứu ngộ độc"** 2 dòng, badge **ANDROID · WEB · iOS SẮP CÓ**, **thoi kem 660px** đếm 147 |
| S4 | – 27,13 | trắng | **Ảnh home thật** (multiply) + 5 dòng tính năng, bỏ lưới 6 ô |
| S5 | – 33,35 | `#fef9e2` | **Ảnh library thật** tràn mép phải + gõ "cloramin" + 3 dòng |
| S6 | – 40,82 | đỏ full | Chỉ chữ: "Tay run. Mắt mờ. Vẫn cứu được." + thoi trắng viền |
| S7 | – 47,97 | `#fef9e2` | **6 bước đúng như checklist Cloramin B trên web**, tick là thoi teal bật scale |
| S8 | – 54,81 | `#1a1a1a` | **Ảnh đồng hồ thật** + cảnh báo 115 (bỏ vòng SVG tự vẽ) |
| S9 | – 62,70 | trắng | Phiếu PDF, góc vát, **con dấu thoi đỏ** "MÃ QR" |
| S10 | – 70,16 | `#fef9e2` | **"0đ" chi phí dữ liệu khi ngoại tuyến** + **4 số** chống độc (115 · Bạch Mai · Chợ Rẫy · TW Cần Thơ) |
| S11 | – 75,26 | teal | Hỏi–đáp chữ lớn, không bong bóng chat |
| S12 | – 81,66 | trắng | Thẻ vàng PARACETAMOL 08:00→04:00, góc vát, nguồn NHSAAA |
| S13 | – 97,30 | teal | Thoi kem khổng lồ (cắt mép trên) + **icon 148px** + tên app; CTA = **poisonhelp-site.vercel.app**, dòng phụ "mở ngay trên trình duyệt · Android APK 60,0 MB · iOS đang phát triển" |

**Bám sát web** (`poisonhelp-site.vercel.app`, bản 1.7) — nguồn của mọi con số và tên tính năng:
147 chất · 15 phút rửa mắt · 0đ dữ liệu · paracetamol 8 giờ · 4 số chống độc · 6 bước checklist.
Tên app trên hình và trong lời đọc là **"Sơ cứu ngộ độc"** (nhãn APK `android:label`), không dùng
tên tiếng Anh. APK 60,0 MB lấy từ `build/app/outputs/flutter-apk/app-release.apk`.

**Đa nền tảng, không phải "ra mắt Android"**: app chạy trên web + Android, iOS chưa phát hành. Vì vậy
end card lấy **tên miền web làm CTA chính** (mở được trên mọi máy), APK chỉ là lựa chọn phụ; badge S3
là **ANDROID · WEB · iOS SẮP CÓ**; voice `k12` đọc "Mở trên trình duyệt, hoặc cài trên điện thoại."
Không cảnh nào nói "ra mắt", "đã phát hành".

**Chuyển cảnh**: mỗi mốc cắt dùng một kiểu khác nhau — nguyên tắc là thoi bay vào với **màu nhấn**
(đỏ/teal/kem/mực) tương phản nền đang chiếu, rồi **đổi sang đúng màu nền cảnh mới ngay tại mốc cắt**
trước khi tan, nên mắt không thấy mảng nhạt nhoà nào. 4 mốc dùng gốc góc (`tl/tr/bl/br`) thành wipe
chéo, 4 mốc `spin` (thoi xoay -55°→0 khi phóng), còn lại phóng từ tâm.

**Đã bỏ so với v1** (vì không kiểm chứng được hoặc vướng luật nội dung): "117 test tự động"
(web ghi 121, repo có 119 test case — không con số nào khớp nên bỏ hẳn), mọi con số nhóm chất, và
mọi màn hình giả lập tự vẽ — chỗ nào có UI thật thì dùng UI thật.

**Chữ trên hình**: S10 ghi **"Mất internet."** chứ không phải "Mất mạng." — "mất mạng" đứng một
mình đọc thành mất mạng người; voice v10 đã sinh lại theo đúng câu này.

**Cách đọc số 115**: mọi lồng tiếng đọc là **"một một năm"** (đúng cách người Việt đọc số cấp cứu),
không đọc "một trăm mười lăm". Ba câu có số này — `v4`, `v6` (Mỹ Duyên) và `k13` (Kore) — đã sinh lại.
`v4` bỏ chữ "một chạm" để câu vừa khung 8,97s (7,33s sau xử lý); `v6` 6,42s trong 7,47s; `k13` 6,34s
trong 7,67s.

**"Các bước sơ cứu", không phải "kịch bản"**: câu S6 đọc và dòng gạch đầu dòng trên hình đều dùng
**"đọc to các bước sơ cứu"** — nói rõ app làm gì, thay cho từ "kịch bản" mơ hồ. `v6` đã sinh lại theo
câu này.

```bash
cd "/d/workspace Agent/poisonhelp/media/promo"
PAGE=launch-v2.html DURATION=97.30 OUT_DIR=frames-v2 node render.mjs
powershell -File mix_v2.ps1                        # → assets/mix-launch-v2.wav (43 input)
"$FF" -y -framerate 30 -i frames-v2/f%04d.png -i assets/mix-launch-v2.wav \
  -c:v libx264 -preset slow -crf 18 -pix_fmt yuv420p \
  -af loudnorm=I=-14:TP=-2:LRA=11 -c:a aac -b:a 192k -ar 48000 -movflags +faststart \
  "D:/Applications/task/dist/poisonhelp-launch-v2.mp4"
```

**Bẫy đã gặp**: `clip-path` trên phần tử GSAP scale phải đặt trong CSS của chính nó, không đặt lên
wrapper; `fromTo` cho iris cần `immediateRender:false` nếu không hình thoi hiện sẵn ở t=0; div iris
phải ≥3200×3200 mới phủ kín khung 1920×1080 ở mọi scale. Gốc góc phải tính theo **toạ độ màn hình**
(div iris đặt ở -640,-1060 nên góc màn hình = `20% 33.1%` … `80% 66.9%`), không phải `0%/100%` của div;
scale phải 2,2 mới phủ kín khung lúc cắt.

Bản 97s v1 (`poisonhelp-launch-97s.mp4`) vẫn giữ nguyên trong `dist/` + `media/` làm lưu trữ.

# PHẦN E — Ảnh teaser đăng bài (08/11/2026)

Một ảnh tĩnh **dọc 1080×1920**, không có link. Ý tưởng: biến chính **nhãn cảnh báo GHS** thành khung
chứa bộ nhận diện app — nền teal phủ kín, một thoi GHS lớn (viền đỏ 3,4%, ruột kem) đặt trọn trong
khung, bên trong là icon app (blend `multiply` để mất nền trắng), tên app và tagline.

| Thông số | Giá trị |
|---|---|
| File | `D:\Applications\task\dist\poisonhelp-teaser-1080x1920.png` (bản sao trong `media/`) |
| Khung | 1080×1920 · PNG 115 KB · nền `#1b6c7b` |
| Nguồn | `media/promo/teaser.html` — chụp bằng `poster.mjs` (`PAGE`/`WIDTH`/`HEIGHT`/`OUT`) |

**Bố cục** (lề 72px): eyebrow đỏ + `147 CHẤT ĐỘC · MỖI CHẤT CÓ NGUỒN` ở y=146 · hook "Ba giây / quyết
định / tất cả." 120px ở y=322 · thoi GHS 936×936 ở (72, 760) · lockup trong thoi (icon 252, tên 74px,
tagline 30px) · chân ảnh `Android · Web · iOS sắp có` 21px tracking .20em ở y=1792, ngoài thoi trên nền teal.

**Vì sao lockup nằm gọn trong thoi**: chữ càng xuống gần đỉnh dưới thì bề ngang thoi càng hẹp — tên app
74px cần ≥ 700px ngang nên phải đặt quanh tâm thoi (y ≈ 1268); đẩy xuống thấp hơn là chữ chạm viền đỏ.

**Không có link**: không tên miền, không QR, không "tải tại đây".

```bash
PAGE=teaser.html HEIGHT=1920 OUT=teaser.png node poster.mjs
```

Bản 4:5 (1080×1350) và bản có thẻ ảnh chụp app đã bỏ — bị đánh giá là xấu; chỉ giữ bản dọc này.

# PHẦN F — Ảnh demo sản phẩm (08/11/2026)

Ảnh **giới thiệu sản phẩm** (khác teaser: teaser chỉ có hook, ảnh này liệt kê tính năng). Cùng khổ dọc
1080×1920, nền teal đậm dần xuống đáy, chữ kem, hairline 15% kem, một máy thật bên phải.

| Thông số | Giá trị |
|---|---|
| File | `D:\Applications\task\dist\poisonhelp-demo-1080x1920.png` (bản sao trong `media/`) · 371 KB |
| Nguồn | `media/promo/demo.html` — chụp bằng `poster.mjs` |

**Cấu trúc** (lề 72px): brand + `ANDROID · WEB` → eyebrow `ỨNG DỤNG DI ĐỘNG · NGOẠI TUYẾN` → hook 112px
"Sơ cứu đúng, / ngay lúc cần." → sub 26px → hairline y=686 → danh sách 6 tính năng (cột trái 434px,
6 hàng × 157px, số 01–06 kèm dòng mô tả) → máy 478px có viền máy `#0e3a43` + bo 58/47px (khung máy thật,
không phải ảnh bo góc) → hairline y=1706 → chân `ANDROID · WEB · IOS SẮP CÓ`.

**Nguồn ảnh máy**: `assets/ui/home.png` (crop từ `test/goldens/01-home.png`, đã bỏ thanh trạng thái vì
golden bị tofu ở dải đó). Các golden khác (`05-session`, `07-chat`…) còn tofu ở nút nên chưa dùng được.

**Nội dung 6 tính năng** lấy từ web v1.7: gọi 115 một chạm · 147 chất có nguồn (CDC, US HHS, giáo trình
độc chất học) · 6 bước sơ cứu đọc to · đếm giờ rửa mắt 15 phút · phiếu PDF · ngoại tuyến 0đ dữ liệu.

```bash
PAGE=demo.html HEIGHT=1920 OUT=demo.png node poster.mjs
```

**Không có link / QR** — cùng quy ước với teaser.

