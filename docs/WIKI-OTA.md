# Cập nhật wiki qua mạng (OTA)

Tài liệu mô tả cơ chế phát hành và nhận dữ liệu wiki mới **không cần build lại APK**, đang chạy trong repo này (commit `4d8b4c0`).

| Thành phần | File |
|---|---|
| Nguồn dữ liệu 3 tầng (asset / đĩa / phân giải) | `lib/data/wiki_source.dart` |
| Bộ kiểm tra – tải – cài | `lib/data/wiki_updater.dart` |
| Giao diện Cài đặt (khối "Dữ liệu wiki") | `lib/ui/widgets/wiki_update_tile.dart` |
| Chip ở Home | `lib/ui/widgets/wiki_update_tile.dart` (`WikiUpdateChip`) |
| Đóng gói bundle + sha256 | `tools/publish_wiki.py` |
| Kéo Google Doc về (thô) | `tools/pull_wiki.py` |
| Pipeline pull → sync → publish --check | `tools/wiki_pipeline.sh` |
| Test | `test/wiki_updater_test.dart`, `test/wiki_source_test.dart`, `test/wiki_tile_test.dart` |

Server hiện tại: <https://poisonhelp-site.vercel.app/wiki/manifest.json> (kiểm 2026-11-06: HTTP 200, `Content-Type: application/json; charset=utf-8`).

---

## 1. OTA ở đây là gì

OTA trong dự án này = **chỉ cập nhật dữ liệu wiki** (`assets/poisons/*.json`: 6 file nội dung + `index.json`, tổng 44 chất tại bản `2026-11-05`).

Luồng: app tải một bundle JSON từ Vercel, xác minh `sha256` từng file, validate nội dung, rồi ghi vào thư mục dữ liệu riêng của app. Lần đọc dữ liệu tiếp theo sẽ lấy bản trên đĩa thay cho bản trong APK.

**OTA KHÔNG làm những việc sau:**

- **Không cập nhật code, không cập nhật APK.** Dart code, giao diện, logic sơ cứu, danh bạ khẩn cấp, model — tất cả vẫn nằm trong APK; muốn đổi phải phát hành bản mới. App chỉ `json.decode` dữ liệu tải về, **không bao giờ thực thi** nội dung từ mạng.
- **Không ghi đè asset trong APK.** Bản tải về nằm ở `<appDocs>/wiki/<version>/`; asset luôn còn nguyên làm fallback.
- **Không chạy nền, không tự tải khi đang sơ cứu.** `check()` chỉ chạy một lần sau khung hình đầu tiên (`addPostFrameCallback` trong `main.dart`). Không có background service, không có WorkManager. Tải chỉ xảy ra khi người dùng bấm (Cài đặt → "Tải", hoặc chip ở Home).
- **Không đổi dữ liệu đang dùng giữa phiên đọc.** Con trỏ `current.json` chỉ được ghi sau khi toàn bộ gói đã tải, xác minh và validate xong. UI nhắc "Đóng rồi mở lại app để dùng dữ liệu mới ở mọi màn" vì `PoisonRepo` đã nạp dữ liệu cũ vào bộ nhớ từ lúc khởi động.
- **Không đảm bảo chống giả mạo server.** Xem mục 6.

---

## 2. Luồng dữ liệu

