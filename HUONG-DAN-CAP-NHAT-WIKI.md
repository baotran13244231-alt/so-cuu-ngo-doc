# Cập nhật wiki — bản một trang

Dùng khi cần **thêm/sửa chất độc** rồi đẩy cho mọi máy đã cài app, **không cần build lại APK**.

Tài liệu sâu: [`docs/WIKI-QUY-TRINH.md`](docs/WIKI-QUY-TRINH.md) (quy trình 6 bước, bảng lỗi) · [`docs/WIKI-OTA.md`](docs/WIKI-OTA.md) (cơ chế tải, manifest, mã lỗi).

---

## 1. Giữ đúng 4 thứ này là đủ (1,3 MB)

| Đường dẫn | Vai trò |
|---|---|
| `tools/raw/*.txt` (9 file) | **Nội dung 147 chất — sửa ở đây** |
| `tools/sync_wiki.py` | Sinh `assets/poisons/*.json`, sai cấu trúc thì dừng, không ghi đè |
| `tools/publish_wiki.py` | Đóng gói OTA + `manifest.json` có sha256 |
| `assets/poisons/index.json` | `version` (ngày) + danh sách 9 nhóm |

Không cần: mã nguồn Flutter, Android SDK, keystore. Chỉ cần Python 3 + quyền deploy lên Vercel.

## 2. Ba lệnh

```bash
# (1) sinh JSON từ nguồn — đọc "[ok] <file>: N chất"
python tools/sync_wiki.py

# (2) mở assets/poisons/index.json, đổi "version" thành NGÀY HÔM NAY (YYYY-MM-DD)

# (3) đóng gói + phát hành
python tools/publish_wiki.py --out /d/Applications/task/dist/site-deploy/wiki
cd /d/Applications/task/dist/site-deploy && vercel --prod
```

Kiểm sau khi deploy:

```bash
curl -s https://poisonhelp-site.vercel.app/wiki/manifest.json | head -5   # phải thấy version mới
```

## 3. Trên máy đã cài app, chuyện gì xảy ra

| Bước | Nơi xử lý |
|---|---|
| Mở app → tự kiểm tra gói mới (không chặn khởi động) | `lib/main.dart:79` |
| Có bản mới → Cài đặt hiện *"Có bản mới: &lt;version&gt;"* + nút tải | `lib/ui/widgets/wiki_update_tile.dart` |
| Bấm tải → tải về, **kiểm sha256 + validate nội dung trước khi thay** | `lib/data/wiki_updater.dart` |
| Ghi vào `Documents/wiki/<version>`, giữ 2 bản gần nhất | `lib/data/wiki_updater.dart` |
| Hiện *"Đóng rồi mở lại app để dùng dữ liệu mới ở mọi màn."* | `wiki_update_tile.dart` |

Không cài lại app, không mất lịch sử ca. Người dùng **phải bấm tải một lần** (cố ý — không tự ý thay nội dung y tế sau lưng người dùng).

## 4. Ràng buộc kỹ thuật (script/app sẽ chặn nếu sai)

- `version` đúng dạng `YYYY-MM-DD` và **lớn hơn** bản đang cài mới hiện nút cập nhật.
- Gói tối đa **20 file**, **512 KB/file**, **5 MB tổng**; tên file chỉ `[a-z0-9-].json`. Hiện tại: 10 file / 460 KB.
- Mỗi chất: heading `### Tên chất`, các dòng `- key: value`. **Bắt buộc** có `severity`, `source` (không rỗng), `firstAid` (≥1 bước).
- Trong list, **mỗi dấu phẩy là một mục** → không dùng phẩy bên trong một mục.
- `minAppVersion` được so với hằng số `kAppVersion = '1.2.0'` hard-code trong `lib/data/wiki_updater.dart` (không phải version thật). Cứ publish với `--min-app 1.1.0`; muốn nâng thì phải sửa hằng số đó **và** phát hành APK mới.
- `symptoms.json` **không** nằm trong gói OTA — sửa bộ câu hỏi khai triệu chứng thì **bắt buộc build lại APK**.

## 5. Khi nào vẫn phải build APK mới

| Thay đổi | OTA đủ? |
|---|---|
| Nội dung chất trong `tools/raw/*.txt` | Đủ |
| Thêm/bớt chất | Đủ (nhớ tăng `version`) |
| Sửa `symptoms.json` (bộ câu hỏi triage) | **Không — phải build APK** |
| Sửa mã Dart, giao diện, logic chấm điểm | **Không — phải build APK** |
| Đổi tên miền chứa wiki | **Không** — URL nằm trong code (`WIKI_MANIFEST_URL`) |

## 6. Máy này: ba điểm cần biết

- Bộ toolchain nằm ở `D:\Applications\task`; mỗi phiên terminal chạy trước: `source /d/Applications/task/env.sh`.
- **Chưa có Python dùng được từ terminal** (bản Microsoft Store bị hỏng alias). Cài bằng `winget install Python.Python.3.12`, hoặc nhờ Hermes chạy bằng interpreter nội bộ.
- Vercel CLI: tài khoản `baococ13244231-3063`, project `poisonhelp-site`; chạy `vercel --prod` **trong** thư mục `site-deploy`.

## 7. Bảng lỗi nhanh

| Hiện tượng | Nguyên nhân thường gặp |
|---|---|
| App không thấy bản mới | Chưa tăng `version` trong `index.json`, hoặc deploy sai thư mục (phải là `<site>/wiki/`) |
| `sync_wiki.py` dừng, báo thiếu trường | Thiếu `severity` / `source` / `firstAid`, hoặc key viết sai chính tả (key lạ bị bỏ qua kèm cảnh báo) |
| Một mục bị tách thành nhiều mục rác | Có dấu phẩy bên trong một mục của list |
| Tải xong báo lỗi và không áp dụng | sha256 lệch → publish lại (`publish_wiki.py`), đừng sửa tay file trong `wiki/` |
| Điện thoại báo "cần cập nhật app" | `minAppVersion` trong manifest cao hơn `kAppVersion` |
| Sửa câu hỏi nhưng máy khác không đổi | `symptoms.json` không đi OTA — phải phát hành APK |

## 8. Không muốn làm thủ công?

Nhắn Hermes: *"cập nhật wiki: &lt;nội dung cần sửa&gt;"*. Hermes sẽ sửa `tools/raw`, chạy `sync_wiki.py`, tăng `version`, publish, deploy và **kiểm chứng từng file bằng sha256 trên bản live** trước khi báo xong.
