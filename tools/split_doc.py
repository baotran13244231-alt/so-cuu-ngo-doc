#!/usr/bin/env python3
"""Tách bản doc (Google Docs export) thành các file .txt theo danh mục.

    python tools/split_doc.py            # ghi tools/raw/<stem>.txt
    python tools/split_doc.py --check    # chỉ báo sẽ ghi gì

Đầu vào: `tools/raw/_google_doc.txt` (do `tools/pull_wiki.py` tải về).
Ánh xạ danh mục: dòng `## <label>` trong doc khớp `label` của `assets/poisons/index.json`;
file ghi ra là `<stem>.txt` (vd `chemicals.json` -> `chemicals.txt`).

Cố ý dừng khi:
  - doc có danh mục chưa khai báo trong index.json (không biết ghi vào đâu);
  - một danh mục không có chất nào (`### `);
  - doc thiếu danh mục đang có trong index.json (tránh giữ dữ liệu cũ âm thầm).
"""
from __future__ import annotations

import argparse
import json
import re
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
RAW = ROOT / "tools" / "raw"
DOC = RAW / "_google_doc.txt"
INDEX = ROOT / "assets" / "poisons" / "index.json"


def norm(s: str) -> str:
    return re.sub(r"\s+", " ", s).strip().lower()


def main() -> int:
    ap = argparse.ArgumentParser()
    ap.add_argument("--check", action="store_true", help="không ghi file")
    ap.add_argument("--doc", default=str(DOC))
    args = ap.parse_args()

    doc = Path(args.doc)
    if not doc.exists():
        print(f"[FAIL] chưa có {doc} — chạy tools/pull_wiki.py trước", file=sys.stderr)
        return 1

    index = json.loads(INDEX.read_text(encoding="utf-8"))
    label_to_stem = {norm(e["label"]): e["file"].removesuffix(".json")
                     for e in index.get("files", []) if e.get("label")}

    text = doc.read_text(encoding="utf-8")
    lines = text.splitlines()

    # Cắt theo dòng "## <danh mục>"; phần trước danh mục đầu tiên bị bỏ.
    sections: list[tuple[str, list[str]]] = []
    cur_label, cur_body = None, []
    for line in lines:
        if line.startswith("## "):
            if cur_label is not None:
                sections.append((cur_label, cur_body))
            cur_label, cur_body = line[3:].strip(), [line]
        elif cur_label is not None:
            cur_body.append(line)
    if cur_label is not None:
        sections.append((cur_label, cur_body))

    if not sections:
        print("[FAIL] doc không có dòng `## <danh mục>` nào", file=sys.stderr)
        return 1

    errors: list[str] = []
    plan: list[tuple[str, str, int]] = []
    seen: set[str] = set()

    for label, body in sections:
        stem = label_to_stem.get(norm(label))
        if not stem:
            errors.append(f'danh mục "{label}" chưa khai báo trong index.json')
            continue
        toxins = sum(1 for l in body if l.startswith("### "))
        if toxins == 0:
            errors.append(f'danh mục "{label}" không có chất nào (thiếu `### `)')
            continue
        seen.add(stem)
        plan.append((stem, "\n".join(body).rstrip() + "\n", toxins))

    for e in index.get("files", []):
        stem = e["file"].removesuffix(".json")
        if stem not in seen:
            errors.append(f'doc thiếu danh mục "{e.get("label") or stem}" '
                          f'(index.json có {e["file"]})')

    if errors:
        print("[FAIL] không ghi gì — sửa doc trước:", file=sys.stderr)
        for e in errors:
            print(f'  - {e}', file=sys.stderr)
        return 1

    for stem, body, toxins in plan:
        out = RAW / f"{stem}.txt"
        action = "check" if args.check else "write"
        if not args.check:
            out.write_text(body, encoding="utf-8")
        print(f"[{action}] {out.name}: {toxins} chất, {len(body.encode('utf-8'))} byte")
    print(f"[ok] {len(plan)} danh mục, {sum(p[2] for p in plan)} chất")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