```
 Google Docs (đội wiki soạn, theo tools/template_wiki.md)
      │  File > Download > Plain text (.txt)        ← hoặc tools/pull_wiki.py (bản dump thô)
      ▼
 tools/raw/*.txt            (chemicals.txt, drugs.txt, natural.txt, ...)
      │  python tools/sync_wiki.py
      │  parse + validate toàn bộ trước khi ghi; lỗi → exit 1, JSON cũ giữ nguyên
      ▼
 assets/poisons/*.json      index.json (version: "YYYY-MM-DD") + 6 file chất
      │  python tools/publish_wiki.py --out <site-deploy>/wiki
      │  tính bytes + sha256 từng file, sinh manifest.json
      ▼
 dist/wiki/  hoặc  /d/Applications/task/dist/site-deploy/wiki/
      │  vercel deploy --prod --yes
      ▼
 https://poisonhelp-site.vercel.app/wiki/
      manifest.json · index.json · general.json · chemicals.json
      drugs.json · pesticides.json · natural.json · solvents.json
      │
      │  App khởi động: GET manifest.json (timeout 6s, Cache-Control: no-cache)
      │  so version + minAppVersion
      ▼
 WikiUpdater.download()   (chỉ khi người dùng bấm)
      │  GET từng file → kiểm bytes + sha256 → ghi .tmp-<version>/
      │  parseWikiFiles() validate nội dung
      ▼
 <appDocs>/wiki/<version>/  +  current.json (ghi qua file tạm rồi rename)
      │
      ▼
 WikiSource.resolveSource():  đĩa (nếu hợp lệ)  →  asset (fallback)
```

---

## 3. Định dạng `manifest.json`

Trường bắt buộc và ràng buộc phía app (`WikiManifest.parse`):

| Trường | Kiểu | Ràng buộc | Hành vi khi sai |
|---|---|---|---|
| `schema` | int | phải `== 1` | `FormatException` → `invalid-manifest` |
| `version` | string | khớp `^\d{4}-\d{2}-\d{2}$` | → `invalid-manifest` |
| `files` | array | không rỗng, ≤ 20 phần tử | → `invalid-manifest` |
| `files[].name` | string | khớp `^[a-z0-9][a-z0-9\-]*\.json$` | → `invalid-manifest` (đây là hàng rào chặn `../`) |
| `files[].bytes` | int | `> 0` và `≤ 524288` (512 KB) | → `invalid-manifest` |
| `files[].sha256` | string | đúng 64 ký tự hex thường | → `invalid-manifest` |
| `minAppVersion` | string | khớp `^\d+\.\d+\.\d+$`, mặc định `"1.0.0"` nếu thiếu | → `invalid-manifest` |
| tổng `bytes` | — | `≤ 5242880` (5 MB) | → `invalid-manifest` |
| `generatedAt` | string | **không được app đọc** (chỉ để người đọc biết) | bỏ qua |

Bản thật đang phục vụ (lấy bằng `curl -s https://poisonhelp-site.vercel.app/wiki/manifest.json`):

```json
{
  "schema": 1,
  "version": "2026-11-05",
  "generatedAt": "2026-11-06T05:42:31Z",
  "minAppVersion": "1.1.0",
  "files": [
    {"name": "index.json", "bytes": 575, "sha256": "ff6b702facc1288630f2949ed56a386ad9e5991c2c6764886b2af13d17900fde"},
    {"name": "general.json", "bytes": 7633, "sha256": "ed0ceb0b5da303f8b2c1f5b2d52d5207b85815347269b4623c6679aa81889fc1"},
    {"name": "chemicals.json", "bytes": 1401, "sha256": "c025c1ee0df3b111c452ff82960ab3da27553b66b4e5033852319b80e613a47a"},
    {"name": "drugs.json", "bytes": 6499, "sha256": "03b34598c091aca181b946371fb38138c15db86d2cb9d6fbaaa77caabce19a71"},
    {"name": "pesticides.json", "bytes": 21656, "sha256": "29304ae76a365686ee030ecf88497cb2222254ae4043cb51a7abb71943196ced"},
    {"name": "natural.json", "bytes": 19577, "sha256": "c3ccf6493ff98be7fe651388a9952048f69da718071bbfcb7fa611d7a0b2b4a1"},
    {"name": "solvents.json", "bytes": 29339, "sha256": "fe35d431cfa3aa74b0f98ff69ff4fb38f49d4071578bae7608b636f9585b4e2d"}
  ],
  "totalBytes": 86680
}
```

Ghi chú đã kiểm bằng lệnh:

- 7 file, tổng `86680` byte (84,6 KB) — `Content-Length` của manifest là `1229` byte.
- `sha256` tính trên **bytes của file**, không phải chuỗi sau khi parse.
- `version` lấy từ `assets/poisons/index.json`, **không** có version thứ hai.
- `symptoms.json` (câu hỏi chẩn đoán) **không** nằm trong bundle vì `index.json` không liệt kê nó — OTA chỉ phát hành những file được `index.json` trỏ tới.

