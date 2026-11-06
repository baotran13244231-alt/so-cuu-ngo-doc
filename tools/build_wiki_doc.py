#!/usr/bin/env python3
"""Sinh bản nháp Google Docs từ dữ liệu wiki đang có trong app.

    python tools/build_wiki_doc.py --out docs/wiki-draft.md

Mục đích: biến 44 chất đang nằm trong `assets/poisons/*.json` thành MỘT tài liệu
đúng khuôn `tools/template_wiki.md` để dán vào Google Docs. Sau đó doc trở thành
nguồn chính; sửa doc → export .txt → `tools/wiki_pipeline.sh`.

Đây là chiều ngược của `sync_wiki.py` (json -> doc), KHÔNG ghi vào assets.
"""
from __future__ import annotations

import argparse
import json
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
POISONS = ROOT / "assets" / "poisons"

LIST_FIELDS = ["aliases", "earlySymptoms", "severeSymptoms", "firstAid", "avoid"]
TEXT_FIELDS = ["id", "description", "routes", "severity", "source", "antidote"]
ORDER = [
    "id", "aliases", "description", "routes", "severity", "source", "antidote",
    "earlySymptoms", "severeSymptoms", "firstAid", "avoid",
]
HEADER = """# PoisonHelp — nội dung wiki (bản chuẩn hoá)

Tài liệu này là NGUỒN CHÍNH của nội dung y tế trong app.
Sửa ở đây rồi làm theo `docs/WIKI-QUY-TRINH.md`.

Quy tắc nhanh:
- `## ` = tên danh mục hiển thị trong app. Không đổi tên danh mục nếu không cần.
- `### ` = tên một chất độc. Mỗi chất phải có `source` và `firstAid`.
- Mỗi trường là một dòng `- key: value`. Danh sách ngăn bằng dấu phẩy.
- `severity` chỉ nhận: nhe | nang | nguyhip
- `routes` chỉ nhận: da | mat | hohap | anuong | tiem
- Không xoá dòng `- id:` — id dùng để giữ lịch sử tra cứu trong app.
"""


def join(v) -> str:
    if isinstance(v, list):
        return ", ".join(str(x).strip() for x in v if str(x).strip())
    return str(v or "").strip()


def main() -> int:
    ap = argparse.ArgumentParser()
    ap.add_argument("--out", default=str(ROOT / "docs" / "wiki-draft.md"))
    args = ap.parse_args()

    index = json.loads((POISONS / "index.json").read_text(encoding="utf-8"))
    out = [HEADER]
    total = 0

    for entry in index.get("files", []):
        fname = entry["file"]
        label = entry.get("label") or fname.removesuffix(".json")
        data = json.loads((POISONS / fname).read_text(encoding="utf-8"))
        toxins = data.get("toxins", [])
        out.append(f"\n## {label}\n")
        for t in toxins:
            total += 1
            out.append(f"\n### {t.get('name', '').strip()}\n")
            for key in ORDER:
                val = join(t.get(key))
                if val or key in ("id", "source", "firstAid"):
                    out.append(f"- {key}: {val}\n")
        print(f"[ok] {label}: {len(toxins)} chất")

    Path(args.out).write_text("".join(out), encoding="utf-8")
    print(f"[ok] {total} chất -> {args.out}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
