# Sơ cứu ngộ độc

Ứng dụng di động (Android + iOS + web) hỗ trợ xử lý ngộ độc: **một chạm gọi 115**, tra cứu sơ cứu theo chất độc (**147 chất / 9 nhóm**, mỗi chất có nguồn y văn), khai triệu chứng để xếp hạng chẩn đoán phân biệt (chạy hoàn toàn offline), tra cứu wiki độc học, và hỏi đáp thêm với trợ lý AI khi có mạng.

**Tính năng an toàn (đợt 2):**

- **Chặn gây nôn** tự động với acid/kiềm/dung môi/chất tẩy — banner đỏ nằm trên mọi bước sơ cứu.
- **Danh bạ khẩn cấp** offline: 115 + trung tâm chống độc (Bạch Mai, Chợ Rẫy, Cần Thơ) + người thân; mỗi số có `sourceUrl` và bị test chặn nếu thiếu nguồn.
- **Đính ảnh** chai thuốc/lá cây/tổn thương vào ca bệnh.
- **Xuất phiếu PDF A5** (font Việt nhúng) để đưa nhân viên y tế, chia sẻ hoặc in.
- **Phiên "Đang sơ cứu"**: checklist từng bước, chặn thoát nhầm, tự lưu ca.
- **Đồng hồ đếm ngược** 15 phút cho rửa mắt/da: rung nhắc mỗi phút, giữ sáng màn hình.
- **SMS soạn sẵn** cho người thân (không cần internet, không tự gửi).
- **Widget 3×3 & 4×2** + **Quick Settings tile "Gọi 115"**.
- **Nhập bằng giọng nói** ở ô hỏi trợ lý AI (máy không hỗ trợ thì tự ẩn).

> Đồ án lớp. Nội dung y tế do đội wiki biên soạn và có ghi nguồn từng chất.

📘 **Cần sửa/thêm chất độc?** Đọc [`HUONG-DAN-CAP-NHAT-WIKI.md`](HUONG-DAN-CAP-NHAT-WIKI.md) — bản một trang: 4 file cần giữ, 3 lệnh, ràng buộc và bảng lỗi. Chi tiết sâu ở [`docs/WIKI-QUY-TRINH.md`](docs/WIKI-QUY-TRINH.md) và [`docs/WIKI-OTA.md`](docs/WIKI-OTA.md).

## Yêu cầu môi trường

| Thành phần | Phiên bản / ghi chú |
|---|---|
| Flutter | 3.47.9 (stable) |
| Dart | 3.13.x (đi kèm Flutter) |
| JDK | 17 (Temurin) |
| Android SDK | platform 36 + build-tools 36 + platform-tools |
| Xcode | chỉ cần khi build iOS (máy macOS) |

Máy dev hiện cài portable tại `D:\Applications\task`. Mỗi phiên terminal chạy:

```bash
source /d/Applications/task/env.sh
```

Script này export `JAVA_HOME`, `ANDROID_HOME`, `ANDROID_SDK_ROOT` và thêm `flutter`, `java`, `adb`, `sdkmanager` vào PATH.

## Chạy dự án

```bash
cd "D:/workspace Agent/poisonhelp"
source /d/Applications/task/env.sh

flutter pub get
flutter analyze        # kỳ vọng: No issues found!
flutter test           # kỳ vọng: All tests passed!
flutter run            # chọn thiết bị/emulator
flutter build apk --release
```

Chạy trên máy thật qua cáp: bật USB debugging, `flutter devices`, rồi `flutter run -d <id>`.

## Cấu trúc

```
lib/
  main.dart                 khởi động, theme, provider
  data/
    models.dart             Toxin, TriageAnswer/Result, ExposureCase
    poison_repo.dart        load JSON trong assets, search, byId
    history_service.dart    lưu ca đã khai (shared_preferences)
  logic/
    triage.dart             chẩn đoán phân biệt offline (rule-based)
    gemini_service.dart     gọi Gemini API (chat phụ, cần mạng)
  ui/                       các màn hình
  widgets/                  button, disclaimer, call script
assets/poisons/             dữ liệu wiki (JSON), có version + source
tools/sync_wiki.py          Google Docs (.txt) -> JSON
.github/workflows/ci.yml    analyze + test + kiểm schema JSON
```

