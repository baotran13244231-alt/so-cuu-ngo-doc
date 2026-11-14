#!/usr/bin/env python3
"""Sinh assets/demo/poisons.json cho miniapp trên trang giới thiệu.

    python tools/make_demo_json.py --out "D:/Applications/task/dist/site-deploy/assets/demo/poisons.json"

Bản rút gọn: chỉ các trường miniapp.js đọc, khoá 1 ký tự.
"""
import argparse
import json
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
POISONS = ROOT / "assets" / "poisons"

KEYS = {"id": "i", "name": "n", "category": "c", "aliases": "a",
        "description": "d", "firstAid": "f", "avoid": "x",
        "earlySymptoms": "e", "severeSymptoms": "s", "antidote": "t",
        "severity": "v", "routes": "r"}


def main() -> int:
    ap = argparse.ArgumentParser()
    ap.add_argument("--out", required=True)
    args = ap.parse_args()

    index = json.loads((POISONS / "index.json").read_text(encoding="utf-8"))
    items = []
    for entry in index["files"]:
        data = json.loads((POISONS / entry["file"]).read_text(encoding="utf-8"))
        for t in data["toxins"]:
            items.append({short: t.get(long, "" if short in ("i", "n", "c", "d", "t", "v")
                                       else []) for long, short in KEYS.items()})
    items.sort(key=lambda x: x["n"])
    body = {"v": index["version"], "count": len(items), "items": items}
    out = Path(args.out)
    out.parent.mkdir(parents=True, exist_ok=True)
    out.write_text(json.dumps(body, ensure_ascii=False, separators=(",", ":")),
                   encoding="utf-8")
    print(f"[ok] {out} · {len(items)} chất · {out.stat().st_size/1024:.1f} KB")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
