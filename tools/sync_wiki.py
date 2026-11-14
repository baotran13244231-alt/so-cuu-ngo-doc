#!/usr/bin/env python3
"""Đồng bộ Google Docs wiki -> assets/poisons/*.json

Cách dùng:
  1. Mở Google Docs: File > Download > Plain text (.txt)
  2. Bỏ vào tools/raw/ (tên file khớp index.json: chemicals.txt, plants.txt...)
  3. python tools/sync_wiki.py

Nguyên tắc an toàn: parse + validate TOÀN BỘ trước, chỉ khi không có lỗi nào
mới ghi file. Có lỗi -> in danh sách lỗi và exit 1, JSON tốt giữ nguyên.
"""
import json
import re
import sys
import unicodedata
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
RAW = ROOT / 'tools' / 'raw'
POISONS = ROOT / 'assets' / 'poisons'

ENUM_SEV = {'nhe', 'nang', 'nguyhip'}
ENUM_ROUTE = {'da', 'mat', 'hohap', 'anuong', 'tiem'}
LIST_FIELDS = {'aliases', 'symptoms', 'earlySymptoms', 'severeSymptoms',
               'firstAid', 'avoid', 'routes'}
TEXT_FIELDS = {'name', 'description', 'source', 'antidote', 'cause', 'diagnosis'}
CATEGORY_LABELS = {'plants': 'Thực vật', 'chemicals': 'Hóa chất',
                   'drugs': 'Thuốc', 'foods': 'Thức ăn'}
# thứ tự trường trong JSON xuất ra (theo schema M1)
FIELD_ORDER = ['id', 'name', 'category', 'aliases', 'description', 'cause',
               'routes', 'symptoms', 'earlySymptoms', 'severeSymptoms',
               'firstAid', 'avoid', 'antidote', 'diagnosis', 'source', 'severity']

KV_RE = re.compile(r'^[-*\u2022]\s*([A-Za-z]+)\s*:\s*(.*)$')
# Doc mới đôi khi ghi "causes" thay cho "cause" — coi là cùng một trường.
KEY_ALIAS = {'causes': 'cause'}


def slugify(s: str) -> str:
    """Bỏ dấu tiếng Việt rồi về dạng ascii-slug: 'Thuốc ngủ' -> 'thuoc-ngu'."""
    s = s.replace('đ', 'd').replace('Đ', 'D')
    s = unicodedata.normalize('NFD', s)
    s = ''.join(c for c in s if unicodedata.category(c) != 'Mn')
    s = re.sub(r'[^a-z0-9]+', '-', s.lower())
    return s.strip('-')


def split_list(v: str) -> list:
    """Mỗi dấu phẩy / chấm phẩy ngăn cách 1 mục."""
    return [x.strip() for x in re.split(r'[,;]', v) if x.strip()]


def clean(line: str) -> str:
    """Google Docs .txt hay chèn non-breaking space / ký tự vô hình."""
    return line.replace('\u00a0', ' ').replace('\u200b', '').strip()


def parse_txt(path: Path, default_category: str):
    """-> (toxins, errors, warnings). Toxin ở dạng dict raw (list còn là chuỗi)."""
    toxins, errors, warnings = [], [], []
    cur = None
    last_key = None
    category = default_category
    lines = path.read_text(encoding='utf-8').splitlines()

    def flush():
        nonlocal cur
        if cur is not None:
            toxins.append(cur)
            cur = None

    for lineno, raw in enumerate(lines, 1):
        line = clean(raw)
        if not line:
            continue
        if re.match(r'^#{4,}\s', line):
            warnings.append(f'{path.name}:{lineno}: bỏ qua heading cấp >3: {line[:40]}')
            continue
        if line.startswith('### '):
            flush()
            name = line[4:].strip()
            cur = {'name': name, 'category': category, '_line': lineno, '_file': path.name}
            last_key = None
            continue
        if line.startswith('## '):
            flush()
            category = line[3:].strip() or default_category
            last_key = None
            continue
        if line.startswith('# '):
            flush()
            last_key = None
            continue
        if cur is None:
            continue  # phần mở đầu / rác ngoài chất độc -> bỏ qua
        m = KV_RE.match(line)
        if m:
            key, val = m.group(1), m.group(2).strip()
            key = KEY_ALIAS.get(key, key)
            if (key not in TEXT_FIELDS and key not in LIST_FIELDS
                    and key not in ('severity', 'id')):
                warnings.append(f'{path.name}:{lineno}: key lạ "{key}" (bỏ qua)')
                last_key = None
                continue
            cur[key] = val
            last_key = key
            continue
        # dòng nối tiếp của field trước (Google Docs tự xuống dòng khi tải txt)
        if last_key:
            cur[last_key] = (cur.get(last_key, '') + ' ' + line).strip()
        else:
            warnings.append(f'{path.name}:{lineno}: dòng không thuộc trường nào (bỏ qua)')
    flush()
    return toxins, errors, warnings


