"""Tách earlySymptoms -> severeSymptoms cho mục chưa có severeSymptoms.

Quy tắc: một triệu chứng vào severeSymptoms khi nó là dấu hiệu đe dọa tính mạng
(hôn mê, co giật, tụt huyết áp, suy hô hấp/thận, phản vệ, phù môi-mặt, ...).
Mục đã có severeSymptoms thì bỏ qua, không ghi đè.

    python tools/split_severe.py [--check]
"""
import re
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
RAW = ROOT / 'tools' / 'raw'

SEVERE_KW = (
    'hôn mê', 'co giật', 'suy hô hấp', 'ngừng tuần hoàn', 'ngừng tim', 'tụt huyết áp',
    'sốc', 'trụy tuần hoàn', 'suy tuần hoàn', 'phản vệ', 'phản ứng dị ứng', 'suy thận',
    'tiêu cơ vân', 'phù phổi', 'phù nề đường thở', 'xuất huyết tiêu hóa', 'nôn ra máu',
    'phân đen', 'giảm tri giác', 'rối loạn tri giác', 'rối loạn ý thức', 'rối loạn nhịp',
    'qrs', 'qt', 'toan chuyển hóa', 'hạ đường huyết', 'thở chậm', 'liệt ruột',
    'tổn thương gan', 'viêm gan', 'tăng men gan', 'vàng da', 'tăng creatinine',
    'tổn thương thận', 'trường hợp nặng', 'nhiễm khuẩn huyết', 'mất nước', 'kiềm chuyển hóa',
    'rối loạn điện giải', 'nước tiểu sẫm', 'phù môi', 'phù mặt',
)

# id -> triệu chứng cố ý giữ ở earlySymptoms dù khớp từ khoá
KEEP_EARLY = {
    'ngo-doc-oresol': {'dấu hiệu mất nước'},
}

# id -> triệu chứng cố ý đưa sang severeSymptoms dù không khớp từ khoá
FORCE_SEVERE = {
    'ngo-doc-mam': {'yếu cơ tiến triển trong ngộ độc Botulinum', 'khó nuốt', 'khó nói'},
    'ngo-doc-thuc-an-len-men': {'yếu cơ tiến triển', 'khó nuốt', 'khó nói'},
    # phản vệ: sưng môi/mặt, khàn tiếng, nghẹn họng là dấu hiệu đường thở
    'di-ung-hat-dieu': {'sưng môi', 'sưng mặt', 'khàn tiếng', 'cảm giác nghẹn họng',
                        'khó thở', 'khò khè'},
    # dầu vỏ hạt điều: tổn thương da nặng và kích ứng hô hấp
    'ngo-doc-dau-vo-hat-dieu': {'phồng rộp hoặc tổn thương da',
                                'ho hoặc khó thở nếu có kích ứng đường hô hấp'},
}

ID_RE = re.compile(r'^- id:\s*(\S+)\s*$', re.M)
EARLY_RE = re.compile(r'^- earlySymptoms:\s?(.*)$', re.M)
SEVERE_RE = re.compile(r'^- severeSymptoms:', re.M)


def split(items, tid):
    keep = KEEP_EARLY.get(tid, set())
    force = FORCE_SEVERE.get(tid, set())
    early, severe = [], []
    for s in items:
        low = s.lower()
        if s in keep:
            early.append(s)
        elif s in force or any(k in low for k in SEVERE_KW):
            severe.append(s)
        else:
            early.append(s)
    return early, severe


def blocks(text):
    """Chia file thành (đầu file, [(tiêu đề, thân)]) theo heading '### '."""
    head, out, cur = [], [], None
    for ln in text.splitlines(keepends=True):
        if ln.startswith('### ') or ln.startswith('## '):
            if cur:
                out.append(cur)
            cur = [ln, []]
        elif cur is None:
            head.append(ln)
        else:
            cur[1].append(ln)
    if cur:
        out.append(cur)
    return head, out


def main() -> int:
    check = '--check' in sys.argv
    done = []
    for src in sorted(RAW.glob('*.txt')):
        if src.name.startswith('_'):
            continue
        head, bs = blocks(src.read_text(encoding='utf-8'))
        touched = False
        for _title, body in bs:
            joined = ''.join(body)
            me = EARLY_RE.search(joined)
            if not me or SEVERE_RE.search(joined):
                continue
            mid = ID_RE.search(joined)
            if not mid:
                continue
            tid = mid.group(1)
            early, severe = split([x.strip() for x in me.group(1).split(',') if x.strip()], tid)
            if not severe:
                continue
            new = []
            for ln in body:
                if EARLY_RE.match(ln.rstrip('\r\n')):
                    new.append('- earlySymptoms: %s\n' % ', '.join(early))
                    new.append('- severeSymptoms: %s\n' % ', '.join(severe))
                else:
                    new.append(ln)
            body[:] = new
            done.append(tid)
            touched = True
        if touched and not check:
            src.write_text(''.join(head) + ''.join(t + ''.join(b) for t, b in bs), encoding='utf-8')
    print('[ok] tách %d mục: %s' % (len(done), ', '.join(sorted(done))))
    return 0


if __name__ == '__main__':
    raise SystemExit(main())
