#!/usr/bin/env python3
"""Bù triệu chứng cho các mục mà Google Doc chưa có field triệu chứng.

    python tools/restore_symptoms.py

Chạy SAU split_doc.py. Đọc tools/symptoms_extra.json (id -> early/severe/symptoms)
và chèn vào tools/raw/*.txt nếu mục đó chưa có. Không ghi đè dữ liệu doc đã có.
"""
import json
import re
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
RAW = ROOT / "tools" / "raw"
EXTRA = ROOT / "tools" / "symptoms_extra.json"

ORDER = ("symptoms", "earlySymptoms", "severeSymptoms")


def blocks(text):
    head, out, cur = [], [], None
    for ln in text.splitlines(keepends=True):
        if ln.startswith("### ") or ln.startswith("## "):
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
    extra = json.loads(EXTRA.read_text(encoding="utf-8"))
    filled, kept, absent = [], [], []
    files = sorted(f for f in RAW.glob("*.txt") if not f.name.startswith("_"))

    for path in files:
        head, bs = blocks(path.read_text(encoding="utf-8"))
        changed = False
        for _title, body in bs:
            joined = "".join(body)
            m = re.search(r"- id:\s*(\S+)", joined)
            if not m:
                continue
            tid = m.group(1)
            data = extra.get(tid)
            if not data:
                continue
            if any(re.search(rf"- {k}:", joined) for k in ORDER):
                kept.append(tid)
                continue
            lines = []
            for k in ORDER:
                vals = data.get(k) or []
                if vals:
                    lines.append(f"- {k}: {', '.join(vals)}\n")
            if not lines:
                absent.append(tid)
                continue
            out, done = [], False
            for ln in body:
                if not done and re.match(r"- (severity|source|firstAid):", ln):
                    out.extend(lines)
                    done = True
                out.append(ln)
            if not done:
                out.extend(lines)
            body[:] = out
            changed = True
            filled.append(tid)
        if changed:
            path.write_text("".join(head) + "".join(t + "".join(b) for t, b in bs),
                            encoding="utf-8")

    print(f"[ok] bù triệu chứng {len(filled)} mục · giữ nguyên {len(kept)} · không có dữ liệu {len(absent)}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
