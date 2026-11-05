# Template wiki PoisonHelp — hướng dẫn cho đội biên soạn

Mục đích: đội wiki soạn trên **Google Docs** → tải ra `.txt` → chạy script để ra JSON cho app.
Sai cấu trúc là script **dừng và không cập nhật app**, nên đọc kỹ 5 quy tắc dưới đây.

## 1. Cấu trúc heading (bắt buộc)

| Cấp | Ý nghĩa | Ví dụ |
|---|---|---|
| `# ` | Tên tài liệu — **bị bỏ qua** | `# Hóa chất gia dụng` |
| `## ` | Nhóm / danh mục hiển thị trong app | `## Hóa chất gia dụng` |
| `### ` | **Tên chất độc** (mỗi chất 1 heading) | `### Cloramin B` |
| `#### ` | Không dùng (script bỏ qua, có cảnh báo) | — |

- Một file `.txt` = một danh mục (`chemicals.txt`, `plants.txt`, `drugs.txt`, `foods.txt`).
- Đoạn văn trước heading `## ` đầu tiên (mở đầu, ghi chú) **bị bỏ qua** — cứ viết thoải mái.
- Mỗi chất độc là **một heading `### `**, các trường nằm ngay dưới dạng dòng `- key: value`.

## 2. Danh sách key được phép

Mỗi dòng phải có dạng `- key: value` (gạch đầu dòng `-`, dấu hai chấm, rồi giá trị).
Key lạ sẽ bị cảnh báo và **bỏ qua**.

| Key | Kiểu | Bắt buộc | Ghi chú |
|---|---|---|---|
| `aliases` | list | không | tên gọi khác để tìm kiếm |
| `description` | chữ | không | 1–2 câu |
| `routes` | list enum | không | ⊆ `da`, `mat`, `hohap`, `anuong`, `tiem` |
| `severity` | 1 từ | **có** | `nhe` \| `nang` \| `nguyhip` |
| `source` | chữ | **có** | giáo trình / y văn — **không được để trống** |
| `antidote` | chữ | không | để trống nếu không có |
| `earlySymptoms` | list | không | triệu chứng sớm |
| `severeSymptoms` | list | không | triệu chứng nặng / cấp cứu |
| `firstAid` | list | **có** | các bước sơ cứu, đúng thứ tự |
| `avoid` | list | không | những việc **KHÔNG** làm |

`id` do script tự sinh (slug từ tên chất, bỏ dấu tiếng Việt → `Thuốc ngủ` = `thuoc-ngu`).
Chỉ ghi `- id: ...` khi cần id tiếng Anh cố định.

## 3. Quy tắc dấu phẩy cho list

- **Mỗi dấu phẩy `,` hoặc chấm phẩy `;` ngăn cách một mục.**
- Vì vậy **không dùng dấu phẩy bên trong một mục**. Nếu buộc phải có, thay bằng dấu gạch
  hoặc chấm: thay `"nôn, tiêu chảy"` → viết thành 2 mục `nôn` và `tiêu chảy`.
- Dấu phẩy trong `source` (chữ, không phải list) thì **được phép** — vd
  `Giáo trình Độc chất học, ĐH Y Dược TP.HCM`.
- Dòng quá dài bị Google Docs tự xuống dòng khi tải `.txt`: script **nối lại** dòng tiếp
  theo không có `- key:` vào trường phía trên, nên không cần lo, nhưng đừng chèn dòng
  trống giữa các bước.
- Giữ đúng **một dòng trống** giữa các chất cho dễ đọc (không bắt buộc).

## 4. Bắt buộc trước khi gửi

Mỗi chất **phải có đủ 3 trường**: `name` (chính là heading `### `), `source`, `firstAid` (≥1 bước).
Thiếu bất kỳ trường nào → script báo lỗi và **toàn bộ lần đồng bộ bị hủy** (app giữ dữ liệu cũ).

`severity` phải là **đúng 1 từ** trong `nhe` / `nang` / `nguyhip`, viết thường, không dấu.
`routes` chỉ dùng đúng 5 giá trị enum ở bảng trên — không viết `uống`, `hít`, `tiêm bắp`.

## 5. Quy trình gửi bài

1. Soạn trên Google Docs theo template này.
2. `File > Download > Plain text (.txt)`.
3. Đổi tên file đúng danh mục (`chemicals.txt`, `plants.txt`...) và bỏ vào `tools/raw/`.
4. Chạy `python tools/sync_wiki.py`.
   - Thành công: `[ok] chemicals.json: 12 chất`, exit code 0.
   - Có lỗi: danh sách `LỖI ...`, exit code 1, **JSON cũ không bị đè** → sửa Docs rồi làm lại.
5. Báo người phụ trách build lại app (assets nằm trong APK).

## 6. Ví dụ đầy đủ (copy nguyên khối này sang Google Docs)

```
# Hóa chất gia dụng

Phần mở đầu bị bỏ qua — có thể ghi chú nội bộ thoải mái.

## Hóa chất gia dụng

### Cloramin B / nước tẩy clo
- id: cloramin
- aliases: chloramine, tẩy trắng, bleach
- description: Chất tẩy rửa phổ biến; gây bỏng ăn/da, hơi khí kích ứng hô hấp.
- routes: anuong, da, mat, hohap
- severity: nang
- source: Giáo trình Độc chất học, ĐH Y Dược TP.HCM
- antidote:
- earlySymptoms: bỏng rát miệng, nôn, sặc, ho, chảy nước mắt
- severeSymptoms: khó thở, mất tiếng, ho ra máu, đau bụng dữ dội, hôn mê
- firstAid: Nếu dính da thì xả ngay nước sạch 15–20 phút, Nếu dính mắt thì rửa mắt nước sạch liên tục 15 phút rồi đến viện, Nếu uống thì KHÔNG gây nôn và cho uống một ít nước để loãng (nếu tỉnh), Gọi 115 hoặc đưa ngay cơ sở y tế
- avoid: Gây nôn, Uống giấm/chanh trung hòa, Uống nước khi hôn mê

### Paracetamol quá liều
- id: paracetamol
- aliases: acetaminophen, panadol, efferalgan
- description: Thuốc giảm đau hạ sốt; quá liều gây hoại tử gan cấp.
- routes: anuong
- severity: nang
- source: Giáo trình Dược lý học, Bộ Y tế
- antidote: N-acetylcystein (do bác sĩ chỉ định)
- earlySymptoms: buồn nôn, nôn, đổ mồ hôi, mệt mỏi
- severeSymptoms: vàng da, đau hạ sườn phải, hôn mê, xuất huyết
- firstAid: Ghi nhớ tổng liều và thời gian đã uống, Đưa ngay viện trong 8 giờ đầu để truyền giải độc, Mang vỏ thuốc còn lại theo
- avoid: Uống thêm thuốc giảm đau khác, Chờ triệu chứng mới đi viện
```

Kết quả: `id` lấy từ dòng `- id:` nếu có; nếu không ghi, script tự sinh slug từ tên
(`Cloramin B / nước tẩy clo` → `cloramin-b-nuoc-tay-clo`). Nên ghi `- id:` ngắn, cố định,
vì id được dùng để lưu lịch sử tra cứu trong app. Đội wiki **không sửa tay file JSON**.