---

## 4. Phát hành dữ liệu mới

### 4.1 Sinh JSON từ Google Docs

```bash
cd "D:/workspace Agent/poisonhelp"
python tools/sync_wiki.py
```

Kỳ vọng: mỗi file một dòng `[ok] <tên file>: N chất`, theo thứ tự trong `index.json`. Với dữ liệu hiện tại (44 chất) số chất từng file là: `general 3 · chemicals 1 · drugs 4 · pesticides 12 · natural 9 · solvents 15`. (Chưa đo lại output nguyên văn trong phiên này — script ghi đè `assets/poisons/*.json` nên không chạy thử khi đang có test song song.)

Có bất kỳ lỗi schema/thiếu `source`/trùng `id` → in danh sách lỗi, `[FAIL] N lỗi — assets/poisons/*.json giữ nguyên`, exit 1. **Dừng ở đây**, sửa doc rồi chạy lại.

### 4.2 Tăng version

Sửa `version` trong `assets/poisons/index.json` thành ngày phát hành, dạng `YYYY-MM-DD`:

```json
{ "version": "2026-11-20", "files": [ ... ] }
```

Version phải **mới hơn** bản đang cài; app so thứ tự (ngày so theo chuỗi, `x.y.z` so theo số). Cùng version hoặc bản cũ hơn → `upToDate`, không hạ cấp.

### 4.3 Đóng gói

Kiểm tra trước, không ghi gì:

```bash
python tools/publish_wiki.py --check
```

Output thật:

```
version 2026-11-05 · 7 file · 84.6 KB · minApp 1.1.0
       0.6 KB  ff6b702f  index.json
       7.5 KB  ed0ceb0b  general.json
       1.4 KB  c025c1ee  chemicals.json
       6.3 KB  03b34598  drugs.json
      21.1 KB  29304ae7  pesticides.json
      19.1 KB  c3ccf649  natural.json
      28.7 KB  fe35d431  solvents.json
[check] hợp lệ, không ghi gì.
```

Ghi bundle thật vào thư mục deploy của site:

```bash
python tools/publish_wiki.py --out /d/Applications/task/dist/site-deploy/wiki --min-app 1.1.0
```

Kỳ vọng: cùng bảng trên, dòng cuối `[ok] /d/Applications/task/dist/site-deploy/wiki/manifest.json`.

`publish_wiki.py` chặn các trường hợp: thiếu `assets/poisons/index.json`, `index.json` không có `version`, không liệt kê file nào, > 20 file, file nguồn không tồn tại, một file > 512 KB. Nó **không** kiểm tổng 5 MB — nếu vượt, app sẽ từ chối manifest (`invalid-manifest`) và giữ dữ liệu cũ.

### 4.4 Deploy

```bash
cd /d/Applications/task/dist/site-deploy && vercel deploy --prod --yes
```

Thư mục này chứa cả trang giới thiệu (`index.html`, `app/`, `download/`) và `wiki/`, nên deploy lại toàn site. Kỳ vọng cuối output có một dòng `Production: https://poisonhelp-site-<hash>-gb-9cd6.vercel.app`.

### 4.5 Kiểm chứng phát hành

```bash
curl -s https://poisonhelp-site.vercel.app/wiki/manifest.json \
  | python -c "import sys,json;d=json.load(sys.stdin);print(d['version'],len(d['files']),d['totalBytes'])"
```

Kỳ vọng với bản hiện tại:

```
2026-11-05 7 86680
```

Kiểm thêm từng file tải được (đừng chỉ tin manifest):

```bash
for f in index general chemicals drugs pesticides natural solvents; do
  printf '%-12s %s\n' "$f" "$(curl -s -o /dev/null -w '%{http_code}' https://poisonhelp-site.vercel.app/wiki/$f.json)"
done
```

Kỳ vọng: 7 dòng `200`. Nếu Vercel còn cache cũ, `curl -sI` sẽ thấy `X-Vercel-Cache: HIT` và `Age` lớn — chờ vài giây rồi kiểm lại, hoặc thêm query `?v=$(date +%s)`.

