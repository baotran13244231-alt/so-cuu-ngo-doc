#!/usr/bin/env python3
"""Kéo nội dung Google Docs wiki PoisonHelp về repo (chỉ tải, KHÔNG tách file).

    python tools/pull_wiki.py            # tải, ghi nếu nội dung đổi
    python tools/pull_wiki.py --check    # chỉ báo CHANGED / UNCHANGED, không ghi
    python tools/pull_wiki.py --force    # ghi dù nội dung không đổi

Exit code:
    0  tải được (đã ghi, hoặc --check thấy CHANGED)
    2  lỗi mạng / không tải được / nội dung không phải text
    3  --check và nội dung KHÔNG đổi (không ghi gì)

GIỚI HẠN QUAN TRỌNG — đọc trước khi dùng:
    Doc nguồn là MỘT document tự do gồm nhiều mục. `tools/raw/` lại là NHIỀU file
    rời (chemicals.txt, drugs.txt, natural.txt, pesticides.txt, solvents.txt...),
    mỗi file phải đúng schema trong `tools/template_wiki.md`.
    Vì vậy script này CHỈ tải doc về `tools/raw/_google_doc.txt` và lưu hash.
    Script KHÔNG THỂ tự tách 1 document thành nhiều file .txt đúng schema, và
    KHÔNG tự chạy sync_wiki.py. Việc tách + gán danh mục phải làm THỦ CÔNG.

    `_google_doc.txt` là bản dump thô, KHÔNG phải nguồn của sync_wiki.py
    (sync_wiki.py glob mọi *.txt trong tools/raw/). `tools/wiki_pipeline.sh`
    tạm đổi tên file này trước khi sync để tránh bị parse nhầm.

Chỉ dùng thư viện chuẩn Python. Không ghi đè bất kỳ file .txt nào khác.
"""
from __future__ import annotations

import argparse
import hashlib
import os
import socket
import sys
import urllib.error
import time
import urllib.request
from pathlib import Path
from typing import NoReturn

DOC_ID = os.environ.get("POISONHELP_DOC_ID", "1gmK34nSkLtGEUeDjhV0w-pPoepq5TfpVftTfC7m_Jdc")
EXPORT_URL = "https://docs.google.com/document/d/{doc_id}/export?format=txt"

ROOT = Path(__file__).resolve().parent.parent
RAW = ROOT / "tools" / "raw"
TARGET = RAW / "_google_doc.txt"          # bản dump thô của doc
HASH_FILE = RAW / "_google_doc.sha256"    # hash SHA-256 của bản đã tải

EXIT_OK = 0
EXIT_NET = 2
EXIT_UNCHANGED = 3

LIMITATION = (
    "Doc là 1 file; cần tách thủ công sang tools/raw/*.txt theo "
    "tools/template_wiki.md trước khi chạy sync_wiki.py"
)


def die_net(msg: str) -> NoReturn:
    print(f"[FAIL] {msg}", file=sys.stderr)
    print(f"[hint] {LIMITATION}.", file=sys.stderr)
    raise SystemExit(EXIT_NET)


def download(url: str, timeout: int) -> bytes:
    """Tải doc, thử lại tối đa 3 lần khi Google trả 5xx (hay gặp, tạm thời)."""
    req = urllib.request.Request(
        url,
        headers={
            "User-Agent": "poisonhelp-wiki-pull/1.0 (+build tool)",
            "Accept": "text/plain,*/*",
        },
    )
    last = None
    for attempt in range(3):
        try:
            with urllib.request.urlopen(req, timeout=timeout) as resp:
                status = getattr(resp, "status", 200)
                if status != 200:
                    last = f"HTTP {status} khi tải {url}"
                    if 500 <= status < 600:
                        time.sleep(2 * (attempt + 1))
                        continue
                    die_net(last)
                ctype = (resp.headers.get("Content-Type") or "").lower()
                data = resp.read()
            break
        except urllib.error.HTTPError as e:
            last = f"HTTP {e.code} khi tải {url}"
            if 500 <= e.code < 600:
                time.sleep(2 * (attempt + 1))
                continue
            die_net(last)
        except Exception as e:  # noqa: BLE001 - lỗi mạng bất kỳ
            last = f"{type(e).__name__}: {e}"
            time.sleep(2 * (attempt + 1))
    else:
        die_net(last or "không tải được")
        data = b""
    if not data:
        die_net("tải được HTTP 200 nhưng nội dung rỗng (0 byte)")
    if "text/html" in ctype or data.lstrip()[:1] == b"<":
        die_net(
            "server trả HTML thay vì text — doc có thể đã bị đổi quyền "
            "(không còn public read) hoặc cần đăng nhập"
        )
    return data