## Cập nhật nội dung wiki

1. Đội wiki soạn theo `tools/template_wiki.md` rồi tải Google Docs xuống dạng **Plain text (.txt)**.
2. Bỏ file vào `tools/raw/` (tên khớp `assets/poisons/index.json`).
3. Chạy `python tools/sync_wiki.py` → in `[ok] <file>: N chất`, hoặc in lỗi và **không ghi đè** nếu dữ liệu sai.
4. Tăng `version` trong `assets/poisons/index.json` (ngày cập nhật).
5. `flutter build apk --release` lại — assets được nén trong APK nên phải build lại mới thấy nội dung mới.

## Trạng thái module

| Module | Nội dung | Trạng thái |
|---|---|---|
| M0 | Khung dự án, toolchain, git | xong |
| M1 | Models + schema JSON + repo | xong, có test |
| M2 | Trang chủ + Thư viện | xong |
| M3 | Khẩn cấp + gọi 115 + lưu ca | xong |
| M4 | Chẩn đoán triệu chứng (TDD) | xong, có test |
| M5 | Chat Gemini | xong (chưa có key thật để thử) |
| M6 | Lịch sử + Cài đặt | xong |
| M7 | Pipeline wiki Docs → JSON | xong, có test |
| M8 | Build release | APK xong · iOS chờ máy Mac |

## Cài bản APK

File build: `build/app/outputs/flutter-apk/app-release.apk` (bản copy: `D:\Applications\task\dist\PoisonHelp-1.0.0.apk`).

1. Chép file sang điện thoại Android (USB / Google Drive / Zalo).
2. Mở file → cho phép "Cài đặt từ nguồn không xác định".
3. Cài và mở. Nếu báo "Ứng dụng chưa được cài đặt": gỡ bản cũ cùng package `vn.tvu.poisonhelp.poison_help` rồi cài lại.

APK ký bằng keystore `android/app/upload-keystore.jks` (mật khẩu ở `android/key.properties`, **không commit**). Giữ 2 file này cẩn thận — mất keystore là không cập nhật được app đã cài.

## Chat Gemini

Key nằm trong `.env` (đã gitignore). Model dùng: `gemini-3-flash-preview`, dự phòng `gemini-3.1-flash-lite-preview` — danh sách ở `GeminiService.models`; Google gỡ model cũ (`gemini-2.0-flash` trả 404) nên khi API đổi tên chỉ cần sửa một chỗ này.

```bash
printf 'GEMINI_API_KEY=<key_thật>\n' > .env
flutter build apk --release
```

Không có key thì phần chat báo "chưa cấu hình", các phần sơ cứu/chẩn đoán vẫn chạy bình thường (offline).

## Giao diện

Toàn bộ màu/kích thước lấy từ `lib/ui/theme.dart` (token của bộ Figma `docchat/design/figma/00-design-system.svg`): nền `#F6F7F9`, card trắng viền `#E4E7EC` bo 16, đỏ `#B3261E` chỉ dùng cho cấp cứu/115, vàng `#8A5B00`/`#FFF6E2` cho cảnh báo, ngọc `#0E7168` cho an toàn, xanh `#1F5FA8` cho hành động thường. Thang chữ 26/20/16/14/12/10.5, lề 20, nhịp 8pt.

**Không hard-code màu trong màn hình** — thêm màu mới thì bổ sung vào `AppColors` rồi dùng lại.

## Build iOS (không cần máy Mac)

