# Quy trình cập nhật wiki từ Google Docs

Tài liệu dành cho **đội wiki** (chỉ sửa Google Docs) và **người build** (chạy lệnh).
Đọc mục 1–2 nếu bạn viết nội dung; đọc mục 3–5 nếu bạn phát hành.

---

## 0. Bức tranh tổng thể

```
Google Docs  ──export .txt──►  tools/raw/*.txt  ──sync_wiki.py──►  assets/poisons/*.json
                                                                          │
                                                            publish_wiki.py
                                                                          ▼
                                              https://poisonhelp-site.vercel.app/wiki/
                                                                          │
                                                     app tự kiểm tra & tải (OTA)
```

- Doc là **nguồn chính**. Không ai sửa tay file JSON.
- App đã cài tự nhận dữ liệu mới qua mạng (từ bản 1.1.0). **Không cần build lại APK** khi chỉ đổi nội dung.
- Chỉ phải build APK mới khi đổi **code** (thêm tính năng, sửa màn hình).

---

## 1. Chuẩn hoá doc hiện tại thành đúng khuôn

Doc cũ của nhóm là văn bản tự do (heading chương, đoạn văn dài) nên script không đọc được.
Cách nhanh nhất: **dùng bản nháp đã sinh sẵn từ dữ liệu đang chạy trong app**.

```bash
cd "/d/workspace Agent/poisonhelp"
python tools/build_wiki_doc.py --out docs/wiki-draft.md
```

Kết quả (đã chạy thật): **44 chất / 6 danh mục**, 562 dòng, kiểm tra ngược lại bằng chính bộ
parse của `sync_wiki.py` → **0 lỗi, 0 cảnh báo**.

### Các bước đưa lên Google Docs

1. Mở `docs/wiki-draft.md`, **copy toàn bộ**.
2. Tạo Google Doc mới tên `PoisonHelp — wiki chuẩn hoá`, dán vào.
3. Trong Google Docs: `Định dạng → Kiểu đoạn văn` — kiểm tra `## ` thành **Heading 2**,
   `### ` thành **Heading 3**. Nếu Docs hiển thị literal `## ` thì chọn
   `Công cụ → Tuỳ chọn → Tự động phát hiện markdown` hoặc dán vào chế độ markdown.
4. Chia sẻ doc cho người build (quyền **Người xem** là đủ — script chỉ đọc).
5. Từ nay **sửa nội dung trên doc này**, không sửa `tools/raw/*.txt`.

> Vì sao phải chuẩn hoá: `sync_wiki.py` nhận ra chất độc bằng heading `### `, mỗi trường là
> một dòng `- key: value`. Heading chương kiểu `### 1.1. Hai nhóm nhiệm vụ` không phải chất
> độc nên sẽ bị parse sai hoặc thiếu trường bắt buộc.

---

## 2. Quy tắc viết (bắt buộc)

### 2.1 Cấu trúc

| Dòng | Ý nghĩa |
|---|---|
| `# ` | tên tài liệu — **bị bỏ qua** |
| `## ` | **danh mục** hiển thị trong app (Hóa chất gia dụng, Thuốc…) |
| `### ` | **một chất độc** — mỗi chất một heading |
| `#### ` trở xuống | không dùng (script cảnh báo và bỏ qua) |

Mỗi file `.txt` = một danh mục. Tên file khớp `assets/poisons/index.json`
(`general`, `chemicals`, `drugs`, `pesticides`, `natural`, `solvents`).

### 2.2 Trường của một chất

| Key | Kiểu | Bắt buộc | Ghi chú |
|---|---|---|---|
| `id` | chữ | nên có | slug không dấu; đổi id = mất liên kết lịch sử tra cứu |
| `aliases` | danh sách | không | tên gọi khác để tìm kiếm |
| `description` | chữ | không | 1–2 câu |
| `routes` | danh sách enum | không | `da`, `mat`, `hohap`, `anuong`, `tiem` |
| `severity` | 1 từ | **có** | `nhe` / `nang` / `nguyhip` |
| `source` | chữ | **có** | tên tài liệu + URL + `truy cập YYYY-MM-DD`, cách nhau ` — ` |
| `antidote` | chữ | không | để trống nếu không có |
| `earlySymptoms` | danh sách | không | triệu chứng sớm |
| `severeSymptoms` | danh sách | không | triệu chứng nặng / cấp cứu |
| `firstAid` | danh sách | **có** | ≥ 1 bước, đúng thứ tự |
| `avoid` | danh sách | không | những việc **KHÔNG** làm |

