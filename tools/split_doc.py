#!/usr/bin/env python3
"""Tách bản doc (Google Docs export) thành các file .txt theo nhóm dữ liệu của app.

    python tools/split_doc.py            # ghi tools/raw/<stem>.txt
    python tools/split_doc.py --check    # chỉ báo, không ghi

Đầu vào : `tools/raw/_google_doc.txt` (do `tools/pull_wiki.py` tải về).
Ánh xạ  : `tools/category_map.json`  — nhãn `## ` trong doc  ->  stem file.
          Nhiều nhãn có thể trỏ về cùng một stem: nội dung được NỐI, không ghi đè.
Dừng khi: nhãn lạ chưa khai báo, nhóm không có chất nào, hoặc doc thiếu nhóm đang có.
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
MAP_FILE = ROOT / "tools" / "category_map.json"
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

    mapping = {norm(k): v for k, v in json.loads(
        MAP_FILE.read_text(encoding="utf-8")).items() if not k.startswith("_")}
    index = json.loads(INDEX.read_text(encoding="utf-8"))
    known_stems = {e["file"].removesuffix(".json") for e in index.get("files", [])}

    text = doc.read_text(encoding="utf-8").lstrip("\ufeff")
    sections: list[tuple[str, str]] = []
    cur_label, body = None, []
    for line in text.splitlines():
        if line.startswith("## "):
            if cur_label is not None:
                sections.append((cur_label, "\n".join(body)))
            cur_label, body = line[3:].strip(), [line]
        elif cur_label is not None:
            body.append(line)
    if cur_label is not None:
        sections.append((cur_label, "\n".join(body)))

    if not sections:
        print("[FAIL] doc không có dòng `## <nhóm>` nào", file=sys.stderr)
        return 1

    errors: list[str] = []
    merged: dict[str, list[str]] = {}
    per_stem_counts: dict[str, int] = {}
    seen_stems: set[str] = set()
    unmapped: list[str] = []

    for label, body_txt in sections:
        stem = mapping.get(norm(label))
        if stem is None:
            unmapped.append(label)
            continue
        if stem not in known_stems:
            errors.append(f'"{label}" trỏ tới stem "{stem}" chưa có trong index.json')
            continue
        n = sum(1 for l in body_txt.splitlines() if l.startswith("### "))
        if n == 0:
            continue  # nhóm rỗng trong doc — bỏ qua, không phải lỗi
        seen_stems.add(stem)
        # giữ nguyên dòng "## <nhãn gốc>" để sync_wiki đọc category đúng
        merged.setdefault(stem, []).append(body_txt.rstrip())
        per_stem_counts[stem] = per_stem_counts.get(stem, 0) + n

    if unmapped:
        errors.append("nhãn chưa khai báo trong category_map.json: "
                      + "; ".join(sorted(set(unmapped))))

    for e in index.get("files", []):
        stem = e["file"].removesuffix(".json")
        if stem not in seen_stems:
            errors.append(f'doc thiếu nhóm cho {e["file"]} — nếu đã bỏ nhóm này, '
                          f'xoá entry trong index.json trước')

    if errors:
        print("[FAIL] không ghi gì — sửa doc hoặc category_map.json:", file=sys.stderr)
        for e in errors:
            print(f"  - {e}", file=sys.stderr)
        return 1

    total = 0
    for stem, chunks in merged.items():
        body_out = "\n\n".join(chunks).rstrip() + "\n"
        if not args.check:
            (RAW / f"{stem}.txt").write_text(body_out, encoding="utf-8")
        n = per_stem_counts[stem]
        total += n
        print(f"[{'check' if args.check else 'write'}] {stem}.txt: {n} chất, "
              f"{len(body_out.encode('utf-8'))} byte")
    print(f"[ok] {len(merged)} nhóm, {total} chất")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
