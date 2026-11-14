# Tiêu chuẩn UX/UI áp dụng cho PoisonHelp

Nguồn: evondev:ui-ux · ui-ux-pro-max (nextlevelbuilder) · impeccable (pbakaus).
Bản chốt 2026-11-15 — mọi chỉnh sửa UI phải tuân theo.

## A. Bắt buộc

1. **Flat, không hiệu ứng cho đẹp.** Nền sáng đặc, card trắng, viền 1px. Không gradient, không kính mờ/blur, không shadow trang trí (shadow chỉ cho modal/dropdown).
2. **Chỉ MỘT nút chính mỗi khu vực.** Nút chính = tô màu nhấn; các nút khác để viền (outlined) hoặc text. Hai nút cùng tô đậm trong một khối = sai.
3. **Viền thay cho bóng.** Card trong trang ngăn cách bằng `BorderSide` 1px `AppColors.border`; không `BoxShadow` trên card tĩnh.
4. **Tương phản ≥ 4.5:1** cho chữ thông tin (mục tiêu ≥ 7:1). Chữ phụ tối thiểu `#4A5158` trên trắng. KHÔNG chữ xám nhạt trên nền màu.
5. **Không vỡ ở 375px:** nhãn dài tự xuống dòng, không cuộn ngang (`horizontal`), không tràn chữ. Kiểm 375 / 768 / 1024 / 1280 / 1440 / 1920.
6. **Không emoji làm icon.** Dùng icon (Material) có semanticLabel.
7. **Mọi thứ bấm được:** có `InkWell`/`GestureDetector`, vùng chạm ≥ 48–56dp, có trạng thái nhấn (ripple/scale), có focus.
8. **Đúng ngôn ngữ:** tiếng Việt, thuật ngữ y tế, không lẫn tiếng Khác.

## B. Trạng thái phải có (impeccable `harden` / evondev)

Mọi màn có danh sách/bảng/form phải xử lý: **rỗng** (có nút đi tiếp), **đang tải**, **lỗi** (có cách thử lại), **bị khoá/không có dữ liệu**.
Nút phải có trạng thái: thường / nhấn / đang tải / bị khoá.

## C. Chống "AI slop" (impeccable detector)

- Không card lồng trong card (gộp hoặc tách bề mặt).
- Không "icon tile bo vuông" ngay trên mỗi tiêu đề (chỉ dùng khi là danh sách chức năng).
- Không gradient tím–hồng, không neon, không animation harsh.
- Không dùng Inter cho tất cả (dùng font dự án: Be Vietnam Pro + Playfair).
- Không spam chữ in hoa làm trang trí.

## D. Khoảng cách & nhịp (evondev `layout`, impeccable `layout`)

- Khoảng cách dùng bộ `AppSpace` (screen 20 / gap 12 / section 24). Bo góc dùng `AppRadius` (4/8/12/20/28/32). Không tùy tiện.
- Nhịp dọc đều; nhóm thông tin cách nhau 12, các khối lớn cách 24.

## E. Kiểm chứng

- `flutter analyze` = 0 lỗi.
- `flutter test` = pass (130 test + golden).
- Mỗi màn phải có nền sáng đủ để chữ đọc được.