### 2.3 Ba lỗi hay gặp nhất

1. **Dấu phẩy trong danh sách** — mỗi dấu `,` là một mục mới.
   `firstAid: Nôn, tiêu chảy` → thành 2 bước sai. Viết `Nôn và tiêu chảy`.
   (Dấu phẩy trong `source` thì được phép — đó là trường chữ.)
2. **`severity` có dấu hoặc viết hoa** — `Nặng` sai, phải là `nang`.
3. **Quên `source` hoặc `firstAid`** — script **huỷ toàn bộ lần đồng bộ**, app giữ dữ liệu cũ.
   Đây là cố ý: thà không cập nhật còn hơn đưa vào app một chất không nguồn.

---

## 3. Quy trình phát hành (người build)

**Cách nhanh — một lệnh cho bước 1–4:**

```bash
cd "/d/workspace Agent/poisonhelp"
bash tools/wiki_pipeline.sh --publish "D:/Applications/task/dist/site-deploy/wiki"
cd /d/Applications/task/dist/site-deploy && vercel deploy --prod --yes
```

Lệnh đầu chạy: pull → split → sync → publish (đã đóng dấu version hôm nay) và **dừng ngay**
nếu doc sai khuôn hay thiếu nguồn. Phần dưới là chi tiết từng bước để đối chiếu khi có lỗi.

### Bước 1 — Kéo doc về

```bash
cd "/d/workspace Agent/poisonhelp"
python tools/pull_wiki.py
```

Kỳ vọng: `[net] <số> bytes · <số> dòng · sha256 <8 ký tự>` rồi `[write] tools/raw/_google_doc.txt`.
Nếu `UNCHANGED` nghĩa là doc chưa đổi — không có gì để làm.

> Nếu doc không public, script báo `server trả HTML thay vì text — doc có thể đã bị đổi quyền`.
> Khi đó: `Chia sẻ → Bất kỳ ai có liên kết → Người xem`.

### Bước 2 — Tách doc theo danh mục (tự động)

```bash
python tools/split_doc.py
```

Script đọc `## <danh mục>` trong doc, khớp với `label` của `assets/poisons/index.json`
rồi ghi `tools/raw/<stem>.txt`. Kỳ vọng:

```
[write] general.txt: 3 chất, 6005 byte
[write] chemicals.txt: 1 chất, 890 byte
...
[ok] 6 danh mục, 44 chất
```

Script **dừng và không ghi gì** nếu: doc có danh mục chưa khai báo trong `index.json`,
một danh mục không có chất nào, hoặc doc thiếu danh mục đang có trong index
(tránh giữ dữ liệu cũ một cách âm thầm).

### Bước 3 — Đồng bộ txt → json

```bash
python tools/sync_wiki.py
python tools/check_wiki.py
```

- Thành công: `[ok] chemicals.json: 1 chất` … và exit 0.
- Có lỗi: in `LỖI (không ghi đè dữ liệu):` kèm `file:dòng: "tên chất" thiếu trường …`,
  exit 1, **JSON cũ không bị đè**. Sửa doc rồi quay lại bước 2.
- `check_wiki.py` kiểm 147 chất: đủ khoá schema, `severity` hợp lệ, `source` có URL
  và ngày truy cập, cảnh báo gây nôn khi có đường `anuong`. Exit 0 = sạch.

### Bước 4 — Kiểm tra gói trước khi phát hành

```bash
python tools/publish_wiki.py --check
```

Kỳ vọng: `version <ngày> · N file · <KB> · minApp 1.1.0` + `[check] hợp lệ, không ghi gì.`

Chạy thêm test để chắc dữ liệu không phá app:

```bash
source /d/Applications/task/env.sh
flutter test test/poison_repo_assets_test.dart
```

### Bước 5 — Phát hành gói