---

## 5. Cây thư mục trên máy sau khi cập nhật

`getApplicationDocumentsDirectory()` (path_provider) trên Android là `/data/data/vn.tvu.poisonhelp.poison_help/app_flutter`.

```
<appDocs>/
└── wiki/
    ├── current.json              {"version":"2026-11-05"}      ← con trỏ, nguồn sự thật duy nhất
    ├── 2026-11-05/
    │   ├── index.json            575 B
    │   ├── general.json          7 633 B
    │   ├── chemicals.json        1 401 B
    │   ├── drugs.json            6 499 B
    │   ├── pesticides.json       21 656 B
    │   ├── natural.json          19 577 B
    │   └── solvents.json         29 339 B
    └── 2026-10-28/               bản trước (giữ lại để rollback thủ công)
```

Trong lúc đang tải còn có `wiki/.tmp-<version>/`; thư mục này được `rename` thành `wiki/<version>/` khi xong, hoặc bị xoá nếu lỗi. `current.json.tmp` chỉ tồn tại trong khoảng vài ms khi ghi con trỏ.

Quy tắc dọn dẹp (`_pruneOldVersions(keep: 2)`): sắp xếp tên thư mục giảm dần (vì `YYYY-MM-DD` nên đúng thứ tự thời gian), giữ 2 thư mục mới nhất, xoá phần còn lại, **không bao giờ xoá** thư mục đang là `currentVersion`. Lỗi khi dọn dẹp bị bỏ qua (không ảnh hưởng dữ liệu đang dùng).

Tắt app rồi mở lại (hoặc `adb shell run-as vn.tvu.poisonhelp.poison_help ls files/../../app_flutter/wiki` trên bản debug) để xác nhận.

---

## 6. Các lớp bảo vệ

| Lớp | Cơ chế | File |
|---|---|---|
| Toàn vẹn | `sha256` từng file, so với manifest sau khi tải; sai 1 byte → bỏ cả gói | `wiki_updater.dart:263` |
| Kích thước | `bytes` khai báo phải khớp `bodyBytes.length`; trần 512 KB/file, 5 MB/gói, 20 file | `wiki_updater.dart:262`, `:58-60` |
| Path traversal | `name` phải khớp `^[a-z0-9][a-z0-9\-]*\.json$` → `../x.json`, `/etc/passwd`, `a/b.json` đều bị từ chối ở bước parse manifest, **trước khi** có bất kỳ lệnh ghi nào | `wiki_updater.dart:63, 89` |
| Validate trước khi cài | `parseWikiFiles()` (dùng chung với `PoisonRepo`) parse toàn bộ nội dung trong RAM: phải có `index.json`, có `version`, đủ file được liệt kê, ≥ 1 chất. Sai → `invalid-content`, `.tmp` bị xoá | `wiki_updater.dart:274`, `poison_repo.dart:85` |
| Ghi nguyên tử | Tải vào `.tmp-<version>/` → validate → `rename` cả thư mục → ghi `current.json` qua `current.json.tmp` rồi `rename` | `wiki_updater.dart:247-303` |
| Rollback | Bản cũ còn trên đĩa (2 bản gần nhất). Lỗi bất kỳ → `.tmp` bị xoá, `current.json` không đổi → app tiếp tục dùng bản cũ | `wiki_updater.dart:284-293` |
| Fallback asset | `resolveSource()` và `ResolvingWikiSource.read()`: thiếu file, JSON hỏng, thư mục không tồn tại → đọc `assets/poisons/` trong APK. Không có đường nào để app "không có dữ liệu" | `wiki_source.dart:50`, `wiki_updater.dart:171-184` |
| Giới hạn tương thích | `minAppVersion` > `kAppVersion` → `upToDate`, không tải (gói schema mới không làm sập app cũ) | `wiki_updater.dart:223` |

### Hạn chế phải biết

