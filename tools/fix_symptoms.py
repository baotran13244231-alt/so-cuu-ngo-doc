"""Chuyen symptoms -> earlySymptoms cho muc chi co symptoms.

ly do: lib/logic/triage.dart chi doc earlySymptoms/severeSymptoms, nen muc chi co
symptoms khong bao gio khop khi phan loai. Giu nguyen 16 key.
"""
import re
from pathlib import Path

RAW = Path(__file__).resolve().parent.parent / 'tools' / 'raw'


def blocks(path):
    lines = path.read_text(encoding='utf-8').splitlines(keepends=True)
    head, out, cur = [], [], None
    for ln in lines:
        if ln.startswith('### ') or ln.startswith('## '):
            if cur:
                out.append(cur)
            cur = {'title': ln, 'body': []}
        elif cur is None:
            head.append(ln)
        else:
            cur['body'].append(ln)
    if cur:
        out.append(cur)
    return head, out


def get(body, key):
    for ln in body:
        m = re.match(r'^- %s:\s?(.*)$' % key, ln.rstrip('\r\n'))
        if m:
            return m.group(1)
    return ''


def setf(body, key, val):
    out, done = [], False
    for ln in body:
        m = re.match(r'^- ([A-Za-z]+):', ln)
        if m and m.group(1) == key and not done:
            out.append('- %s: %s\n' % (key, val))
            done = True
        else:
            out.append(ln)
    if not done:
        out.append('- %s: %s\n' % (key, val))
    return out


moved = []
for src in sorted(RAW.glob('*.txt')):
    if src.name.startswith('_'):
        continue
    head, bs = blocks(src)
    changed = False
    for b in bs:
        sym = get(b['body'], 'symptoms')
        early = get(b['body'], 'earlySymptoms')
        severe = get(b['body'], 'severeSymptoms')
        if sym and not early and not severe:
            b['body'] = setf(b['body'], 'earlySymptoms', sym)
            b['body'] = setf(b['body'], 'symptoms', '')
            moved.append(get(b['body'], 'id'))
            changed = True
    if changed:
        src.write_text(''.join(head) + ''.join(x['title'] + ''.join(x['body']) for x in bs),
                       encoding='utf-8')
print('moved %d:' % len(moved))
print(', '.join(moved))
