# PoisonHelp — Sơ cứu ngộ độc cấp tính

Ứng dụng di động (Android + iOS) hỗ trợ xử lý ngộ độc: **một chạm gọi 115**, tra cứu sơ cứu theo chất độc, khai triệu chứng để khoanh vùng chất độc (chạy hoàn toàn offline), tra cứu wiki độc học, và hỏi đáp thêm với trợ lý AI khi có mạng.

> Đồ án lớp. Nội dung y tế do đội wiki biên soạn và có ghi nguồn từng chất.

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

`.env` hiện chỉ là placeholder. Điền key thật (https://aistudio.google.com/app/apikey) rồi build lại:

```bash
printf 'GEMINI_API_KEY=<key_thật>\n' > .env
flutter build apk --release
```

Không có key thì phần chat báo "chưa cấu hình", các phần sơ cứu/chẩn đoán vẫn chạy bình thường (offline).

## Nguyên tắc an toàn

- Mọi màn hình chính đều có disclaimer: app hỗ trợ sơ cứu, **không thay thế bác sĩ**.
- Khi kết quả nghi ngờ nguy hiểm, nút gọi 115 nằm trên cùng.
- Không hiển thị liều thuốc cụ thể; giải độc chỉ nêu tên và ghi "bác sĩ chỉ định".
- Mỗi chất độc bắt buộc có `source` (giáo trình/y văn); thiếu nguồn thì pipeline chặn.

## Liên kết

- Plan kỹ thuật: `C:/Users/gia bao/.hermes/plans/2026-11-05_183753-app-socuu-ng-doc-v2.md`
- Brief từng module: `C:/Users/gia bao/.hermes/plans/poisonhelp-kit/`
- Bộ màn hình cho design: `D:/workspace Agent/cowork/docchat/design/figma/`