def normalize(data: bytes) -> bytes:
    """Chuẩn hoá xuống dòng về \\n để hash không đổi chỉ vì CRLF."""
    if data.startswith(b"\xef\xbb\xbf"):
        data = data[3:]
    return data.replace(b"\r\n", b"\n").replace(b"\r", b"\n")


def read_old_hash() -> str:
    if not HASH_FILE.exists():
        return ""
    return HASH_FILE.read_text(encoding="utf-8").strip().lower()


def main() -> int:
    ap = argparse.ArgumentParser(
        description=(
            "Tải Google Doc wiki về tools/raw/_google_doc.txt + lưu hash. "
            "CHỈ tải, KHÔNG tách thành từng file .txt và KHÔNG chạy sync."
        ),
        epilog=(
            "GIỚI HẠN: doc là MỘT document tự do, còn tools/raw/ cần NHIỀU file "
            "đúng schema tools/template_wiki.md. Script này không tự tách được; "
            "phải tách thủ công rồi mới chạy python tools/sync_wiki.py.\n"
            "Exit: 0 = tải được, 2 = lỗi tải/mạng, 3 = --check và không đổi."
        ),
        formatter_class=argparse.RawDescriptionHelpFormatter,
    )
    ap.add_argument("--check", action="store_true",
                    help="chỉ báo CHANGED/UNCHANGED, không ghi file nào")
    ap.add_argument("--force", action="store_true",
                    help="ghi đè dù nội dung không đổi")
    ap.add_argument("--timeout", type=int, default=20, help="timeout giây (mặc định 20)")
    ap.add_argument("--doc-id", default=DOC_ID, help="Google Doc id (mặc định lấy từ env/hằng số)")
    args = ap.parse_args()

    if args.check and args.force:
        ap.error("--check và --force loại trừ nhau")

    url = EXPORT_URL.format(doc_id=args.doc_id)
    print(f"[pull] doc {args.doc_id}")
    print(f"[pull] GET {url}")

    try:
        raw = download(url, args.timeout)
    except SystemExit:
        raise
    except urllib.error.HTTPError as e:
        die_net(f"HTTP {e.code} {e.reason}")
    except urllib.error.URLError as e:
        die_net(f"không kết nối được: {e.reason}")
    except (socket.timeout, TimeoutError):
        die_net(f"timeout sau {args.timeout}s")
    except Exception as e:  # noqa: BLE001 - báo rõ mọi lỗi bất ngờ
        die_net(f"lỗi không mong đợi: {type(e).__name__}: {e}")

    data = normalize(raw)
    try:
        text = data.decode("utf-8")
    except UnicodeDecodeError as e:
        die_net(f"nội dung không phải UTF-8 hợp lệ: {e}")

    digest = hashlib.sha256(data).hexdigest()
    old = read_old_hash()
    changed = digest != old

    lines = text.count("\n") + (0 if text.endswith("\n") else 1)
    print(f"[net] {len(data)} bytes · {lines} dòng · sha256 {digest[:8]}")
    print(f"[diff] bản đã lưu: {old[:8] if old else '(chưa có)'} → "
          f"{'CHANGED' if changed else 'UNCHANGED'}")

    if args.check:
        if changed:
            print("[check] CHANGED — chạy lại không có --check để ghi.")
            return EXIT_OK
        print("[check] UNCHANGED — không ghi gì.")
        return EXIT_UNCHANGED

    if not changed and not args.force:
        print("[skip] nội dung không đổi, không ghi. Dùng --force để ghi đè.")
    else:
        RAW.mkdir(parents=True, exist_ok=True)
        TARGET.write_bytes(data)
        HASH_FILE.write_text(digest + "\n", encoding="utf-8")
        print(f"[write] {TARGET.relative_to(ROOT).as_posix()} "
              f"({len(data)} bytes, UTF-8)")
        print(f"[write] {HASH_FILE.relative_to(ROOT).as_posix()}")

    print(f"[warn] {LIMITATION}.")
    print("[warn] KHÔNG file .txt nào khác trong tools/raw/ bị chạm tới.")
    return EXIT_OK


if __name__ == "__main__":
    raise SystemExit(main())