1. **`sha256` nằm cùng manifest nên không chống được kẻ sửa cả manifest.** Ai kiểm soát được `manifest.json` thì sửa được cả hash lẫn file; app sẽ thấy "hợp lệ". Hiện tại hàng rào thật là HTTPS + quyền ghi vào project Vercel, **không phải** mật mã. Muốn chống giả mạo cần **ký manifest bằng Ed25519**: khóa công khai nhúng trong app (`--dart-define` hoặc hằng trong code), `publish_wiki.py` ký bằng khóa riêng giữ ngoài repo, app verify chữ ký trước khi parse. Chưa làm.
2. **Không có rollback tự động.** Bản trước còn trên đĩa nhưng `ResolvingWikiSource` chỉ fallback về **asset**, không thử version trước. Gói "validate được nhưng nội dung sai về y khoa" vẫn được cài. Rollback hiện là thao tác tay: sửa `<appDocs>/wiki/current.json` về version trước (hoặc xoá `current.json` để quay về asset).
3. **Không kiểm thứ tự version.** `check()` chỉ so bằng; server trả version cũ hơn bản đang cài vẫn hiện "Có bản mới".
4. **Nội dung đã validate schema nhưng chưa validate y khoa.** Máy chỉ biết JSON đúng cấu trúc; người duyệt nội dung là bắt buộc trước khi deploy (xem mục 9).
5. Ghi đè `current.json` bằng `rename` lên file đã tồn tại chạy tốt trên Android/iOS; trên Windows desktop `rename` lên file đang tồn tại có thể ném lỗi → `failed('network')` dù dữ liệu mới đã nằm trên đĩa và con trỏ vẫn trỏ bản cũ (an toàn, nhưng UI báo sai mã lỗi).

---

## 7. Mã lỗi

Mã nằm trong `WikiUpdater.error`; `WikiUpdateTile` ánh xạ sang câu tiếng Việt.

| Mã | Nơi phát sinh | App phản ứng |
|---|---|---|
| `network` | `check()`: exception không phải `FormatException` (mất mạng, DNS, timeout 6s, TLS); `download()`: exception ngoài dự phòng | `state = failed`; xoá `.tmp-<version>`; giữ nguyên dữ liệu đang dùng. UI: "Không kiểm tra được (mạng)" |
| `checksum` | `download()`: `sha256` tính lại ≠ manifest | Bỏ gói, xoá `.tmp`; `current.json` không đổi. UI: "Gói tải về bị lỗi toàn vẹn — giữ nguyên dữ liệu cũ" |
| `invalid-manifest` | `check()`: JSON sai, `schema ≠ 1`, version sai dạng, tên file lạ (`../`), `bytes`/`sha256` sai, > 20 file, > 5 MB, `minAppVersion` sai dạng | `state = failed`, không có gì để tải. UI: "Máy chủ trả manifest không hợp lệ" |
| `invalid-content` | `download()`: `parseWikiFiles()` ném `FormatException` (thiếu `index.json`, thiếu file được liệt kê, JSON hỏng, 0 chất) | Xoá `.tmp`, giữ bản cũ. UI: "Nội dung gói không đọc được" |
| `size-mismatch` | `download()`: `bodyBytes.length != files[].bytes` | Xoá `.tmp`, giữ bản cũ. UI: "Kích thước file không khớp" |
| `server-<code>` | `check()`: HTTP ≠ 200 của manifest; `download()`: HTTP ≠ 200 của một file (vd `server-404`, `server-500`, `server-403`) | Xoá `.tmp`, giữ bản cũ. UI: "Không kiểm tra được (server-404)" (nhánh mặc định in mã trong ngoặc) |

Cần phân biệt: **kiểm tra** lỗi thì chỉ hỏng phần UI trạng thái, dữ liệu không bị đụng tới. **Tải** lỗi thì `.tmp` bị xoá, `current.json` chưa từng bị ghi — dữ liệu cũ nguyên vẹn.

---

## 8. Kiểm thử thủ công trên máy thật

Chuẩn bị: bản release đã cài, có mạng.

