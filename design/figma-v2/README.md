# PoisonHelp — bộ khung v2: tối giản, khẩn cấp

Bản thiết kế lại từ bộ 00–16 hiện có trong Figma. Mục tiêu: **bớt trang trí, tăng tốc độ đọc, làm rõ việc khẩn cấp**.

## Đã bỏ gì

| Bản cũ | Bản v2 | Lý do |
|---|---|---|
| Tiêu đề + phụ đề "Hỗ trợ khẩn cấp 24/7" | Chỉ một nhãn nhỏ "SƠ CỨU NGỘ ĐỘC" | Hai dòng tiêu đề đẩy nút 115 xuống thấp |
| Nút 115 bo tròn, nằm trong thẻ | Khối 115 toàn chiều rộng, **bo góc 0** | Bo tròn làm nó giống một card thông thường |
| Thẻ trắng + icon màu pastel + chevron | Hàng chữ + đường kẻ tóc 1px | Mỗi icon màu là một tín hiệu thị giác cạnh tranh |
| 6 nhóm thẻ ở trang chủ | 3 hàng chọn + 1 ghi chú | Giảm quyết định trước khi hành động |
| Chữ 14–20 | 17–44, tiêu đề màn 26–30 | Đọc trong hoảng loạn cần chữ lớn |
| Xanh/lam/lục dùng cho icon | Một đỏ duy nhất cho 115 và nguy hiểm | Màu cảnh báo bị pha loãng khi dùng nhiều nơi |

## Màn hình

| # | Tên | Vai trò | Điểm khác biệt |
|---|---|---|---|
| 00 | Hệ thống | token + quy tắc | 6 màu, 4 cấp chữ, 5 quy tắc cứng |
| 01 | Trang chủ | chọn hướng xử trí | 115 chiếm dải đỏ toàn ngang, vuông góc |
| 02 | Chọn chất độc | tra theo tên | danh sách dày, không icon, 44 chất |
| 03 | Chi tiết chất | bước sơ cứu | "KHÔNG gây nôn" là khối đỏ duy nhất trong nội dung |
| 04 | Khai triệu chứng | hỏi từng câu | 3 lựa chọn lớn, một đáp án mỗi lần |
| 05 | Kết quả | mức cấp cứu | 4 việc trước khi xe đến + thanh 115 đáy |
| 06 | Đang sơ cứu | checklist | tiến trình 3px, nút hoàn tất dính đáy |
| 07 | Đồng hồ 15 phút | rửa mắt/da | nền than, số 76px, vòng tiến trình mảnh |
| 08 | Cài đặt | dữ liệu, danh bạ | hàng gọn, không icon |

## Token

```
ink      #0E1116   chữ, khối chính
danger   #C42B22   115 và cảnh báo nguy hiểm — không dùng chỗ khác
safe     #0F6F66   bước đã làm
muted    #6B7280   chữ phụ, nhãn
line     #E4E2DC   kẻ 1px
soft     #F5F3EF   nền phụ

display 44/48 800 · h1 28/34 800 · h2 20/26 600
body 17/26 600 · phụ 14/22 400 · nhãn 11/14 ls1.6
lưới 8pt · lề 20 · nút 52 · card 12 · 115 bo 0
```

## Đưa vào Figma (một lần, ~20 giây)

1. Mở `poisonhelp-v2-board.svg` (bảng gộp 9 màn) **hoặc** cả thư mục này.
2. Trong Figma: bấm vào **vùng canvas trống** (đừng chọn frame nào — nếu đang chọn frame, file sẽ bị lồng vào trong frame đó).
3. Kéo file từ Explorer thả vào canvas. Figma tạo frame, chữ giữ nguyên dạng text sửa được.
4. Nếu muốn 9 frame rời: kéo **cả 9 file** cùng lúc thay vì bảng gộp.

Lưu ý về tài khoản: file đang ở gói **Starter (3 page)** và đã dùng đủ 3 page, nên **không tạo thêm page mới được** — hãy dán vào page `man hinh` hoặc tạo file mới.

## Kiểm chứng đã làm

- 9/9 file là XML hợp lệ, đúng 390×844 (riêng 00 cao 1200).
- Đã render từng màn ở đúng tỉ lệ và soi bằng mắt: không chữ chồng, không tràn mép, không cắt.
- Ảnh xem trước: `D:\Applications\task\dist\figma-v2-preview\*.png`.
- Chưa kiểm: hành vi khi import vào Figma (chữ có giữ baseline đúng như SVG gốc hay lệch vài px).
