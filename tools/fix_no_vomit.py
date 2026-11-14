"""Them cau chong chi dinh gay non cho moi muc co duong an uong.

Theo phan_loai_gay_non_khi_ngo_doc_PoisonHelp.md muc 8:
moi muc ngo doc duong uong phai hien thi mac dinh "Khong tu gay non".

Chay: python tools/fix_no_vomit.py [--check]
Chen vao cuoi truong firstAid va them muc vao avoid.
"""
import json
import re
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
RAW = ROOT / 'tools' / 'raw'

SENTENCE = ('Không tự gây nôn, không móc họng và không tự cho uống than hoạt '
            'hoặc chất trung hòa khi chưa có hướng dẫn của nhân viên y tế')
AVOID = 'Tự gây nôn hoặc móc họng'
MARK = 'không tự gây nôn'


def parse_blocks(path):
    lines = path.read_text(encoding='utf-8').splitlines(keepends=True)
    head, blocks, cur = [], [], None
    for ln in lines:
        if ln.startswith('### ') or ln.startswith('## '):
            if cur is not None:
                blocks.append(cur)
            cur = {'title': ln, 'body': []}
        elif cur is None:
            head.append(ln)
        else:
            cur['body'].append(ln)
    if cur is not None:
        blocks.append(cur)
    return head, blocks


def get_field(body, key):
    for ln in body:
        m = re.match(r'^- %s:\s?(.*)$' % key, ln.rstrip('\r\n'))
        if m:
            return m.group(1)
    return None


def set_field(body, key, value):
    out, done = [], False
    for ln in body:
        m = re.match(r'^- ([A-Za-z]+):', ln)
        if m and m.group(1) == key and not done:
            out.append('- %s: %s\n' % (key, value))
            done = True
        else:
            out.append(ln)
    if not done:
        out.append('- %s: %s\n' % (key, value))
    return out


def main():
    check = '--check' in sys.argv
    fixed = []
    for src in sorted(RAW.glob('*.txt')):
        if src.name.startswith('_'):
            continue
        head, blocks = parse_blocks(src)
        changed = False
        for b in blocks:
            routes = get_field(b['body'], 'routes') or ''
            if 'anuong' not in routes:
                continue
            first = get_field(b['body'], 'firstAid') or ''
            avoid = get_field(b['body'], 'avoid') or ''
            need_first = 'gây nôn' not in first.lower()
            need_avoid = 'gây nôn' not in avoid.lower()
            if not (need_first or need_avoid):
                continue
            if need_first:
                b['body'] = set_field(b['body'], 'firstAid',
                                      (first + ', ' + SENTENCE) if first else SENTENCE)
            if need_avoid:
                b['body'] = set_field(b['body'], 'avoid',
                                      (avoid + ', ' + AVOID) if avoid else AVOID)
            eid = get_field(b['body'], 'id')
            fixed.append(eid)
            changed = True
        if changed and not check:
            src.write_text(''.join(head) + ''.join(bl['title'] + ''.join(bl['body']) for bl in blocks),
                           encoding='utf-8')
    print('[ok] %d muc duoc them canh bao khong gay non' % len(fixed))
    print(', '.join(fixed))


if __name__ == '__main__':
    raise SystemExit(main())