1. Ghi lại version đang dùng: mở app → **Cài đặt** → khối "Dữ liệu wiki" hiện `Đang dùng: 2026-11-05` (hoặc "bản đi kèm app" nếu chưa từng OTA).
2. Phát hành một version mới theo mục 4 (ví dụ đổi `version` thành ngày hôm nay, thêm/sửa một chất, `sync_wiki.py`, `publish_wiki.py --out ...`, `vercel deploy`). Kiểm bằng `curl` ở 4.5.
3. Trong app: **Cài đặt** → bấm **Kiểm tra**.
   - Kỳ vọng: nút quay spinner, dòng trạng thái `Có bản mới: <version>`; nút đổi thành `Tải (0%)`.
   - Nếu ở Home: xuất hiện chip `Có dữ liệu mới (<version>) — tải`.
4. Bấm **Tải**.
   - Kỳ vọng: `Đang tải N%` + thanh tiến trình, rồi `Đã cập nhật <version>` kèm dòng "Đóng rồi mở lại app…".
5. Thoát hẳn app (vuốt khỏi recent), mở lại → **Cài đặt**: `Đang dùng: <version mới>`.
6. Kiểm dữ liệu thật: mở **Thư viện**, tìm chất vừa sửa/thêm. Nếu chất mới hiện ra, OTA đã ăn.
7. Kiểm ca lỗi (nên làm ít nhất một lần):
   - **Sai hash:** sửa 1 byte trong một file `.json` trên `site-deploy/wiki/` (không đổi manifest), deploy, rồi bấm Kiểm tra → Tải. Kỳ vọng: `Gói tải về bị lỗi toàn vẹn — giữ nguyên dữ liệu cũ`, và bước 6 vẫn ra dữ liệu cũ.
   - **Mất mạng:** bật chế độ máy bay, bấm Kiểm tra. Kỳ vọng: `Không kiểm tra được (mạng)` sau ~6 giây, app vẫn tra cứu bình thường.
   - **Manifest bẩn:** thêm `"name": "../evil.json"` vào manifest rồi deploy. Kỳ vọng: `Máy chủ trả manifest không hợp lệ`, không có file nào được ghi.

Không cần `flutter run` cho các bước trên — bản release cài qua APK là đủ. `flutter test test/wiki_updater_test.dart` kiểm cùng các nhánh này ở mức unit (MockClient), nhưng không thay được bước 3–6.

Đường dẫn dữ liệu trên máy (bản debug, qua adb):

```bash
adb shell run-as vn.tvu.poisonhelp.poison_help ls -l app_flutter/wiki
adb shell run-as vn.tvu.poisonhelp.poison_help cat app_flutter/wiki/current.json
```

---

## 9. Việc còn thiếu

**T4 — tự động hoá từ Google Docs.** Đã có `tools/pull_wiki.py` (tải `export?format=txt` về `tools/raw/_google_doc.txt`, lưu hash, có `--check`/`--force`) và `tools/wiki_pipeline.sh` (pull → sync → `publish_wiki.py --check`, **không deploy, không commit**). Còn thiếu:

- **Chưa có lịch chạy.** Không có cron, không có GitHub Actions, không có Task Scheduler. Pipeline vẫn phải gọi tay: `bash tools/wiki_pipeline.sh`.
- **Chưa tách được doc thành nhiều file.** Doc nguồn là một document tự do, còn `tools/raw/` là nhiều file `.txt` theo schema `tools/template_wiki.md`. `pull_wiki.py` chỉ tải bản dump thô; việc tách + gán danh mục vẫn thủ công (pipeline tạm đổi tên `_google_doc.txt` để `sync_wiki.py` không parse nhầm).
- **Chưa deploy tự động.** Bước `vercel deploy` và việc tăng `version` trong `index.json` vẫn làm tay; đây là chủ ý vì nội dung y tế phải có người duyệt.
- **Chưa có chặn hồi quy tự động** kiểu "bundle < 40 chất thì từ chối phát hành" — hiện chỉ có test `poison_repo_assets_test` và mắt người.

**Ký manifest.** Như mục 6: cần Ed25519 để chống sửa cả manifest. Chưa có khóa, chưa có bước verify trong `WikiUpdater.check()`.
