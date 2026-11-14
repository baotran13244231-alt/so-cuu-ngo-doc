#!/usr/bin/env python3
"""Tách bản doc (Google Docs export) thành các file .txt theo nhóm dữ liệu của app.

    python tools/split_doc.py            # ghi tools/raw/<stem>.txt
    python tools/split_doc.py --check    # chỉ báo, không ghi

Đầu vào : `tools/raw/_google_doc.txt` (do `tools/pull_wiki.py` tải về).
Vị trí  : chất đã có trong assets/poisons/*.json -> GIỮ NGUYÊN file đó.
          chất mới -> khai `tools/id_map.json` (id -> stem).
          Nhãn `## ` trong doc chỉ là category hiển thị, không quyết định file.
Dừng khi: id mới chưa khai, id trùng, nhóm đang có bị rỗng, hoặc doc mất chất cũ.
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
ID_MAP = ROOT / "tools" / "id_map.json"
POISONS = ROOT / "assets" / "poisons"
INDEX = POISONS / "index.json"
ID_RE = re.compile(r"^-\s*id\s*:\s*(.+)$")


def parse_doc(text: str) -> list[dict]:
    """-> [{'label','id','lines'}] theo thứ tự trong doc."""
    items: list[dict] = []
    label = None
    cur = None

    def flush():
        nonlocal cur
        if cur is not None:
            items.append(cur)
            cur = None

    for line in text.splitlines():
        if line.startswith("## "):
            flush()
            label = line[3:].strip()
            continue
        if line.startswith("### "):
            flush()
            cur = {"label": label, "id": "", "lines": [f"## {label}", line]}
            continue
        if cur is not None:
            cur["lines"].append(line)
            if not cur["id"]:
                m = ID_RE.match(line.strip())
                if m:
                    cur["id"] = m.group(1).strip()
    flush()
    return items


def current_locations() -> dict[str, str]:
    """id -> stem của file hiện đang chứa chất đó."""
    out: dict[str, str] = {}
    for p in sorted(POISONS.glob("*.json")):
        if p.name in ("index.json", "symptoms.json"):
            continue
        try:
            data = json.loads(p.read_text(encoding="utf-8"))
        except json.JSONDecodeError:
            continue
        for t in data.get("toxins", []):
            if t.get("id"):
                out[t["id"]] = p.stem
    return out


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
    known = {e["file"].removesuffix(".json") for e in index.get("files", [])}
    id_map = {k: v for k, v in json.loads(
        ID_MAP.read_text(encoding="utf-8")).items() if not k.startswith("_")}
    loc = current_locations()

    items = parse_doc(doc.read_text(encoding="utf-8").lstrip("\ufeff"))
    if not items:
        print("[FAIL] doc không có mục `### ` nào", file=sys.stderr)
        return 1

    errors: list[str] = []
    merged: dict[str, list[list[str]]] = {}
    seen: dict[str, dict] = {}
    moved: list[str] = []
    dup: list[str] = []
    for it in items:
        tid = it["id"]
        name = it["lines"][1][4:].strip()
        if not tid:
            errors.append(f'"{name}" thiếu dòng `- id:`')
            continue
        if tid in seen:
            # Bản trùng Y HỆT nhau (lỗi chép trong doc) → bỏ qua, cảnh báo.
            if seen[tid]["lines"] == it["lines"]:
                dup.append(tid)
                continue
            errors.append(f'id "{tid}" trùng: "{name}" và "{seen[tid]["name"]}"')
            continue
        seen[tid] = {"name": name, "lines": it["lines"]}
        stem = loc.get(tid) or id_map.get(tid)
        if stem is None:
            errors.append(f'"{name}" (id {tid}) là chất mới — khai tools/id_map.json')
            continue
        if stem not in known:
            errors.append(f'"{name}": stem "{stem}" chưa có trong index.json')
            continue
        if tid in loc and loc[tid] != stem:
            moved.append(f"{tid}: {loc[tid]} -> {stem}")
        merged.setdefault(stem, []).append(it["lines"])

    for e in index.get("files", []):
        stem = e["file"].removesuffix(".json")
        if stem not in merged:
            errors.append(f'doc không còn chất nào cho {e["file"]} — nếu đã bỏ '
                          f'nhóm này, xoá entry trong index.json trước')

    missing = sorted(k for k in loc if k not in seen)
    if missing:
        errors.append(f"doc thiếu {len(missing)} chất đang có trong app: "
                      + ", ".join(missing[:8]) + ("..." if len(missing) > 8 else ""))

    if errors:
        print("[FAIL] không ghi gì:", file=sys.stderr)
        for e in errors:
            print(f"  - {e}", file=sys.stderr)
        return 1

    for m in moved:
        print(f"[move] {m}")
    if dup:
        print(f"[warn] bỏ {len(dup)} bản trùng y hệt trong doc: {', '.join(dup)}")

    total = 0
    for entry in index.get("files", []):
        stem = entry["file"].removesuffix(".json")
        blocks = merged[stem]
        body = "\n\n".join("\n".join(b).rstrip() for b in blocks).rstrip() + "\n"
        if not args.check:
            (RAW / f"{stem}.txt").write_text(body, encoding="utf-8")
        total += len(blocks)
        print(f"[{'check' if args.check else 'write'}] {stem}.txt: "
              f"{len(blocks)} chất, {len(body.encode('utf-8'))} byte")
    print(f"[ok] {len(merged)} nhóm, {total} chất")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