def finalize(t: dict) -> dict:
    """Chuẩn hoá: list fields -> list, slug id, ép enum về chữ thường."""
    out = {}
    for f in FIELD_ORDER:
        v = t.get(f, '')
        if f in LIST_FIELDS:
            out[f] = split_list(v) if isinstance(v, str) else list(v)
        else:
            out[f] = (v or '').strip() if isinstance(v, str) else v
    out['category'] = out['category'] or ''
    out['severity'] = out['severity'].strip().lower()
    out['routes'] = [r.strip().lower() for r in out['routes']]
    if not out['id']:
        out['id'] = slugify(out['name'])
    else:
        out['id'] = slugify(out['id'])
    return out


def validate(t: dict) -> list:
    """Trả về danh sách lỗi của 1 chất (rỗng = hợp lệ)."""
    errs = []
    where = f'{t["_file"]}:{t["_line"]}: "{t.get("name") or "(không tên)"}"'
    if not t['name']:
        errs.append(f'{where} thiếu trường name')
    if not t['source']:
        errs.append(f'{where} thiếu trường source (bắt buộc: giáo trình/y văn)')
    if not t['firstAid']:
        errs.append(f'{where} thiếu trường firstAid (phải có ít nhất 1 bước)')
    if t['severity'] not in ENUM_SEV:
        errs.append(f'{where} severity "{t["severity"]}" phải thuộc {sorted(ENUM_SEV)}')
    bad = [r for r in t['routes'] if r not in ENUM_ROUTE]
    if bad:
        errs.append(f'{where} route {bad} phải thuộc {sorted(ENUM_ROUTE)}')
    if not t['id']:
        errs.append(f'{where} không tạo được id từ tên')
    return errs


def main() -> int:
    index_path = POISONS / 'index.json'
    index = {'files': []}
    if index_path.exists():
        index = json.loads(index_path.read_text(encoding='utf-8'))
    labels = {e['file'].removesuffix('.json'): e.get('label', '')
              for e in index.get('files', [])}

    # Bỏ qua file bắt đầu bằng "_" (bản dump thô của Google Doc, không theo schema).
    sources = sorted(p for p in RAW.glob('*.txt') if not p.name.startswith('_'))
    if not sources:
        print(f'[warn] không có file .txt nào trong {RAW}')
        return 0

    errors, warnings, plan = [], [], []
    seen_ids = {}
    for src in sources:
        stem = src.stem
        default_cat = labels.get(stem) or CATEGORY_LABELS.get(stem, stem)
        raw_toxins, errs, warns = parse_txt(src, default_cat)
        errors += errs
        warnings += warns
        toxins = []
        for r in raw_toxins:
            t = finalize(r)
            t['_file'], t['_line'] = r['_file'], r['_line']
            errors += validate(t)
            if t['id']:
                if t['id'] in seen_ids:
                    errors.append(f'{stem}:{r["_line"]}: id "{t["id"]}" trùng với '
                                  f'{seen_ids[t["id"]]}')
                else:
                    seen_ids[t['id']] = f'{stem}:{r["_line"]}'
            toxins.append(t)
        plan.append((stem, idx_file_name(index, stem), toxins))

    for w in warnings:
        print(f'[warn] {w}')

    if errors:
        print('\nLỖI (không ghi đè dữ liệu):')
        for e in errors:
            print(' -', e)
        print(f'\n[FAIL] {len(errors)} lỗi — assets/poisons/*.json giữ nguyên.')
        return 1

    for stem, fname, toxins in plan:
        clean_toxins = [{k: v for k, v in t.items() if not k.startswith('_')}
                        for t in toxins]
        out = POISONS / fname
        out.write_text(
            json.dumps({'toxins': clean_toxins}, ensure_ascii=False, indent=2) + '\n',
            encoding='utf-8')
        print(f'[ok] {fname}: {len(clean_toxins)} chất')
    return 0


def idx_file_name(index: dict, stem: str) -> str:
    """Tên file JSON đích: lấy từ index.json nếu có, mặc định <stem>.json."""
    for e in index.get('files', []):
        if e['file'].removesuffix('.json') == stem:
            return e['file']
    return f'{stem}.json'


if __name__ == '__main__':
    sys.exit(main())
