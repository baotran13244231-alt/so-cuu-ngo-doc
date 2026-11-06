# BRIEF — PoisonHelp landing

**Build:** `poisonhelp-landing`
**Người đặt:** chủ dự án PoisonHelp (đồ án lớp, ĐH Trà Vinh)
**Trạng thái brief:** Self-authored under explicit creative delegation — người dùng yêu cầu "dựa vào tiêu chuẩn scroll craft tạo web giới thiệu tính năng + link tải Android/iOS".

## Khán giả

- Giảng viên chấm đồ án (mở trên laptop, 1440×900, mạng trường yếu).
- Bạn cùng lớp / đội wiki / đội design — cần thấy app làm được gì trong 60 giây.
- Người dùng thử: sinh viên, phụ huynh có trẻ nhỏ.

## Cảm giác mong muốn

Điềm tĩnh, chính xác, hơi "y tế khẩn cấp" nhưng không hù doạ. Nền giấy xương ấm,
chữ đen graphite, đỏ chỉ dùng cho 115/nguy hiểm, teal cho an toàn. Không gradient
tím, không glassmorphism, không emoji.

## Điểm cao (peak)

Act 5: **vòng đếm ngược 15:00 rút về 00:00 theo scroll** — đúng thứ app làm
(rửa mắt 15 phút), và là signature move của trang.

## Signature move

`15:00 → 00:00` scrub ring: `--sc-p` của act điều khiển `stroke-dashoffset`;
khi p ≥ 0.94, màn hình chuyển sang khối đỏ "GỌI 115 NGAY".

## Tài sản sở hữu

- 6 ảnh chụp màn hình thật của app (golden test 390×844): home, emergency,
  session, countdown, contacts, library.
- Icon app 512px.
- APK Android thật (`poisonhelp-2.1.apk`), phục vụ cùng thư mục.

Không cần ảnh sinh bằng AI, không cần KIE key.

## Nội dung (giữ nguyên văn)

Số liệu thật của dự án: 44 chất độc · 12 nhóm · 76 test tự động · chạy offline.
Không hứa "chẩn đoán", không nói thay bác sĩ.

## Ràng buộc

- Tiếng Việt có dấu, font Be Vietnam Pro (subset vietnamese) + fallback hệ thống.
- Link tải: Android = file APK trong `download/`; iOS = "đang phát triển" (thật,
  chưa có build) — không bịa link App Store.
- Trang phải chạy được khi mở qua http (không cần build step).
