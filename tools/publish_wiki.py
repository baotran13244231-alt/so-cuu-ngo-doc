#!/usr/bin/env python3
"""Đóng gói wiki thành bundle có manifest sha256 để phát hành qua mạng.

    python tools/publish_wiki.py --out dist/wiki --min-app 1.1.0
    python tools/publish_wiki.py --check          # chỉ kiểm tra, không ghi

Bundle sinh ra:
    manifest.json   {schema, version, generatedAt, minAppVersion, files[], totalBytes}
    index.json
    <các file chất>.json
"""
import argparse
import hashlib
import json
import shutil
import sys
from datetime import datetime, timezone
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
POISONS = ROOT / "assets" / "poisons"


def fail(msg: str):
    print(f"[loi] {msg}", file=sys.stderr)
    raise SystemExit(1)


def main() -> int:
    ap = argparse.ArgumentParser()
    ap.add_argument("--out", default=str(ROOT / "dist" / "wiki"))
    ap.add_argument("--min-app", default="1.1.0")
    ap.add_argument("--check", action="store_true", help="chỉ kiểm tra")
    ap.add_argument("--stamp", action="store_true",
                    help="cập nhật index.json version = hôm nay trước khi đóng gói")
    ap.add_argument("--rev", action="store_true",
                    help="thêm hậu tố .N cho bản vá trong ngày (app cũ từ chối .N)")
    args = ap.parse_args()

    idx_path = POISONS / "index.json"
    if not idx_path.exists():
        fail("không thấy assets/poisons/index.json")

    index = json.loads(idx_path.read_text(encoding="utf-8"))
    if args.stamp:
        today = datetime.now().strftime("%Y-%m-%d")
        cur = str(index.get("version", ""))
        # ponytail: app đã phát hành chỉ nhận YYYY-MM-DD; .N chỉ dùng khi
        # mọi bản cài đã là bản có regex nới (xem wiki_updater.dart).
        if args.rev:
            rev = 1
            if cur.startswith(today + "."):
                tail = cur.split(".", 1)[1]
                rev = int(tail) + 1 if tail.isdigit() else 1
            elif cur == today:
                rev = 1
            index["version"] = f"{today}.{rev}"
        else:
            index["version"] = today
        if cur != index["version"]:
            body = json.dumps(index, ensure_ascii=False, indent=2) + "\n"
            idx_path.write_text(body, encoding="utf-8")
            print(f"[stamp] index.json version {cur or '(trống)'} -> {index['version']}")
        else:
            print(f"[stamp] version giữ nguyên {cur}")
    version = index.get("version", "")
    if not version:
        fail("index.json thiếu version")

    # Chấp nhận cả 'file' (dùng trong app) và 'name'.
    names = []
    for entry in index.get("files", []):
        name = entry.get("file") or entry.get("name")
        if not name:
            fail(f"mục thiếu tên file: {entry}")
        names.append(name)

    if len(names) < 1:
        fail("index.json không liệt kê file nào")
    if len(names) > 20:
        fail(f"quá nhiều file ({len(names)} > 20)")

    out = Path(args.out)
    if not args.check:
        out.mkdir(parents=True, exist_ok=True)

    files, total = [], 0
    rows = []
    for name in ["index.json"] + names:
        src = POISONS / name
        if not src.exists():
            fail(f"thiếu file nguồn: {src}")
        data = src.read_bytes()
        if len(data) > 512 * 1024:
            fail(f"{name} lớn hơn 512 KB")
        digest = hashlib.sha256(data).hexdigest()
        files.append({"name": name, "bytes": len(data), "sha256": digest})
        total += len(data)
        rows.append((name, len(data), digest[:8]))
        if not args.check:
            shutil.copyfile(src, out / name)

    manifest = {
        "schema": 1,
        "version": version,
        "generatedAt": datetime.now(timezone.utc).strftime("%Y-%m-%dT%H:%M:%SZ"),
        "minAppVersion": args.min_app,
        "files": files,
        "totalBytes": total,
    }

    print(f"version {version} · {len(files)} file · {total/1024:.1f} KB · minApp {args.min_app}")
    for name, size, h in rows:
        print(f"  {size/1024:8.1f} KB  {h}  {name}")

    if args.check:
        print("[check] hợp lệ, không ghi gì.")
        return 0

    (out / "manifest.json").write_text(
        json.dumps(manifest, ensure_ascii=False, indent=2), encoding="utf-8"
    )
    print(f"[ok] {out / 'manifest.json'}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