`codemagic.yaml` có sẵn workflow `ios-release`: build `flutter analyze` + `flutter test` + `flutter build ios --release --no-codesign`, đóng gói `.ipa` để cài qua Diawi/TestFlight. Cần: repo trên GitHub + tài khoản Codemagic + App Store Connect API key (nếu muốn ký để phát hành). Có Mac thì chạy trực tiếp: `flutter build ios --release`.

## Widget màn hình chính (Android)

Sau khi cài APK:

1. Giữ lâu màn hình chính → **Widgets** → tìm **Sơ cứu ngộ độc**.
   - Widget **3×3**: GỌI 115 / Khai triệu chứng / Sơ cứu theo chất.
   - Widget **4×2**: hiện **ca gần nhất** (tên chất + giờ) + 3 nút 115 / Khai triệu chứng / Mở app.
2. **Quick Settings tile**: kéo thanh thông báo → bút chì/Sửa → kéo tile **"Gọi 115"** vào. Bấm là mở thẳng dialer 115.

Widget 4×2 đọc ca gần nhất từ `SharedPreferences` (key `flutter.poisonhelp_last_case`) do Flutter ghi sau mỗi lần lưu ca; `MainActivity.refreshWidgets()` vẽ lại cả hai widget qua `AppWidgetManager`.

## Bản web (desktop/máy tính)

Giao diện web dùng **bố cục hai khung khi màn ≥ 900px**: rail trái (thương hiệu, nút 115 lớn, điều hướng, cảnh báo) + pane phải cuộn được, chữ phóng 1,12× cho dễ đọc. Dưới 900px tự trở về một cột như điện thoại (`HomeScreen.wideBreakpoint`).

File `.env` **không được đóng gói** vào bản web, nên key phải truyền lúc build:

```bash
flutter build web --release --dart-define=GEMINI_API_KEY=<key_thật>
python -m http.server 8080 -d build/web
# mở http://localhost:8080  (BẮT BUỘC qua http:// — mở index.html bằng file:// sẽ trắng trang)
```

Hoặc host thư mục `build/web` lên Vercel/Netlify/GitHub Pages.

**Giới hạn cần biết:** trên trình duyệt nút gọi 115 không mở dialer (máy tính không có), và key nằm trong JS nên ai mở DevTools cũng đọc được. Web chỉ dùng để demo/xem giao diện; sản phẩm chính vẫn là APK (và iOS).

Gemini REST đã kiểm CORS: `Access-Control-Allow-Origin` trả đúng origin → chat chạy được trên web.

## Kiểm thử

```bash
flutter test                                        # 125 pass / 2 skip (offline)
# test gọi API thật (cần mạng + key):
flutter test test/gemini_live_test.dart --run-skipped --dart-define=GEMINI_API_KEY=<key>
```

Test live kiểm đúng lỗi từng gặp: model Gemini 3 là model suy luận, phải đặt
`thinkingConfig.thinkingBudget = 0` — nếu không, phần "suy nghĩ" ăn hết
`maxOutputTokens` và câu trả lời bị cắt sau khoảng 1,5 dòng.

## Nguyên tắc an toàn

- Mọi màn hình chính đều có disclaimer: app hỗ trợ sơ cứu, **không thay thế bác sĩ**.
- Khi kết quả nghi ngờ nguy hiểm, nút gọi 115 nằm trên cùng.
- Không hiển thị liều thuốc cụ thể; giải độc chỉ nêu tên và ghi "bác sĩ chỉ định".
- Mỗi chất độc bắt buộc có `source` (giáo trình/y văn); thiếu nguồn thì pipeline chặn.

## Liên kết

- Plan kỹ thuật: `C:/Users/gia bao/.hermes/plans/2026-11-05_183753-app-socuu-ng-doc-v2.md`
- Cập nhật wiki qua mạng (OTA): [`docs/WIKI-OTA.md`](docs/WIKI-OTA.md)
- Brief từng module: `C:/Users/gia bao/.hermes/plans/poisonhelp-kit/`
- Bộ màn hình cho design: `D:/workspace Agent/cowork/docchat/design/figma/`
