"""Kiểm tra toàn bộ dữ liệu wiki sau khi chuẩn hóa nguồn (chạy: python tools/check_wiki.py)."""
import json
import os
import re
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
POISONS = ROOT / 'assets' / 'poisons'
sys.path.insert(0, str(Path(__file__).resolve().parent))
from sync_wiki import FIELD_ORDER  # noqa: E402

FIELDS = set(FIELD_ORDER)
REQUIRED = {'id', 'name', 'description', 'routes', 'severity', 'source',
            'firstAid', 'avoid'}
SEVERITY = {'nhe', 'nang', 'nguyhip'}


def main() -> int:
    fails = []
    total = 0
    urls = set()
    for path in sorted(POISONS.glob('*.json')):
        if path.name in ('index.json', 'symptoms.json'):
            continue
        for t in json.loads(path.read_text(encoding='utf-8'))['toxins']:
            total += 1
            tid = t.get('id', '?')
            if set(t) != FIELDS:
                fails.append(f'{tid}: khoá lệch {sorted(set(t) ^ FIELDS)}')
            if t.get('severity') not in SEVERITY:
                fails.append(f'{tid}: severity lạ {t.get("severity")!r}')
            found = re.findall(r'https?://\S+?\.\S+', t.get('source', ''))
            if not found or 'truy cập 2026' not in t.get('source', ''):
                fails.append(f'{tid}: source thiếu URL hoặc ngày truy cập')
            urls |= set(found)
            miss = [k for k in REQUIRED if not t.get(k)]
            if miss:
                fails.append(f'{tid}: thiếu/ rỗng {miss}')
            if not t.get('firstAid') or not t.get('avoid'):
                fails.append(f'{tid}: thiếu firstAid/avoid')
            if 'anuong' in t.get('routes', []):
                text = ' '.join(t.get('firstAid', []) + t.get('avoid', [])).lower()
                if 'nôn' not in text:
                    fails.append(f'{tid}: ăn uống nhưng thiếu cảnh báo gây nôn')

    bad_pct = [u for u in urls if ' ' in u or u.endswith(('.', ',', ';', ')'))]
    no_sev = [t['id'] for p in sorted(POISONS.glob('*.json'))
              if p.name not in ('index.json', 'symptoms.json')
              for t in json.loads(p.read_text(encoding='utf-8'))['toxins']
              if not t.get('severeSymptoms')]
    print(f'[i] {total} chất, {len(urls)} URL, {len(bad_pct)} URL dị dạng')
    print(f'[i] {len(no_sev)} chất chưa tách severeSymptoms (cảnh báo, không tính lỗi)')
    for f in fails:
        print('[x]', f)
    if bad_pct:
        print('[x] URL dị dạng:', bad_pct)
    print('[ok] không lỗi' if not (fails or bad_pct) else f'[!] {len(fails)} lỗi')
    return 1 if (fails or bad_pct) else 0


if __name__ == '__main__':
    sys.exit(main())