```bash
python tools/publish_wiki.py --out "D:/Applications/task/dist/site-deploy/wiki" --min-app 1.1.0
cd /d/Applications/task/dist/site-deploy && vercel deploy --prod --yes
```

Đối chiếu:

```bash
curl -s "https://poisonhelp-site.vercel.app/wiki/manifest.json" -o "$TMPDIR/m.json"
python -c "import json;d=json.load(open(r'$TMPDIR/m.json',encoding='utf-8'));print(d['version'],len(d['files']),d['totalBytes'])"
```

> Lưu ý đường dẫn: `publish_wiki.py` là Python Windows, phải dùng `D:/...`, không dùng `/d/...`.

### Bước 6 — Kiểm tra đầu-cuối (tuỳ chọn nhưng nên làm)

```bash
LIVE_WIKI=1 flutter test test/wiki_live_test.dart
```

Kỳ vọng: `LIVE OK: version=… files=7 bytes=… toxins=44` + `All tests passed!`
Đây là test tải thật từ Vercel, verify sha256 từng file và parse ra đủ số chất.

### Trên điện thoại

Mở app → **Cài đặt → Dữ liệu wiki → Kiểm tra → Tải**. Sau khi tải, đóng mở lại app;
`Đang dùng: <version mới>` là xong.

---

## 4. Bảng lỗi và cách xử lý

| Thông báo | Nguyên nhân | Sửa |
|---|---|---|
| `thiếu trường source` | chất không có `- source:` | thêm nguồn thật (giáo trình/y văn) |
| `thiếu trường firstAid` | không có bước sơ cứu | thêm `- firstAid: bước 1, bước 2` |
| `severity "Nặng" phải thuộc [...]` | sai enum / có dấu | viết `nang` |
| `route ['uống'] phải thuộc [...]` | sai enum | viết `anuong` |
| `key lạ "…" (bỏ qua)` | sai tên trường | dùng đúng tên trong bảng mục 2.2 |
| `dòng không thuộc trường nào` | văn xuôi nằm giữa các trường | xoá hoặc chuyển vào `description` |
| `server trả HTML thay vì text…` | doc mất quyền public | chia sẻ "ai có link cũng xem" |
| `[FAIL] tools/raw không có file .txt` | chưa tách doc | làm bước 2 |

---

## 5. Checklist trước khi bấm deploy

- [ ] `sync_wiki.py` exit 0, không có dòng `LỖI`.
- [ ] `check_wiki.py` exit 0 (168 chất, 0 lỗi).
- [ ] Mọi chất đều có `source` thật kèm URL và ngày truy cập.
- [ ] `publish_wiki.py --check` báo hợp lệ.
- [ ] `flutter test test/poison_repo_assets_test.dart` xanh.
- [ ] Số chất không giảm bất thường (vd từ 44 xuống 30 → kiểm lại doc trước khi deploy).
- [ ] `version` trong `index.json` đúng dạng **`YYYY-MM-DD`** hoặc **`YYYY-MM-DD.N`**
      (app ≥ 2.1.0 nhận cả hai; app ≤ 2.0.0 chỉ nhận `YYYY-MM-DD`).
- [ ] `minAppVersion` khớp `kAppVersion` trong `lib/data/wiki_updater.dart`.
- [ ] Sau deploy: `manifest.json` trả 200 với đúng số file.
- [ ] Trên điện thoại: Cài đặt → Dữ liệu wiki → **Kiểm tra** → **Tải** → đóng/mở lại app.

---

## 6. Phân công

| Vai | Việc | Không làm |
|---|---|---|
| Đội wiki | sửa Google Docs theo khuôn mục 2 | không sửa `tools/raw/*.txt`, không sửa JSON |
| Người build | bước 1–6 | không sửa nội dung y khoa khi chưa có người duyệt |

## 7. Khi nào phải build APK mới

Chỉ khi đổi **code** (`lib/`), không phải khi đổi nội dung:

```bash
source /d/Applications/task/env.sh
flutter analyze && flutter test
flutter build apk --release
```

APK đang phát hành: `https://poisonhelp-site.vercel.app/download/poisonhelp-2.2.apk`.
